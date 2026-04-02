import java.net.*;
import java.io.*;

public class Server {

    private Socket socket = null;             // Socket connected to client
    private ServerSocket server = null;       // Listening socket
    private DataInputStream in = null;        // Receives messages from client

    public Server(int port) {

        try {
            // Start server
            server = new ServerSocket(port);
            System.out.println("Server started on port " + port);
            System.out.println("Waiting for a client...");

            // Accept client connection
            socket = server.accept();
            System.out.println("Client connected!");

            // Stream to receive data from client
            in = new DataInputStream(socket.getInputStream());

            String line = "";

            // Keep listening until client sends "Over"
            while (!line.equals("Over")) {
                line = in.readUTF();      // Receive message
                System.out.println("Client: " + line);
            }

            System.out.println("Client ended chat. Closing connection...");

            // Close connection
            socket.close();
            in.close();
            server.close();

        } catch (IOException i) {
            System.out.println("Error: " + i);
        }
    }

    public static void main(String[] args) {
        new Server(5000);               // Server starts on port 5000
    }
}
