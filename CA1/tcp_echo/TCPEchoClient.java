import java.net.*;
import java.io.*;

/**
 * A simple TCP/IP echo client that connects to a TCP server
 * Ther server's IP and Port must be passed as command-line arguments
 * 
 * @author lmn@isep.ipp.pt
 */
public class TCPEchoClient {

    private Socket socket;

    /**
     * Connects to a TCP server living at host:port
     * 
     * @param hostname The name of the TCP server to which the client is going to connect
     * @param port The port binded to the server living at hostname
     */
    public TCPEchoClient(String hostname, int port){

        socket = null;
        try{
            socket = new Socket(hostname, port);
		} catch (UnknownHostException e) {
			System.err.println("Server not found: " + e.getMessage());
        } catch (IOException e) {
            System.out.println("I/O error: " + e.getMessage());
        }
    }

    /**
     * Repeatedly reads a line from terminal, sends it to the server, and waits for a reply 
     * Use CTRL + D to exit 
     * 
     */     
    public void sendData(){

        try{

            PrintWriter out =
                new PrintWriter(socket.getOutputStream(), true);
            BufferedReader in =
                new BufferedReader(
                    new InputStreamReader(socket.getInputStream()));
            BufferedReader stdIn =
                new BufferedReader(
                    new InputStreamReader(System.in));
            
            System.out.println("Enter data to send to the server. CTRL+C to exit");
            String userInput;
            while ((userInput = stdIn.readLine()) != null) {
                out.println(userInput);

                int n=Integer.parseInt(in.readLine());

                for(int i=0; i<n; i++){
                    String resposta=stdIn.readLine();
                    out.println("Server replied:" + resposta);
                }
                
                System.out.println(in.readLine());
            }

            System.out.println("Closing client...");
            in.close();
            out.close();
            stdIn.close();
            socket.close();

		} catch (UnknownHostException e) {
			System.err.println("Server not found: " + e.getMessage());

		} catch (IOException e) {
			System.err.println("I/O error: " + e.getMessage());
		}
        
    }

    /**
     * Creates a TCP client and connects to a TCP server
     * @param args The server's name and port should be passed here
    **/
	public static void main(String[] args) {
        if (args.length != 2) {
            System.err.println(
                "Usage: java EchoClient <host ip/name> <port number>");
            System.exit(1);
        }

		String hostName = args[0];
		int port = Integer.parseInt(args[1]);

        TCPEchoClient echoClient = new TCPEchoClient(hostName,port);

        echoClient.sendData();
	}
}