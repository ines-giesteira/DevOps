import java.io.*;
import java.net.*;
 
/**
 * A simple TCP/IP server that sends back lines as they are typed
 * The server port must be passed as a command-line argument
 * 
 * @author lmn@isep.ipp.pt
 */
public class TCPEchoServer {
 
    private ServerSocket serverSocket;

    /**
     * Starts the EchoServer, bindind it to the specified port
     * 
     * @param port The port binded to the server at localhost
     */
    public TCPEchoServer(int port){
        serverSocket = null;

        try{
            serverSocket = new ServerSocket(port);
            System.out.println("Server successfully started and is listening on port: " + port); 
 
        } catch (IOException e) {
            System.err.println("Server exception: " + e.getMessage());
            e.printStackTrace();
        }
    }

    /**
     * Waits for a client connection and sends back lines as they are typed
     */
    public void waitConnections(){
        Socket clientSocket = null;

        while(true){
            try {
                clientSocket = serverSocket.accept();
    
                System.out.println("Connected to " + clientSocket.getInetAddress().getHostAddress() + ":" + clientSocket.getPort());
                
                BufferedReader in = new BufferedReader(new InputStreamReader(clientSocket.getInputStream()));
                PrintWriter out = new PrintWriter(clientSocket.getOutputStream(), true);
                
                String inputLine;
                while ((inputLine = in.readLine()) != null) {

                    String ReverseInputCapitalization = ReverseCapitalization(reversedString(inputLine));
                    int LowerCaseCount = qtdMinusculas(ReverseCapitalization(reversedString(inputLine)));
                    //String coolDevops = "DevOps is cool! ".repeat(LowerCaseCount);

                    out.println(LowerCaseCount+2);
                    out.println(ReverseInputCapitalization);
                    
                    out.println("The reversed string has " +  LowerCaseCount + " lowercase characters");
                    for(int i=0; i<LowerCaseCount; i++){
                        out.println("DevOps is cool!");
                    }

                    System.out.println("server received " + inputLine.length() + " bytes");
                   // out.println(inputLine.toUpperCase());
                }

                System.out.println("Client exiting...");
                in.close();
                out.close();
                clientSocket.close();
            } catch (IOException e) {
                System.err.println("Server exception: " + e.getMessage());
                e.printStackTrace();
            }
        }  
    }
    //metodo auxiliar para reverter capitalizacao
    public String ReverseCapitalization(String input){

        if(input.length() == 0){
            return null;
        }

        String ReversedString = "";

        for(int i = 0; i < input.length(); i++){
            char c = input.charAt(i);
            if(Character.isUpperCase(c)){
                ReversedString += Character.toLowerCase(c);
            } else if(Character.isLowerCase(c)){
                ReversedString += Character.toUpperCase(c);
            } else {
                ReversedString += c;
            }
        }
        return ReversedString;
    }
    //metodo auxiliar para obter String invertida
    public String reversedString(String input){
        String reversedString = "";
        for (int i = input.length()-1; i >= 0; i--){
            reversedString += input.charAt(i);
        }

        return reversedString;
    }
    //metodo auxiliar para obter contagem das letras minusculas
    public int qtdMinusculas (String input){
        int qtdMinusculas = 0;
        for (int i = input.length()-1; i >= 0; i--){
            if (Character.isLowerCase(input.charAt(i))){
                qtdMinusculas++;
            }
        }
        return qtdMinusculas;
    }




    /**
     * Creates a TCP server and waits for client connections
     * @param args The server's port should be passed here
    **/
    public static void main(String[] args) {
        if (args.length < 1){
            System.err.println("Usage: java EchoServer <port number>");
            System.exit(1);
        } 
 
        int port = Integer.parseInt(args[0]);
 
        TCPEchoServer echoServer = new TCPEchoServer(port);

        echoServer.waitConnections();
    }
}