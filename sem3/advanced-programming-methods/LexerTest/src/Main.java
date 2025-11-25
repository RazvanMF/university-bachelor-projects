import java.io.*;

// Press Shift twice to open the Search Everywhere dialog and type `show whitespaces`,
// then press Enter. You can now see whitespace characters in your code.
public class Main {
    public static void main(String[] args) throws IOException {
        BufferedReader file = new BufferedReader(new FileReader("source-file.txt"));
        StringBuilder data = new StringBuilder();
        String currentToken = "";
        while ((currentToken = file.readLine()) != null) {
            data.append(currentToken.strip());


        }
        file.close();
        System.out.println(data);
    }
}