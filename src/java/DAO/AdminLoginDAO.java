
package DAO;

import connection.createConnection;
import java.sql.*;

public class AdminLoginDAO {
    public boolean validate(String email, String password){
        boolean isValid = false;
        
        createConnection createCon = new createConnection();
        Connection conn = createCon.getCon();
        
        if(conn == null) {
            System.out.println("❌ Database connection is NULL! Check MySQL server and database.");
            return false;
        }
        
        try{
            
            Statement stmt = null;
            stmt = conn.createStatement();
            
            ResultSet rs = stmt.executeQuery("select * from admin where email = '"+email +"' AND password='"+password+"'");
            
            if(!rs.next()){
                isValid = false;
            }else{
                isValid = true;
            }
            
            conn.close();
        }catch(SQLException e){
            System.out.println("❌ SQL Error: " + e.getMessage());
            e.printStackTrace();
        }
        
        return isValid;
    }
}