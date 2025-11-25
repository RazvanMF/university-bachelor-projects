import socket

HEADER = 64
PORT = 5585
# IPV4 = "192.168.1.130" # - ipconfig, search for wlan
IPV4 = socket.gethostbyname(socket.gethostname())
ADDRESS = (IPV4, PORT)
FORMAT = 'utf-8'
DISCONNECT_MESSAGE = "!disconnect"

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)  # - over the internet via IPv4, TCP protocol
client.connect(ADDRESS)


def send(msg):
    message = msg.encode(FORMAT)
    #msg_length = len(message)
    #send_length = str(msg_length).encode(FORMAT)
    #send_length += b' ' * (HEADER - len(send_length))
    #client.send(send_length)
    client.send((message))
    print(client.recv(2048).decode(FORMAT))


send("Hello!")
send(DISCONNECT_MESSAGE)