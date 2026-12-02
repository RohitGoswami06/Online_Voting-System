package connection;

import java.sql.*;

public class createConnection {
    
    static final String DB_URL = "jdbc:mysql://localhost:3306/admin_login";
    static final String USER = "root";
    static final String PASS = "Rohit@135135";
        
    public Connection getCon(){
        Connection conn = null; 
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");        
            conn = DriverManager.getConnection(DB_URL, USER, PASS);
            System.out.println("✅ Database connected successfully!");
        }catch(ClassNotFoundException e){
            System.out.println("❌ MySQL Driver not found: " + e.getMessage());
            e.printStackTrace();
        }catch(SQLException e){
            System.out.println("❌ Database connection failed: " + e.getMessage());
            System.out.println("Check: 1) MySQL is running 2) Database 'admin_login' exists 3) Username/Password correct");
            e.printStackTrace();
        }
        
        return conn;
        
    }
}