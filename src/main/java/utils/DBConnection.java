package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/studentmanagement";
    private static final String USER = "root"; // default XAMPP MySQL user
    private static final String PASS = "";     // default XAMPP password (empty by default)

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // load JDBC driver
            return DriverManager.getConnection(URL, USER, PASS);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

}