<%@ page import="DAO.AdminLoginDAO, java.sql.*, connection.createConnection" %>
<%@ page import="java.io.*, jakarta.servlet.http.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%!
    // Max file size 5MB
    private static final int MAX_SIZE = 5 * 1024 * 1024;
%>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    if(session.getAttribute("adminEmail") == null) {
        response.sendRedirect("Admin.jsp?msg=Please login first!");
        return;
    }

    String adminEmail = (String) session.getAttribute("adminEmail");
    String action = request.getParameter("action");
    String resultMsg = null;

    // ===================== CHANGE PASSWORD =====================
    if("changePassword".equals(action)) {
        String currentPassword = request.getParameter("currentPassword");
        String newPassword     = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if(!newPassword.equals(confirmPassword)) {
            resultMsg = "New password and confirm password do not match!";
        } else {
            try {
                createConnection db = new createConnection();
                Connection con = db.getCon();
                PreparedStatement ps = con.prepareStatement("SELECT * FROM admin WHERE email=? AND password=?");
                ps.setString(1, adminEmail);
                ps.setString(2, currentPassword);
                ResultSet rs = ps.executeQuery();

                if(rs.next()) {
                    PreparedStatement ps2 = con.prepareStatement("UPDATE admin SET password=? WHERE email=?");
                    ps2.setString(1, newPassword);
                    ps2.setString(2, adminEmail);
                    ps2.executeUpdate();
                    resultMsg = "Password changed successfully!";
                } else {
                    resultMsg = "Current password is incorrect!";
                }
                con.close();
            } catch(Exception e) {
                resultMsg = "Error: " + e.getMessage();
            }
        }
        response.sendRedirect("Admin_Dashboard.jsp?msg=" + resultMsg);
        return;
    }

    // ===================== CHANGE PROFILE PICTURE =====================
    if("changeProfilePic".equals(action)) {
        try {
            Part filePart = request.getPart("profilePicFile");
            String originalFileName = filePart.getSubmittedFileName();
            String extension = originalFileName.substring(originalFileName.lastIndexOf("."));

            // Unique file name using timestamp
            String newFileName = "profile_" + adminEmail.replace("@","_").replace(".","_") + "_" + System.currentTimeMillis() + extension;

            // Save path
            String uploadFolder = application.getRealPath("") + File.separator + "admin" + File.separator + "assets" + File.separator + "profile_pictures";
            File uploadDir = new File(uploadFolder);
            if(!uploadDir.exists()) uploadDir.mkdirs();

            // Save file
            filePart.write(uploadFolder + File.separator + newFileName);

            // DB path
            String dbPath = "admin/assets/profile_pictures/" + newFileName;

            // Save to database
            createConnection db = new createConnection();
            Connection con = db.getCon();
            PreparedStatement ps = con.prepareStatement("UPDATE admin SET profile_pic=? WHERE email=?");
            ps.setString(1, dbPath);
            ps.setString(2, adminEmail);
            int rows = ps.executeUpdate();
            con.close();

            if(rows > 0) {
                session.setAttribute("adminProfilePic", dbPath);
                resultMsg = "Profile picture updated successfully!";
            } else {
                resultMsg = "Failed to update profile picture!";
            }
        } catch(Exception e) {
            resultMsg = "Error: " + e.getMessage();
        }
        response.sendRedirect("Admin_Dashboard.jsp?msg=" + resultMsg);
        return;
    }
%>
