<%@ page import="DAO.VoterDAO" %>

<%
    String idStr = request.getParameter("id");

    if (idStr != null) {
        int id = Integer.parseInt(idStr);

        VoterDAO dao = new VoterDAO();
        dao.deleteVoter(id);
    }

    response.sendRedirect("Admin_Dashboard.jsp?section=voters&msg=Voter Deleted Successfully");
%>
