<%@ page import="java.sql.*" %>
<%@ page import="connection.createConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Connection Test</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .success { color: green; }
        .error { color: red; }
        .table-section { margin: 30px 0; }
    </style>
</head>
<body>
    <div class="container mt-5">
        <h1 class="text-center mb-4">🔍 Database Connection Test</h1>
        
        <%
            createConnection db = new createConnection();
            Connection con = null;
            
            try {
                con = db.getCon();
                
                if(con != null && !con.isClosed()) {
                    out.println("<div class='alert alert-success'>");
                    out.println("<h3 class='success'>✅ Database Connected Successfully!</h3>");
                    out.println("<p><strong>Database:</strong> admin_login</p>");
                    out.println("<p><strong>Status:</strong> Active</p>");
                    out.println("</div>");
                    
                    // Test 1: Admin Table
                    out.println("<div class='table-section'>");
                    out.println("<h3>📋 Table 1: admin</h3>");
                    Statement stmt1 = con.createStatement();
                    ResultSet rs1 = stmt1.executeQuery("SELECT * FROM admin");
                    
                    if(rs1.next()) {
                        out.println("<table class='table table-bordered'>");
                        out.println("<tr><th>ID</th><th>Email</th><th>Password</th></tr>");
                        do {
                            out.println("<tr>");
                            out.println("<td>" + rs1.getInt("id") + "</td>");
                            out.println("<td>" + rs1.getString("email") + "</td>");
                            out.println("<td>" + rs1.getString("password") + "</td>");
                            out.println("</tr>");
                        } while(rs1.next());
                        out.println("</table>");
                    } else {
                        out.println("<p class='text-warning'>⚠️ No data found in admin table</p>");
                    }
                    out.println("</div>");
                    
                    // Test 2: Candidates Table
                    out.println("<div class='table-section'>");
                    out.println("<h3>📋 Table 2: candidates</h3>");
                    Statement stmt2 = con.createStatement();
                    ResultSet rs2 = stmt2.executeQuery("SELECT * FROM candidates");
                    
                    if(rs2.next()) {
                        out.println("<table class='table table-bordered'>");
                        out.println("<tr><th>ID</th><th>Name</th><th>Party</th><th>DOB</th></tr>");
                        do {
                            out.println("<tr>");
                            out.println("<td>" + rs2.getInt("id") + "</td>");
                            out.println("<td>" + rs2.getString("name") + "</td>");
                            out.println("<td>" + rs2.getString("party") + "</td>");
                            out.println("<td>" + rs2.getDate("dob") + "</td>");
                            out.println("</tr>");
                        } while(rs2.next());
                        out.println("</table>");
                    } else {
                        out.println("<p class='text-warning'>⚠️ No data found in candidates table</p>");
                    }
                    out.println("</div>");
                    
                    // Test 3: Voters Table
                    out.println("<div class='table-section'>");
                    out.println("<h3>📋 Table 3: voters</h3>");
                    Statement stmt3 = con.createStatement();
                    ResultSet rs3 = stmt3.executeQuery("SELECT * FROM voters");
                    
                    if(rs3.next()) {
                        out.println("<table class='table table-bordered'>");
                        out.println("<tr><th>ID</th><th>Name</th><th>DOB</th><th>Voter ID</th></tr>");
                        do {
                            out.println("<tr>");
                            out.println("<td>" + rs3.getInt("id") + "</td>");
                            out.println("<td>" + rs3.getString("name") + "</td>");
                            out.println("<td>" + rs3.getString("dob") + "</td>");
                            out.println("<td>" + rs3.getString("voter_id") + "</td>");
                            out.println("</tr>");
                        } while(rs3.next());
                        out.println("</table>");
                    } else {
                        out.println("<p class='text-warning'>⚠️ No data found in voters table</p>");
                    }
                    out.println("</div>");
                    
                    // Test 4: Votes Table
                    out.println("<div class='table-section'>");
                    out.println("<h3>📋 Table 4: votes</h3>");
                    Statement stmt4 = con.createStatement();
                    ResultSet rs4 = stmt4.executeQuery("SELECT * FROM votes");
                    
                    if(rs4.next()) {
                        out.println("<table class='table table-bordered'>");
                        out.println("<tr><th>ID</th><th>Voter ID</th><th>Candidate ID</th><th>Session ID</th><th>Vote Time</th></tr>");
                        do {
                            out.println("<tr>");
                            out.println("<td>" + rs4.getInt("id") + "</td>");
                            out.println("<td>" + rs4.getString("voter_id") + "</td>");
                            out.println("<td>" + rs4.getInt("candidate_id") + "</td>");
                            out.println("<td>" + rs4.getInt("voting_session_id") + "</td>");
                            out.println("<td>" + rs4.getTimestamp("vote_time") + "</td>");
                            out.println("</tr>");
                        } while(rs4.next());
                        out.println("</table>");
                    } else {
                        out.println("<p class='text-warning'>⚠️ No data found in votes table</p>");
                    }
                    out.println("</div>");
                    
                    // Test 5: Voting Status Table
                    out.println("<div class='table-section'>");
                    out.println("<h3>📋 Table 5: voting_status</h3>");
                    Statement stmt5 = con.createStatement();
                    ResultSet rs5 = stmt5.executeQuery("SELECT * FROM voting_status");
                    
                    if(rs5.next()) {
                        out.println("<table class='table table-bordered'>");
                        out.println("<tr><th>ID</th><th>Start Time</th><th>End Time</th><th>Voting Name</th><th>Is Active</th></tr>");
                        do {
                            out.println("<tr>");
                            out.println("<td>" + rs5.getInt("id") + "</td>");
                            out.println("<td>" + rs5.getTimestamp("start_time") + "</td>");
                            out.println("<td>" + rs5.getTimestamp("end_time") + "</td>");
                            out.println("<td>" + rs5.getString("voting_name") + "</td>");
                            out.println("<td>" + rs5.getInt("is_active") + "</td>");
                            out.println("</tr>");
                        } while(rs5.next());
                        out.println("</table>");
                    } else {
                        out.println("<p class='text-warning'>⚠️ No data found in voting_status table</p>");
                    }
                    out.println("</div>");
                    
                } else {
                    out.println("<div class='alert alert-danger'>");
                    out.println("<h3 class='error'>❌ Database Connection Failed!</h3>");
                    out.println("<p>Connection is NULL or closed</p>");
                    out.println("</div>");
                }
                
            } catch(Exception e) {
                out.println("<div class='alert alert-danger'>");
                out.println("<h3 class='error'>❌ Error Occurred!</h3>");
                out.println("<p><strong>Error Message:</strong> " + e.getMessage() + "</p>");
                out.println("<pre>");
                e.printStackTrace(new java.io.PrintWriter(out));
                out.println("</pre>");
                out.println("</div>");
            } finally {
                if(con != null) {
                    try {
                        con.close();
                        out.println("<div class='alert alert-info mt-4'>");
                        out.println("<p>✅ Database connection closed successfully</p>");
                        out.println("</div>");
                    } catch(SQLException e) {
                        out.println("<p class='error'>Error closing connection: " + e.getMessage() + "</p>");
                    }
                }
            }
        %>
        
        <div class="text-center mt-4 mb-5">
            <a href="index.jsp" class="btn btn-primary">Back to Home</a>
            <a href="admin/Admin.jsp" class="btn btn-secondary">Admin Login</a>
        </div>
    </div>
</body>
</html>
