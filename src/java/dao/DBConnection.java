package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // UPDATE THESE CREDENTIALS IF NEEDED
    private static final String URL = "jdbc:mysql://localhost:3306/gestion_reclamation?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "2005";
    
    private static Connection connection = null;

    private DBConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() {
        if (connection == null) {
            new DBConnection();
        } else {
            try {
                if (connection.isClosed()) {
                    new DBConnection();
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }
        return connection;
    }
}
