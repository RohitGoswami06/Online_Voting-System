<%@ page import="java.sql.*,connection.createConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Voting Status</title>
    <style>
        body { font-family: Arial; padding: 20px; }
        .success { color: green; }
        .error { color: red; }
        table { border-collapse: collapse; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
    </style>
</head>
<body>
    <h2>Voting Status Database Test</h2>
    
    <%
        try {
            createConnection db = new createConnection();
            Connection con = db.getCon();
            
            if(con != null) {
                out.println("<p class='success'>✅ Database connected successfully!</p>");
                
                // Check if voting_status table exists
                DatabaseMetaData meta = con.getMetaData();
                ResultSet tables = meta.getTables(null, null, "voting_status", null);
                
                if(tables.next()) {
                    out.println("<p class='success'>✅ voting_status table exists</p>");
                    
                    // Check data in voting_status table
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM voting_status");
                    
                    out.println("<h3>Current Data in voting_status table:</h3>");
                    out.println("<table>");
                    out.println("<tr><th>ID</th><th>Start Time</th><th>End Time</th><th>Voting Name</th><th>Is Active</th></tr>");
                    
                    boolean hasData = false;
                    while(rs.next()) {
                        hasData = true;
                        out.println("<tr>");
                        out.println("<td>" + rs.getInt("id") + "</td>");
                        out.println("<td>" + rs.getTimestamp("start_time") + "</td>");
                        out.println("<td>" + rs.getTimestamp("end_time") + "</td>");
                        out.println("<td>" + rs.getString("voting_name") + "</td>");
                        out.println("<td>" + rs.getInt("is_active") + "</td>");
                        out.println("</tr>");
                    }
                    out.println("</table>");
                    
                    if(!hasData) {
                        out.println("<p class='error'>❌ No data found in voting_status table!</p>");
                        out.println("<p>Inserting default row...</p>");
                        
                        // Insert default row
                        String insertSQL = "INSERT INTO voting_status (id, start_time, end_time, voting_name, is_active) VALUES (1, NULL, NULL, NULL, 0)";
                        int result = stmt.executeUpdate(insertSQL);
                        
                        if(result > 0) {
                            out.println("<p class='success'>✅ Default row inserted successfully!</p>");
                            out.println("<p><a href='testVotingStatus.jsp'>Refresh to see data</a></p>");
                        } else {
                            out.println("<p class='error'>❌ Failed to insert default row</p>");
                        }
                    }
                    
                    rs.close();
                    stmt.close();
                } else {
                    out.println("<p class='error'>❌ voting_status table does NOT exist!</p>");
                    out.println("<p>Creating table...</p>");
                    
                    Statement stmt = con.createStatement();
                    String createTable = "CREATE TABLE voting_status (" +
                                       "id INT PRIMARY KEY, " +
                                       "start_time DATETIME, " +
                                       "end_time DATETIME, " +
                                       "voting_name VARCHAR(255), " +
                                       "is_active INT DEFAULT 0)";
                    stmt.executeUpdate(createTable);
                    
                    String insertSQL = "INSERT INTO voting_status (id, start_time, end_time, voting_name, is_active) VALUES (1, NULL, NULL, NULL, 0)";
                    stmt.executeUpdate(insertSQL);
                    
                    out.println("<p class='success'>✅ Table created and default row inserted!</p>");
                    out.println("<p><a href='testVotingStatus.jsp'>Refresh to see data</a></p>");
                    
                    stmt.close();
                }
                
                con.close();
            } else {
                out.println("<p class='error'>❌ Database connection is NULL!</p>");
            }
            
        } catch(Exception e) {
            out.println("<p class='error'>❌ Error: " + e.getMessage() + "</p>");
            out.println("<pre>");
            e.printStackTrace(new java.io.PrintWriter(out));
            out.println("</pre>");
        }
    %>
    
    <hr>
    <p><a href="Admin_Dashboard.jsp">← Back to Admin Dashboard</a></p>
</body>
</html>
