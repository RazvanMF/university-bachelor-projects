#include <winsock2.h>
#include <ws2tcpip.h>
#include <stdio.h>
#include <direct.h>
#include <string>
#include <windows.h>
#include <time.h>
#include <iostream>
#include <fstream>

//#define _CRT_SECURE_NO_WARNINGS
//#pragma warning(disable:4996)
#pragma comment(lib, "ws2_32.lib")

#define SERVER_PORT 21
#define BUFFER_SIZE 1024

SOCKET activeSocket = INVALID_SOCKET;
SOCKET passiveSocket = INVALID_SOCKET;
int passivePort = 0;
char transfer_mode = 'I';

void wide_to_narrow(const wchar_t* wideStr, char* narrowStr, size_t narrowStrSize) {
    if (!wideStr || !narrowStr || narrowStrSize == 0) return;

    int converted = WideCharToMultiByte(CP_UTF8, 0, wideStr, -1, narrowStr, (int)narrowStrSize, NULL, NULL);
    if (converted == 0) {
        narrowStr[0] = '\0';
    }
}

// MAINLY FOR FILEZILLA DEBUGGING
void format_file_attributes(const WIN32_FIND_DATAW* fileData, char* buffer, size_t bufferSize) {
    char permissions[11] = "----------";
    if (fileData->dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) permissions[0] = 'd';

    // dummy permissions
    snprintf(permissions + 1, 10, "rwxr-xr-x");

    // file size
    LARGE_INTEGER fileSize;
    fileSize.LowPart = fileData->nFileSizeLow;
    fileSize.HighPart = fileData->nFileSizeHigh;

    // file modification
    FILETIME ftLocal;
    SYSTEMTIME st;
    FileTimeToLocalFileTime(&fileData->ftLastWriteTime, &ftLocal);
    FileTimeToSystemTime(&ftLocal, &st);

    char timeBuffer[20];
    snprintf(timeBuffer, sizeof(timeBuffer), "%04d-%02d-%02d %02d:%02d",
        st.wYear, st.wMonth, st.wDay, st.wHour, st.wMinute);

    char fileName[MAX_PATH];
    wide_to_narrow(fileData->cFileName, fileName, sizeof(fileName));

    snprintf(buffer, bufferSize, "%s 1 dummy_user dummy_group %10lld %s %s\r\n",
        permissions, fileSize.QuadPart, timeBuffer, fileName);
}

void initialize_winsock() {
    WSADATA wsaData;
    if (WSAStartup(MAKEWORD(2, 2), &wsaData) != 0) {
        printf("Winsock initialization failed.\n");
        exit(EXIT_FAILURE);
    }
}

SOCKET create_server_socket() {
    SOCKET serverSocket = socket(AF_INET, SOCK_STREAM, 0);
    if (serverSocket == INVALID_SOCKET) {
        printf("Socket creation failed.\n");
        WSACleanup();
        exit(EXIT_FAILURE);
    }

    struct sockaddr_in serverAddr;
    serverAddr.sin_family = AF_INET;
    serverAddr.sin_port = htons(SERVER_PORT);
    serverAddr.sin_addr.s_addr = INADDR_ANY;

    if (bind(serverSocket, (struct sockaddr*)&serverAddr, sizeof(serverAddr)) == SOCKET_ERROR) {
        printf("Bind failed.\n");
        closesocket(serverSocket);
        WSACleanup();
        exit(EXIT_FAILURE);
    }

    if (listen(serverSocket, SOMAXCONN) == SOCKET_ERROR) {
        printf("Listen failed.\n");
        closesocket(serverSocket);
        WSACleanup();
        exit(EXIT_FAILURE);
    }

    return serverSocket;
}

SOCKET get_active_connection() {
    return activeSocket;
}

SOCKET accept_pasv_connection() {
    struct sockaddr_in clientAddr;
    int addrLen = sizeof(clientAddr);
    return accept(passiveSocket, (struct sockaddr*)&clientAddr, &addrLen);
}

