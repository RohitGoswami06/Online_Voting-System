<%@ page import="connection.createConnection,java.sql.*" %>

<%
    String id = request.getParameter("id");

    if (id != null) {

        createConnection db = new createConnection();
        Connection con = db.getCon();

        PreparedStatement ps = con.prepareStatement(
                "DELETE FROM candidates WHERE id=?");

        ps.setInt(1, Integer.parseInt(id));
        ps.executeUpdate();

        // Reset AUTO_INCREMENT
        Statement stmt = con.createStatement();
        stmt.executeUpdate("ALTER TABLE candidates AUTO_INCREMENT = 1");
        stmt.executeUpdate("SET @count = 0");
        stmt.executeUpdate("UPDATE candidates SET id = @count:= @count + 1");

        con.close();
    }

    response.sendRedirect("Admin_Dashboard.jsp?section=candidates&msg=Candidate Deleted Successfully");
%>
