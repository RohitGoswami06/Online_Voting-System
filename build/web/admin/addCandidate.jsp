<%@ page import="DAO.CandidateDAO,DTO.CandidateDTO,java.sql.Date" %>

<%
    if (request.getMethod().equalsIgnoreCase("POST")) {

        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String party = request.getParameter("party");
        String dob = request.getParameter("dob");

        CandidateDAO dao = new CandidateDAO();

        // ? UPDATE CASE
        if (request.getParameter("update") != null) {

            CandidateDTO dto = new CandidateDTO(
                    Integer.parseInt(id), // make sure constructor supports id
                    name,
                    party,
                    Date.valueOf(dob)
            );

            dao.updateCandidate(dto);   // update method hona chahiye DAO me
            response.sendRedirect("Admin_Dashboard.jsp?section=candidates&msg=Candidate Updated Successfully");
        } // ? ADD CASE
        else if (request.getParameter("add") != null) {

            CandidateDTO dto = new CandidateDTO(
                    name,
                    party,
                    Date.valueOf(dob)
            );

            dao.addCandidate(dto);
            response.sendRedirect("Admin_Dashboard.jsp?section=candidates&msg=Candidate Added Successfully");
        }
    }
%>
