<%@ page import="DAO.VotingStatusDAO,java.time.LocalDateTime,java.time.format.DateTimeFormatter,java.sql.*,connection.createConnection" %>
<%
    // Session check
    if(session.getAttribute("adminEmail") == null) {
        response.sendRedirect("Admin.jsp?msg=Please login first!");
        return;
    }
    
    String durationStr = request.getParameter("duration");
    String votingName = request.getParameter("votingName");
    
    if(durationStr != null && votingName != null) {
        try {
            VotingStatusDAO dao = new VotingStatusDAO();
            
            // Check if voting is currently active
            if(dao.isVotingActive()) {
                response.sendRedirect("Admin_Dashboard.jsp?msg=Cannot start new voting while current voting is active!");
                return;
            }
            
            int durationMinutes = Integer.parseInt(durationStr);
            
            // Calculate start and end time
            LocalDateTime now = LocalDateTime.now();
            LocalDateTime endTime = now.plusMinutes(durationMinutes);
            
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
            String startTime = now.format(formatter);
            String endTimeStr = endTime.format(formatter);
            
            // Clear previous session votes
            try {
                createConnection db = new createConnection();
                Connection con = db.getCon();
                if(con != null) {
                    Statement stmt = con.createStatement();
                    try {
                        stmt.executeUpdate("DELETE FROM votes");
                        stmt.executeUpdate("ALTER TABLE votes AUTO_INCREMENT = 1");
                    } catch(SQLException e) {
                        // Table might not exist yet, that's okay
                        System.out.println("Note: Could not clear votes - " + e.getMessage());
                    }
                    con.close();
                } else {
                    response.sendRedirect("Admin_Dashboard.jsp?msg=Database connection failed!");
                    return;
                }
            } catch(Exception e) {
                e.printStackTrace();
                response.sendRedirect("Admin_Dashboard.jsp?msg=Error clearing votes: " + e.getMessage());
                return;
            }
            
            boolean success = dao.setVotingSchedule(startTime, endTimeStr, votingName);
            
            if(success) {
                response.sendRedirect("Admin_Dashboard.jsp?msg=New voting session started successfully!");
            } else {
                response.sendRedirect("Admin_Dashboard.jsp?msg=Failed to set schedule - Check database!");
            }
        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("Admin_Dashboard.jsp?msg=Error: " + e.getMessage());
        }
    } else {
        response.sendRedirect("Admin_Dashboard.jsp?msg=Missing voting name or duration!");
    }
%>
