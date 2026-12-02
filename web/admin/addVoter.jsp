<%@ page import="DAO.VoterDAO,DTO.VoterDTO" %>

<%
    String name = request.getParameter("name");
    String dob = request.getParameter("dob");
    String voterId = request.getParameter("voterId");

    VoterDTO voter = new VoterDTO(name, dob, voterId);
    VoterDAO dao = new VoterDAO();

    dao.insertVoter(voter);

    response.sendRedirect("Admin_Dashboard.jsp?section=voters&msg=Voter Added Successfully");
%>
