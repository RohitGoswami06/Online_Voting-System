<%@ page import="DAO.VoterDAO" %>
<%
    String voterId = request.getParameter("voterId");
    String dob = request.getParameter("dob");
    
    VoterDAO dao = new VoterDAO();
    boolean isValid = dao.validateVoter(voterId, dob);
    
    if(isValid) {
        session.setAttribute("voterID", voterId);
        session.setMaxInactiveInterval(30 * 60); // 30 minutes
        response.sendRedirect("Voter_Dashboard.jsp");
    } else {
        response.sendRedirect("Voter_login.jsp?msg=Invalid Voter ID or Date of Birth");
    }
%>