void handle_pasv_old(SOCKET clientSocket) {
    passiveSocket = socket(AF_INET, SOCK_STREAM, 0);
    if (passiveSocket == INVALID_SOCKET) {
        send(clientSocket, "425 Cannot open passive connection.\r\n", 38, 0);
        return;
    }

    struct sockaddr_in passiveAddr;
    memset(&passiveAddr, 0, sizeof(passiveAddr));
    passiveAddr.sin_family = AF_INET;
    passiveAddr.sin_addr.s_addr = htonl(INADDR_ANY);

    for (int i = 1025; i < 65535; ++i) { // Try to find an available port
        passiveAddr.sin_port = htons(i);
        if (bind(passiveSocket, (struct sockaddr*)&passiveAddr, sizeof(passiveAddr)) == 0) {
            passivePort = i;
            break;
        }
    }

    if (passivePort == 0) {
        closesocket(passiveSocket);
        send(clientSocket, "425 Cannot find an open port for passive mode.\r\n", 47, 0);
        return;
    }

    if (listen(passiveSocket, 1) != 0) {
        closesocket(passiveSocket);
        send(clientSocket, "425 Cannot listen on the passive port.\r\n", 40, 0);
        return;
    }

    char ipStr[50];
    struct sockaddr_in addr;
    int addrLen = sizeof(addr);
    getsockname(clientSocket, (struct sockaddr*)&addr, &addrLen);
    snprintf(ipStr, sizeof(ipStr), "%d,%d,%d,%d",
        (addr.sin_addr.s_addr & 0xFF),
        (addr.sin_addr.s_addr >> 8) & 0xFF,
        (addr.sin_addr.s_addr >> 16) & 0xFF,
        (addr.sin_addr.s_addr >> 24) & 0xFF);

    char response[128];
    snprintf(response, sizeof(response), "227 Entering Passive Mode (%s,%d,%d).\r\n",
        ipStr, passivePort / 256, passivePort % 256);
    send(clientSocket, response, strlen(response), 0);
}

void handle_port(SOCKET clientSocket, const char* command) {
    unsigned int h1, h2, h3, h4, p1, p2;
    if (sscanf_s(command, "PORT %u,%u,%u,%u,%u,%u", &h1, &h2, &h3, &h4, &p1, &p2) != 6) {
        send(clientSocket, "501 Syntax error in parameters or arguments.\r\n", 45, 0);
        return;
    }

    struct sockaddr_in clientAddr;
    memset(&clientAddr, 0, sizeof(clientAddr));
    clientAddr.sin_family = AF_INET;
    clientAddr.sin_addr.s_addr = htonl((h1 << 24) | (h2 << 16) | (h3 << 8) | h4);
    clientAddr.sin_port = htons((p1 << 8) | p2);

    activeSocket = socket(AF_INET, SOCK_STREAM, 0);
    if (activeSocket == INVALID_SOCKET || connect(activeSocket, (struct sockaddr*)&clientAddr, sizeof(clientAddr)) != 0) {
        send(clientSocket, "425 Cannot open data connection.\r\n", 34, 0);
        if (activeSocket != INVALID_SOCKET) closesocket(activeSocket);
        return;
    }

    send(clientSocket, "200 Command okay.\r\n", 19, 0);
}

void handle_list_old(SOCKET clientSocket, SOCKET dataSocket, const char* directory) {
    WIN32_FIND_DATAW findFileData;
    HANDLE hFind;
    wchar_t searchPath[MAX_PATH];
    char listEntry[1024];

    if (directory == NULL || strlen(directory) == 0) {
        char cwd[BUFFER_SIZE];
        _getcwd(cwd, sizeof(cwd));
        std::string currentDirectory(cwd);
        currentDirectory = currentDirectory + "\\ftp";
        MultiByteToWideChar(CP_UTF8, 0, currentDirectory.c_str(), -1, searchPath, MAX_PATH);
        wcscat_s(searchPath, L"\\*");
    }
    else {
        MultiByteToWideChar(CP_UTF8, 0, directory, -1, searchPath, MAX_PATH);
        wcscat_s(searchPath, L"\\*");
    }

    hFind = FindFirstFileW(searchPath, &findFileData);
    if (hFind == INVALID_HANDLE_VALUE) {
        send(clientSocket, "550 Failed to open directory.\r\n", 30, 0);
        return;
    }

    send(clientSocket, "150 Opening data connection.\r\n", 30, 0);

    do {
        if (wcscmp(findFileData.cFileName, L".") == 0 || wcscmp(findFileData.cFileName, L"..") == 0)
            continue;
        format_file_attributes(&findFileData, listEntry, sizeof(listEntry));
        send(dataSocket, listEntry, strlen(listEntry), 0);
    } while (FindNextFileW(hFind, &findFileData) != 0);

    FindClose(hFind);
    send(clientSocket, "226 Directory send okay.\r\n", 26, 0);
}

