import java.net.*;
import java.io.*;

public class Client {

    private Socket socket = null;               // Connection to server
    private BufferedReader keyboard = null;     // Reads input from user
    private DataOutputStream out = null;        // Sends data to server

    public Client(String address, int port) {
        try {
            // Connect to server
            socket = new Socket(address, port);
            System.out.println("Connected to server!");

            // Read user input from keyboard (modern way)
            keyboard = new BufferedReader(new InputStreamReader(System.in));

            // Send data to server
            out = new DataOutputStream(socket.getOutputStream());

            String line = "";

            // Run until user types "Over"
            while (!line.equals("Over")) {
                System.out.print("You: ");
                line = keyboard.readLine();        // Read text from keyboard
                out.writeUTF(line);                // Send to server
            }

            // Close resources
            keyboard.close();
            out.close();
            socket.close();

        } catch (IOException i) {
            System.out.println("Error: " + i);
        }
    }

    public static void main(String[] args) {
        new Client("127.0.0.1", 5000);            // Connect to server on localhost
    }
}
