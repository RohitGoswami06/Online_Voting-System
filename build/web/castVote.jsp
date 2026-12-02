<%@ page import="DAO.VoterDAO,DAO.VotingStatusDAO" %>
<%
    // Session check
    if(session.getAttribute("voterID") == null) {
        response.sendRedirect("Voter_login.jsp?msg=Please login first!");
        return;
    }
    
    String voterID = (String) session.getAttribute("voterID");
    String candidateIdStr = request.getParameter("candidateId");
    
    if(candidateIdStr == null) {
        response.sendRedirect("Voter_Dashboard.jsp?msg=No candidate selected!");
        return;
    }
    
    try {
        // Check if voting is active
        VotingStatusDAO votingStatusDao = new VotingStatusDAO();
        if(!votingStatusDao.isVotingActive()) {
            response.sendRedirect("Voter_Dashboard.jsp?msg=Voting is currently closed!");
            return;
        }
        
        int candidateId = Integer.parseInt(candidateIdStr);
        int sessionId = votingStatusDao.getCurrentSessionId();
        
        if(sessionId == 0) {
            response.sendRedirect("Voter_Dashboard.jsp?msg=No active voting session found!");
            return;
        }
        
        VoterDAO dao = new VoterDAO();
        
        // Check if already voted in current session
        if(dao.hasVoted(voterID, sessionId)) {
            response.sendRedirect("Voter_Dashboard.jsp?msg=You have already voted in this session!");
        } else {
            // Cast vote with session ID
            boolean success = dao.castVote(voterID, candidateId, sessionId);
            
            if(success) {
                response.sendRedirect("Voter_Dashboard.jsp?msg=Vote cast successfully!");
            } else {
                response.sendRedirect("Voter_Dashboard.jsp?msg=Failed to cast vote - Database error!");
            }
        }
    } catch(Exception e) {
        e.printStackTrace();
        response.sendRedirect("Voter_Dashboard.jsp?msg=Error: " + e.getMessage());
    }
%>