void handle_stor(SOCKET clientSocket, const char* filename) {
    SOCKET dataSocket;
    char response[1024];
    char buffer[BUFFER_SIZE];
    FILE* file;

    dataSocket = (passiveSocket != INVALID_SOCKET) ? accept_pasv_connection() : get_active_connection();
    if (dataSocket == INVALID_SOCKET) {
        snprintf(response, sizeof(response), "425 Can't open data connection.\r\n");
        send(clientSocket, response, strlen(response), 0);
        return;
    }

    fopen_s(&file, filename, "wb");
    if (file == nullptr) {
        snprintf(response, sizeof(response), "550 Failed to open file.\r\n");
        send(clientSocket, response, strlen(response), 0);
        closesocket(dataSocket);
        return;
    }

    snprintf(response, sizeof(response), "150 Opening binary mode data connection for file upload.\r\n");
    send(clientSocket, response, strlen(response), 0);

    int bytesRead;
    while ((bytesRead = recv(dataSocket, buffer, sizeof(buffer), 0)) > 0) {
        fwrite(buffer, 1, bytesRead, file);
    }

    fclose(file);
    closesocket(dataSocket);

    if (bytesRead == SOCKET_ERROR) {
        snprintf(response, sizeof(response), "426 Connection closed; transfer aborted.\r\n");
        send(clientSocket, response, strlen(response), 0);
    }
    else {
        snprintf(response, sizeof(response), "226 Transfer complete.\r\n");
        send(clientSocket, response, strlen(response), 0);
    }
}

void handle_retr(SOCKET clientSocket, const char* filename) {
    SOCKET dataSocket;
    FILE* file;
    char response[1024];
    char buffer[BUFFER_SIZE];
    size_t bytesRead;

    fopen_s(&file, filename, "rb");

    if (file == NULL) {
        snprintf(response, sizeof(response), "550 File not found.\r\n");
        send(clientSocket, response, strlen(response), 0);
        return;
    }

    dataSocket = (passiveSocket != INVALID_SOCKET) ? accept_pasv_connection() : get_active_connection();
    if (dataSocket == INVALID_SOCKET) {
        snprintf(response, sizeof(response), "425 Can't open data connection.\r\n");
        send(clientSocket, response, strlen(response), 0);
        fclose(file);
        return;
    }

    snprintf(response, sizeof(response), "150 Opening binary mode data connection for %s.\r\n", filename);
    send(clientSocket, response, strlen(response), 0);

    while ((bytesRead = fread(buffer, 1, sizeof(buffer), file)) > 0) {
        send(dataSocket, buffer, bytesRead, 0);
    }

    closesocket(dataSocket);
    fclose(file);

    snprintf(response, sizeof(response), "226 Transfer complete.\r\n");
    send(clientSocket, response, strlen(response), 0);
}

void handle_command(SOCKET clientSocket, char* command) {
    if (strncmp(command, "USER", 4) == 0) {
        send(clientSocket, "331 User name okay, need password.\r\n", 35, 0);
    }
    else if (strncmp(command, "PASS", 4) == 0) {
        send(clientSocket, "230 User logged in, proceed.\r\n", 30, 0);
    }
    else if (strncmp(command, "PWD", 3) == 0) {
        char cwd[BUFFER_SIZE];
        if (_getcwd(cwd, sizeof(cwd)) != NULL) {
            std::string fullpath(cwd);
            fullpath = fullpath + "\\ftp";
            char response[BUFFER_SIZE];
            snprintf(response, sizeof(response), "257 \"%s\" is the current directory.\r\n", fullpath.c_str());
            send(clientSocket, response, strlen(response), 0);
        }
        else {
            send(clientSocket, "550 Failed to get current directory.\r\n", 38, 0);
        }
    }
    else if (strncmp(command, "TYPE", 4) == 0) {
        if (strlen(command) < 6) {
            send(clientSocket, "501 Syntax error in parameters or arguments.\r\n", 46, 0);
            return;
        }

        char mode = command[5];
        if (mode == 'A') {
            transfer_mode = 'A';
            send(clientSocket, "200 Switching to ASCII mode.\r\n", 30, 0);
        }
        else if (mode == 'I') {
            transfer_mode = 'I';
            send(clientSocket, "200 Switching to Binary mode.\r\n", 31, 0);
        }
        else {
            send(clientSocket, "504 Command not implemented for that parameter.\r\n", 49, 0);
        }
    }
    else if (strncmp(command, "LIST", 4) == 0) {
        char* directory = NULL;
        if (strlen(command) > 5) {
            directory = command + 5;
            while (*directory == ' ') directory++;
        }

        SOCKET dataSocket = (passiveSocket != INVALID_SOCKET) ? accept_pasv_connection() : get_active_connection();
        if (dataSocket == INVALID_SOCKET) {
            send(clientSocket, "425 No data connection established.\r\n", 38, 0);
        }
        else {
            handle_list_old(clientSocket, dataSocket, directory);
            closesocket(dataSocket);
        }
    }
    else if (strncmp(command, "QUIT", 4) == 0) {
        send(clientSocket, "221 Goodbye.\r\n", 14, 0);
        closesocket(clientSocket);
    }
    else if (strncmp(command, "RETR", 4) == 0) {
        std::string commandToString(command);
        std::string filenameToString = commandToString.substr(5);
        filenameToString = filenameToString.substr(0, filenameToString.find("\r\n"));

        char cwd[BUFFER_SIZE];
        _getcwd(cwd, sizeof(cwd));
        std::string fullpath(cwd);
        fullpath = fullpath + "\\ftp\\" + filenameToString;
        FILE* file;
        fopen_s(&file, fullpath.c_str(), transfer_mode == 'I' ? "rb" : "r");
        if (!file) {
            printf("File not found.\n");
            return;
        }

        handle_retr(clientSocket, fullpath.c_str());
        fclose(file);
    }
    else if (strncmp(command, "STOR", 4) == 0) {
        std::string commandToString(command);
        std::string filenameToString = commandToString.substr(5);
        filenameToString = "ftp\\" + filenameToString.substr(0, filenameToString.find("\r\n"));

        FILE* file;
        fopen_s(&file, filenameToString.c_str(), transfer_mode == 'I' ? "wb" : "w");
        fclose(file);
        if (!file) {
            printf("Failed to open file for writing.\n");
            return;
        }
        handle_stor(clientSocket, filenameToString.c_str());
        
    }
    else if (strncmp(command, "PASV", 4) == 0) {
        handle_pasv_old(clientSocket);
    }
    else if (strncmp(command, "PORT", 4) == 0) {
        handle_port(clientSocket, command);
    }
    else {
        send(clientSocket, "502 Command not implemented.\r\n", 30, 0);
    }
}

