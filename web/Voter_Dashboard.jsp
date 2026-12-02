<%@ page import="java.util.*,DAO.CandidateDAO,DTO.CandidateDTO,DAO.VoterDAO,DAO.VotingStatusDAO" %>
<%
    // Prevent caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // Session check
    if(session.getAttribute("voterID") == null) {
        response.sendRedirect("Voter_login.jsp?msg=Please login first!");
        return;
    }
    
    String voterID = (String) session.getAttribute("voterID");
    
    // Check voting status
    VotingStatusDAO votingStatusDao = new VotingStatusDAO();
    boolean isVotingActive = votingStatusDao.isVotingActive();
    int currentSessionId = votingStatusDao.getCurrentSessionId();
    String votingName = votingStatusDao.getVotingName();
    
    // Check if already voted in current session
    VoterDAO voterDao = new VoterDAO();
    boolean hasVoted = voterDao.hasVoted(voterID, currentSessionId);
    String voterName = voterDao.getVoterName(voterID);
    
    // Get all candidates
    CandidateDAO candidateDao = new CandidateDAO();
    List<CandidateDTO> candidateList = candidateDao.getAllCandidates();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Voter Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="shortcut icon" href="assets/favicon.png">
    <style>
        body {
            background: url('assets/VoterDashboard2.jpg') center/cover;
            background-attachment: fixed;
            background-size: cover;
            background-repeat: no-repeat;
            min-height: 100vh;
            margin: 0;
            padding: 0;
        }
        
        .navbar {
            background: white !important;
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
            position: sticky !important;
            top: 0;
            z-index: 1000;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            margin: 0 !important;
            padding-top: 0 !important;
            padding-bottom: 0 !important;
        }
        
        .candidate-card {
            transition: transform 0.2s;
            background: white !important;
            border: 1px solid rgba(0, 0, 0, 0.1) !important;
        }
        .candidate-card:hover {
            transform: scale(1.02);
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            background: white !important;
        }
        
        .candidate-card .card-body {
            color: black !important;
        }
        
        .candidate-card .card-title {
            color: black !important;
            font-weight: bold;
        }
        
        .candidate-card .card-text {
            color: black !important;
        }
        
        .candidate-card .bi-person-circle {
            color: black     !important;
        }
        
        .alert {
            background: rgba(255, 255, 255, 0.95) !important;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.3);
        }
        
        h3 {
            color: black;
            /* text-shadow: 2px 2px 4px rgba(0,0,0,0.5); */
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-light bg-white" style="padding: 0 !important; margin: 0 !important;">
        <div class="container d-flex align-items-center">
            <img src="assets/Website1_logo.jpg" style="height:60px;">
            <span class="navbar-brand ms-2 mb-0"><i class="bi bi-person-badge"></i> Voter Dashboard</span>
            <div class="ms-auto">
                <span class="text-dark me-3">Welcome, <%= voterName != null ? voterName : voterID %></span>
                <% if(!isVotingActive) { %>
                <a href="Results.jsp" class="btn btn-outline-primary btn-sm me-2">
                    <i class="bi bi-bar-chart-fill"></i> View Results
                </a>
                <% } else { %>
                <button class="btn btn-outline-secondary btn-sm me-2" disabled title="Results available after voting ends">
                    <i class="bi bi-lock-fill"></i> Results Locked
                </button>
                <% } %>
                <a href="voterLogout.jsp" class="btn btn-primary btn-sm" onclick="return confirm('Are you sure you want to logout?')"><i class="bi bi-box-arrow-right"></i> Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4" style="background: rgba(255, 255, 255, 0.1); backdrop-filter: blur(15px); padding: 30px; border-radius: 20px; box-shadow: 0 8px 32px rgba(0,0,0,0.3);">
        
        <% 
            String msg = request.getParameter("msg");
            if(msg != null) {
        %>
            <div class="alert alert-info alert-dismissible fade show" role="alert">
                <strong><i class="bi bi-info-circle"></i></strong> <%= msg %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <% if(votingName != null && !votingName.isEmpty()) { %>
            <div class="alert alert-primary text-center">
                <h4><i class="bi bi-megaphone-fill"></i> <%= votingName %></h4>
            </div>
        <% } %>
        
        <% if(!isVotingActive) { %>
            <div class="alert alert-warning text-center">
                <h4><i class="bi bi-exclamation-triangle-fill"></i> Voting is Currently Closed</h4>
                <p>Please wait for start the voting process.</p>
            </div>
        <% } else if(hasVoted) { %>
            <div class="alert alert-success text-center">
                <h4><i class="bi bi-check-circle-fill"></i> Thank You!</h4>
                <p>You have already cast your vote. You cannot vote again.</p>
            </div>
        <% } else { %>
            <div class="alert alert-info text-center">
                <h5><i class="bi bi-info-circle"></i> Select a candidate to cast your vote</h5>
            </div>
        <% } %>

        <h3 class="mb-4"><i class="bi bi-people-fill"></i> Candidates List</h3>
        
        <div class="row">
            <% for(CandidateDTO candidate : candidateList) { %>
                <div class="col-md-4 mb-4">
                    <div class="card candidate-card shadow">
                        <div class="card-body text-center">
                            <i class="bi bi-person-circle" style="font-size: 4rem; color: #0d6efd;"></i>
                            <h5 class="card-title mt-3"><%= candidate.getName() %></h5>
                            <p class="card-text">
                                <strong>Party:</strong> <%= candidate.getParty() %>
                            </p>
                            
                            <% if(isVotingActive && !hasVoted) { %>
                                <form action="castVote.jsp" method="POST" onsubmit="return confirm('Are you sure you want to vote for <%= candidate.getName() %>?')">
                                    <input type="hidden" name="candidateId" value="<%= candidate.getId() %>">
                                    <button type="submit" class="btn btn-success w-100">
                                        <i class="bi bi-hand-thumbs-up"></i> Vote
                                    </button>
                                </form>
                            <% } else if(!isVotingActive) { %>
                                <button class="btn btn-secondary w-100" disabled>
                                    <i class="bi bi-lock-fill"></i> Voting Closed
                                </button>
                            <% } else { %>
                                <button class="btn btn-secondary w-100" disabled>
                                    <i class="bi bi-lock-fill"></i> Already Voted
                                </button>
                            <% } %>
                        </div>
                    </div>
                </div>
            <% } %>
        </div>
        
        <% if(candidateList.isEmpty()) { %>
            <div class="alert alert-warning text-center">
                <p>No candidates available at the moment.</p>
            </div>
        <% } %>
        
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
