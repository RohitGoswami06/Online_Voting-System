<%@page import="DAO.AdminLoginDAO"%>
<%@page import="java.sql.*, connection.createConnection"%>
<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    
    AdminLoginDAO loginDao = new AdminLoginDAO();
    boolean isValid = loginDao.validate(email, password);
    
    if(isValid){
        session.setAttribute("adminEmail", email);
        session.setMaxInactiveInterval(30 * 60);
        
        // Load profile pic from database
        try {
            createConnection db = new createConnection();
            Connection con = db.getCon();
            PreparedStatement ps = con.prepareStatement("SELECT profile_pic FROM admin WHERE email=?");
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if(rs.next() && rs.getString("profile_pic") != null) {
                session.setAttribute("adminProfilePic", rs.getString("profile_pic"));
            }
            con.close();
        } catch(Exception e) { e.printStackTrace(); }
        
        response.sendRedirect("Admin_Dashboard.jsp");
    } else {
        response.sendRedirect("Admin.jsp?msg=Invalid Username Or Password");
    }
%>