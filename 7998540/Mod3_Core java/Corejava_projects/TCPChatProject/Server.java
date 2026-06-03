import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.net.ServerSocket;
import java.net.Socket;

public class Server {

    public static void main(String[] args) {

        try {
            ServerSocket serverSocket = new ServerSocket(5000);

            System.out.println("Server started...");
            System.out.println("Waiting for client connection...");
            Socket socket = serverSocket.accept();

            System.out.println("Client connected.");

            BufferedReader input =
                new BufferedReader(
                    new InputStreamReader(socket.getInputStream())
                );

            PrintWriter output =
                new PrintWriter(socket.getOutputStream(), true);

            String clientMessage = input.readLine();

            System.out.println("Client: " + clientMessage);

            output.println("Hello from Server!");

            socket.close();

            serverSocket.close();

        } catch(Exception e) {

            System.out.println(e);
        }
    }
}