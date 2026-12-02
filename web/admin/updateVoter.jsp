<%@ page import="DAO.VoterDAO,DTO.VoterDTO" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    String name = request.getParameter("name");
    String dob = request.getParameter("dob");
    String voterId = request.getParameter("voterId");

    VoterDTO voter = new VoterDTO();
    voter.setId(id);
    voter.setName(name);
    voter.setDob(dob);
    voter.setVoterId(voterId);

    VoterDAO dao = new VoterDAO();
    dao.updateVoter(voter);

    response.sendRedirect("Admin_Dashboard.jsp?section=voters&msg=Voter Updated Successfully");
%>
