<%@ page import="java.util.*,DAO.CandidateDAO,DAO.VotingStatusDAO" %>
<%
    VotingStatusDAO votingStatusDao = new VotingStatusDAO();
    boolean isVotingActive = votingStatusDao.isVotingActive();
    
    // Block access if voting is still active
    if(isVotingActive) {
        response.sendRedirect("Voter_Dashboard.jsp?msg=Results will be available after voting ends!");
        return;
    }
    
    int currentSessionId = votingStatusDao.getCurrentSessionId();
    String votingName = votingStatusDao.getVotingName();
    
    CandidateDAO candidateDao = new CandidateDAO();
    List<Map<String, Object>> voteResults = candidateDao.getVoteResults(currentSessionId);
    
    int totalVotes = 0;
    for(Map<String, Object> result : voteResults) {
        totalVotes += (Integer) result.get("votes");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Election Results</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="shortcut icon" href="assets/favicon.png">
    <style>
        body {
            background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)),
                url('assets/Voter_Result.jpg') center/cover;
            background-attachment: fixed;
            background-size: cover;
            min-height: 100vh;
            font-family: 'Segoe UI', sans-serif;
        }
        .results-container {
            max-width: 900px;
            margin: 50px auto;
            background: linear-gradient(rgba(255, 255, 255, 0.95), rgba(255, 255, 255, 0.95)),
                url('https://bootstrapmade.com/content/demo/Devin/assets/img/portfolio/portfolio-9.webp') center/cover;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
        }
        .result-card {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            transition: transform 0.3s;
        }
        .result-card:hover {
            transform: translateY(-5px);
        }
        .winner-badge {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 14px;
        }
        
       
    </style>
</head>
<body>
    <div class="container">
        <div class="results-container">
            
             <a href="index.jsp" class="btn btn-outline-secondary mb-3">
                    <i class="bi bi-arrow-left"></i> Back to Home
                </a>
            <div class="text-center mb-4">
               
                <h1 class="display-4 fw-bold" style="color: black;">
                    <i class="bi bi-trophy-fill" style="color: gold;"></i> Election Results
                </h1>
                <% if(votingName != null && !votingName.isEmpty()) { %>
                    <h4 class="text-muted"><%= votingName %></h4>
                <% } %>
                <p class="lead">Total Votes Cast: <strong><%= totalVotes %></strong></p>
            </div>

            <% if(voteResults.isEmpty()) { %>
                <div class="alert alert-info text-center">
                    <i class="bi bi-info-circle"></i> No votes have been cast yet.
                </div>
            <% } else { %>
                <%
                    int maxVotes = 0;
                    for(Map<String, Object> r : voteResults) {
                        int v = (Integer) r.get("votes");
                        if(v > maxVotes) maxVotes = v;
                    }
                    // Tie only among TOP position candidates with same max votes > 0
                    int tieCount = 0;
                    if(maxVotes > 0) {
                        for(Map<String, Object> r : voteResults) {
                            if((Integer) r.get("votes") == maxVotes) tieCount++;
                        }
                    }
                    boolean isTie = tieCount > 1;
                    
                    // Show tie banner
                    if(isTie) { %>
                        <div class="alert text-center fw-bold" style="background: linear-gradient(135deg, #f093fb, #f5576c); color: white; border-radius: 12px;">
                            <i class="bi bi-exclamation-triangle-fill"></i> It's a TIE! <%= tieCount %> candidates are tied with <%= maxVotes %> votes each!
                        </div>
                    <% } %>
                <% 
                    int rank = 1;
                    for(Map<String, Object> result : voteResults) {
                        int votes = (Integer) result.get("votes");
                        double percentage = totalVotes > 0 ? (votes * 100.0 / totalVotes) : 0;
                        boolean isWinner = !isTie && rank == 1 && votes > 0;
                        // Tie badge only for top position candidates (max votes), not losers
                        boolean isTied = isTie && votes == maxVotes;
                %>
                    <div class="result-card">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <div>
                                <h3 class="mb-0">
                                    <span class="badge bg-primary me-2">#<%= rank++ %></span>
                                    <%= result.get("name") %>
                                    <% if(isWinner) { %>
                                        <span class="winner-badge ms-2">
                                            <i class="bi bi-trophy-fill"></i> Winner
                                        </span>
                                    <% } else if(isTied) { %>
                                        <span class="ms-2" style="background: linear-gradient(135deg, #f7971e, #ffd200); color: #333; padding: 5px 15px; border-radius: 20px; font-size: 14px;">
                                            <i class="bi bi-hand-index-thumb-fill"></i> Tie
                                        </span>
                                    <% } %>
                                </h3>
                                <p class="text-muted mb-0"><i class="bi bi-flag-fill"></i> <%= result.get("party") %></p>
                            </div>
                            <div class="text-end">
                                <h2 class="mb-0 text-success"><%= votes %></h2>
                                <small class="text-muted">votes</small>
                            </div>
                        </div>
                        <div class="progress" style="height: 30px;">
                            <div class="progress-bar <%= isTied ? "bg-warning" : "bg-success" %>" role="progressbar" 
                                 style="width: <%= percentage %>%" 
                                 aria-valuenow="<%= percentage %>" aria-valuemin="0" aria-valuemax="100">
                                <strong><%= String.format("%.1f", percentage) %>%</strong>
                            </div>
                        </div>
                    </div>
                <% } %>
            <% } %>

        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
