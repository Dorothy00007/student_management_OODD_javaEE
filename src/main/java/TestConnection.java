public class TestConnection {
    public static void main(String[] args) {
        if (utils.DBConnection.getConnection() != null) {
            System.out.println("Database Connected Successfully!");
            
        } else {
            System.out.println("Connection Failed!");
        }
    }
}