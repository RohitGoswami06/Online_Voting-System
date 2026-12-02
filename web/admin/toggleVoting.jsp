<%@ page import="DAO.VotingStatusDAO" %>
<%
    // Session check
    if(session.getAttribute("adminEmail") == null) {
        response.sendRedirect("Admin.jsp?msg=Please login first!");
        return;
    }
    
    String action = request.getParameter("action");
    VotingStatusDAO dao = new VotingStatusDAO();
    
    if("start".equals(action)) {
        dao.startVoting();
    } else if("stop".equals(action)) {
        dao.stopVoting();
    }
    
    response.sendRedirect("Admin_Dashboard.jsp");
%>
