import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.net.Socket;

public class client {

    public static void main(String[] args) {

        try {

            Socket socket = new Socket("localhost", 5000);

            System.out.println("Connected to server.");

            PrintWriter output =
                new PrintWriter(socket.getOutputStream(), true);
            BufferedReader input =
                new BufferedReader(
                    new InputStreamReader(socket.getInputStream())
                );

            output.println("Hello from Client!");

            String serverMessage = input.readLine();

            System.out.println("Server: " + serverMessage);
            socket.close();

        } catch(Exception e) {

            System.out.println(e);
        }
    }
}