SOCKET setup_passive_mode(SOCKET controlSocket, int* dataPort) {
    SOCKET dataSocket = socket(AF_INET, SOCK_STREAM, 0);
    if (dataSocket == INVALID_SOCKET) return INVALID_SOCKET;

    struct sockaddr_in dataAddr;
    dataAddr.sin_family = AF_INET;
    dataAddr.sin_port = 0;
    dataAddr.sin_addr.s_addr = INADDR_ANY;

    if (bind(dataSocket, (struct sockaddr*)&dataAddr, sizeof(dataAddr)) == SOCKET_ERROR) {
        closesocket(dataSocket);
        return INVALID_SOCKET;
    }

    int len = sizeof(dataAddr);
    getsockname(dataSocket, (struct sockaddr*)&dataAddr, &len);
    *dataPort = ntohs(dataAddr.sin_port);

    if (listen(dataSocket, SOMAXCONN) == SOCKET_ERROR) {
        closesocket(dataSocket);
        return INVALID_SOCKET;
    }

    char pasvResponse[BUFFER_SIZE];
    snprintf(pasvResponse, sizeof(pasvResponse), "227 Entering Passive Mode (127,0,0,1,%d,%d).\r\n",
        *dataPort / 256, *dataPort % 256);
    send(controlSocket, pasvResponse, strlen(pasvResponse), 0);

    return dataSocket;
}

void send_file(SOCKET dataSocket, const char* filename) {
    FILE* file;
    fopen_s(&file, filename, "rb");
    if (!file) {
        printf("File not found.\n");
        return;
    }

    char buffer[BUFFER_SIZE];
    size_t bytesRead;
    while ((bytesRead = fread(buffer, 1, BUFFER_SIZE, file)) > 0) {
        send(dataSocket, buffer, bytesRead, 0);
    }

    fclose(file);
}

void receive_file(SOCKET dataSocket, const char* filename) {
    FILE* file;
    fopen_s(&file, filename, "wb");
    if (!file) {
        printf("Failed to open file for writing.\n");
        return;
    }

    char buffer[BUFFER_SIZE];
    int bytesRead;
    while ((bytesRead = recv(dataSocket, buffer, BUFFER_SIZE, 0)) > 0) {
        fwrite(buffer, 1, bytesRead, file);
    }

    fclose(file);
}

int main() {
    initialize_winsock();

    SOCKET serverSocket = create_server_socket();
    printf("FTP Server listening on port %d\n", SERVER_PORT);

    while (1) {
        struct sockaddr_in clientAddr;
        int addrLen = sizeof(clientAddr);
        SOCKET clientSocket = accept(serverSocket, (struct sockaddr*)&clientAddr, &addrLen);

        if (clientSocket == INVALID_SOCKET) {
            printf("Accept failed.\n");
            continue;
        }

        printf("Client connected.\n");
        send(clientSocket, "220 FTP SERVER IS READY\r\n", 25, 0);

        char buffer[BUFFER_SIZE];
        while (recv(clientSocket, buffer, BUFFER_SIZE - 1, 0) > 0) {
            buffer[strcspn(buffer, "\r\n")] = 0;
            printf("Received command: %s\n", buffer);
            handle_command(clientSocket, buffer);
        }

        closesocket(clientSocket);
    }

    closesocket(serverSocket);
    WSACleanup();
    return 0;
}
