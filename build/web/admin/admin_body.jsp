<%@ page import="java.util.*,DAO.CandidateDAO,DTO.CandidateDTO,DAO.VoterDAO,DTO.VoterDTO" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    List<CandidateDTO> candidateList = (List<CandidateDTO>) request.getAttribute("candidateList");
    int candidateCount = (Integer) request.getAttribute("candidateCount");
    List<VoterDTO> voterList = (List<VoterDTO>) request.getAttribute("voterList");
    int voterCount = (Integer) request.getAttribute("voterCount");
    List<Map<String, Object>> voteResults = (List<Map<String, Object>>) request.getAttribute("voteResults");
    List<Map<String, Object>> voteHistory = (List<Map<String, Object>>) request.getAttribute("voteHistory");
    boolean isVotingActive = (Boolean) request.getAttribute("isVotingActive");
    String[] votingTimes = (String[]) request.getAttribute("votingTimes");
%>

<!-- DASHBOARD -->
<div id="dashboard">
    <div class="row">
        <br>
        <br>
        <h3><u><b>Dashboard</b></u></h3>
        
        <!-- Voting Control -->
        <div class="col-md-12 mb-4">
            <div class="card p-3">
                <h5><i class="bi bi-clock-history"></i> Voting Schedule</h5>
                <div class="row">
                    <div class="col-md-6">
                        <p class="mb-2">Status: 
                            <% if(isVotingActive) { %>
                                <span class="badge bg-success"><i class="bi bi-check-circle"></i> Active</span>
                            <% } else { %>
                                <span class="badge bg-danger"><i class="bi bi-x-circle"></i> Inactive</span>
                            <% } %>
                        </p>
                        <% if(votingTimes[0] != null && votingTimes[1] != null) { %>
                            <p class="mb-0"><strong>Start:</strong> <%= votingTimes[0] %></p>
                            <p class="mb-0"><strong>End:</strong> <%= votingTimes[1] %></p>
                        <% } else { %>
                            <p class="text-muted">No schedule set</p>
                        <% } %>
                    </div>
                    <div class="col-md-6">
                        <form action="setVotingSchedule.jsp" method="POST" onsubmit="return confirmStartVoting()">
                            <div class="mb-3">
                                <label class="form-label"><i class="bi bi-tag-fill"></i> Voting Name</label>
                                <input type="text" name="votingName" class="form-control" 
                                       placeholder="e.g., General Election 2024" 
                                       required <% if(isVotingActive) { %>disabled<% } %>>
                            </div>
                            <div class="mb-3">
                                <label class="form-label"><i class="bi bi-hourglass-split"></i> Enter Duration (in minutes)</label>
                                <input type="number" name="duration" class="form-control" 
                                       placeholder="e.g., 30 for 30 minutes" 
                                       min="1" max="1440" required <% if(isVotingActive) { %>disabled<% } %>>
                                <small class="text-muted">Enter 60 for 1 hour, 120 for 2 hours, etc.</small>
                            </div>
                            <button type="submit" class="btn btn-success btn-sm w-100" <% if(isVotingActive) { %>disabled<% } %>>
                                <i class="bi bi-play-circle"></i> Start New Voting Session
                            </button>
                            <% if(isVotingActive) { %>
                                <small class="text-danger d-block mt-2">
                                    <i class="bi bi-exclamation-triangle"></i> Wait for current voting to end
                                </small>
                            <% } %>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="col-md-6">
            <div class="card p-4 text-center ">
                <br>
                <i class="fas fa-chalkboard-teacher text-primary mb-4"
                    style=" color: balack ; font-size: 4rem;"></i>
                <h6>Total Candidates</h6>
                <h2>
                    <%= candidateCount%>
                </h2>

            </div>
        </div>
        <div class="col-md-6">
            <div class="card p-4 text-center">
                <br>
                <i class="fas fa-chalkboard-teacher text-success mb-4"
                    style=" color: balack ; font-size: 4rem;"></i>
                <h6>Total Voters</h6>
                <h2>
                    <%= voterCount%>
                </h2>

            </div>
        </div>
    </div>
</div>

<!-- CANDIDATES -->
<div id="candidates" class="hidden">
    
    <!-- Success Message -->
    <%
        String msg = request.getParameter("msg");
        String section = request.getParameter("section");
        if (msg != null && "candidates".equals(section)) {
    %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill"></i> <%= msg %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>
    
    <!-- Add/Edit Candidate Form -->
    <div class="card mb-4" id="candidateFormCard" style="display:none;">
        <div class="card-header d-flex justify-content-between">
            <h5 id="candidateFormTitle">Add Candidate</h5>
            <button class="btn btn-sm btn-secondary" onclick="hideCandidateForm()"><i class="bi bi-arrow-left"></i> Back to List</button>
        </div>
        <div class="card-body">
            <form method="post" action="addCandidate.jsp">
                <input type="hidden" name="id" id="candidateFormId">
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-person-fill"></i> Candidate Name</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-person"></i></span>
                        <input name="name" id="candidateFormName" class="form-control" placeholder="Enter candidate name" required>
                    </div>
                </div>
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-flag-fill"></i> Party Name</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-flag"></i></span>
                        <input name="party" id="candidateFormParty" class="form-control" placeholder="Enter party name" required>
                    </div>
                </div>
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-calendar-fill"></i> Date of Birth</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-calendar"></i></span>
                        <input name="dob" id="candidateFormDob" type="date" class="form-control" required>
                    </div>
                </div>
                <button type="submit" name="add" id="candidateAddBtn" class="btn btn-primary"><i class="bi bi-plus-circle"></i> Add Candidate</button>
                <button type="submit" name="update" id="candidateUpdateBtn" class="btn btn-success" style="display:none;"><i class="bi bi-check-circle"></i> Update Candidate</button>
            </form>
        </div>
    </div>

    <!-- Candidate List -->
    <div class="card" id="candidateListCard">
        <br>
        <div class="card-header d-flex justify-content-between">
            <h4><b><u>Candidate Management</u></b></h4>
            <button class="btn btn-primary btn-sm" onclick="showCandidateForm()">
                <i class="bi bi-plus-circle"></i> Add Candidate
            </button>
        </div>
        <div class="card-body">
            <table class="table">
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Party Name</th>
                        <th>Date of Birth</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="candidateTable">
                    <% for (CandidateDTO c : candidateList) {%>
                        <tr>
                            <td><%= c.getName()%></td>
                            <td><%= c.getParty()%></td>
                            <td><%= c.getDob()%></td>
                            <td>
                                <a href="deleteCandidate.jsp?id=<%= c.getId()%>" class="btn btn-danger btn-sm"
                                    onclick="return confirm('Delete this candidate?')">
                                    <i class="bi bi-trash"></i>
                                </a>
                                <button class="btn btn-warning btn-sm" 
                                    onclick="editCandidateForm('<%= c.getId()%>', '<%= c.getName()%>', '<%= c.getParty()%>', '<%= c.getDob()%>')">
                                    <i class="bi bi-pencil-square"></i>
                                </button>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- VOTERS -->
<div id="voters" class="hidden">
    
    <!-- Success Message -->
    <%
        String msgVoter = request.getParameter("msg");
        String sectionVoter = request.getParameter("section");
        if (msgVoter != null && "voters".equals(sectionVoter)) {
    %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill"></i> <%= msgVoter %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>
    
    <!-- Add/Edit Voter Form -->
    <div class="card mb-4" id="voterFormCard" style="display:none;">
        <div class="card-header d-flex justify-content-between">
            <h5 id="voterFormTitle">Add Voter</h5>
            <button class="btn btn-sm btn-secondary" onclick="hideVoterForm()"><i class="bi bi-arrow-left"></i> Back to List</button>
        </div>
        <div class="card-body">
            <form method="post" id="voterFormMain" action="addVoter.jsp">
                <input type="hidden" name="id" id="voterFormId">
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-person-fill"></i> Voter Name</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-person"></i></span>
                        <input name="name" id="voterFormName" class="form-control" placeholder="Enter voter name" required>
                    </div>
                </div>
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-calendar-fill"></i> Date of Birth</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-calendar"></i></span>
                        <input name="dob" id="voterFormDob" type="date" class="form-control" required>
                    </div>
                </div>
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-card-text"></i> Voter ID</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-card-text"></i></span>
                        <input name="voterId" id="voterFormVoterId" class="form-control" placeholder="Enter voter ID" required>
                    </div>
                </div>
                <button type="submit" id="voterAddBtn" class="btn btn-primary"><i class="bi bi-plus-circle"></i> Add Voter</button>
                <button type="submit" id="voterUpdateBtn" class="btn btn-success" style="display:none;"><i class="bi bi-check-circle"></i> Update Voter</button>
            </form>
        </div>
    </div>

    <!-- Voter List -->
    <div class="card" id="voterListCard">
        <br>
        <div class="card-header d-flex justify-content-between">
            <h4><b><u>Voter Registration</u></b></h4>
            <button class="btn btn-primary btn-sm" onclick="showVoterForm()">
                <i class="bi bi-plus-circle"></i> Add Voter
            </button>
        </div>
        <div class="card-body">
            <table class="table">
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Date of Birth</th>
                        <th>Voter ID</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (VoterDTO v : voterList) {%>
                        <tr>
                            <td><%= v.getName()%></td>
                            <td><%= v.getDob()%></td>
                            <td><%= v.getVoterId()%></td>
                            <td>
                                <button class="btn btn-warning btn-sm"
                                    onclick="editVoterForm('<%= v.getId()%>', '<%= v.getName()%>', '<%= v.getDob()%>', '<%= v.getVoterId()%>')">
                                    <i class="bi bi-pencil-square"></i>
                                </button>
                                <a href="deleteVoter.jsp?id=<%= v.getId()%>" class="btn btn-danger btn-sm"
                                    onclick="return confirm('Delete this voter?')">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </td>
                        </tr>
                    <% }%>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- RESULTS -->
<div id="results" class="hidden">
    <div class="card">
        <br>
        <div class="card-header">
            <h4><b><u><i class="bi bi-bar-chart-fill"></i> Election Results</u></b></h4>
        </div>
        <div class="card-body">
            <table class="table table-striped table-hover">
                <thead class="table-primary">
                    <tr>
                        <th>#</th>
                        <th>Candidate Name</th>
                        <th>Party</th>
                        <th>Total Votes</th>
                        <th>Percentage</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        int totalVotes = 0;
                        for(Map<String, Object> result : voteResults) {
                            totalVotes += (Integer) result.get("votes");
                        }
                        
                        // Tie only among TOP position candidates with same max votes > 0
                        int maxVotesAdmin = 0;
                        for(Map<String, Object> r : voteResults) {
                            int v = (Integer) r.get("votes");
                            if(v > maxVotesAdmin) maxVotesAdmin = v;
                        }
                        int tieCountAdmin = 0;
                        if(maxVotesAdmin > 0) {
                            for(Map<String, Object> r : voteResults) {
                                if((Integer) r.get("votes") == maxVotesAdmin) tieCountAdmin++;
                            }
                        }
                        boolean isTieAdmin = tieCountAdmin > 1;
                        
                        int rank = 1;
                        for(Map<String, Object> result : voteResults) {
                            int votes = (Integer) result.get("votes");
                            double percentage = totalVotes > 0 ? (votes * 100.0 / totalVotes) : 0;
                            // Tie badge only for top position (max votes), not losers
                            boolean isTiedAdmin = isTieAdmin && votes == maxVotesAdmin;
                    %>
                        <tr>
                            <td><strong><%= rank++ %></strong></td>
                            <td>
                                <%= result.get("name") %>
                                <% if(isTiedAdmin) { %>
                                    <span class="badge bg-warning text-dark ms-1"><i class="bi bi-hand-index-thumb-fill"></i> Tie</span>
                                <% } else if(rank == 2 && votes > 0) { %>
                                    <span class="badge bg-success ms-1"><i class="bi bi-trophy-fill"></i> Winner</span>
                                <% } %>
                            </td>
                            <td><%= result.get("party") %></td>
                            <td><span class="badge bg-success"><%= votes %></span></td>
                            <td>
                                <div class="progress" style="height: 25px;">
                                    <div class="progress-bar <%= isTiedAdmin ? "bg-warning" : "bg-info" %>" role="progressbar" 
                                         style="width: <%= percentage %>%" 
                                         aria-valuenow="<%= percentage %>" aria-valuemin="0" aria-valuemax="100">
                                        <%= String.format("%.1f", percentage) %>%
                                    </div>
                                </div>
                            </td>
                        </tr>
                    <% } %>
                    
                    <% if(voteResults.isEmpty()) { %>
                        <tr>
                            <td colspan="5" class="text-center text-muted">
                                <i class="bi bi-info-circle"></i> No votes cast yet
                            </td>
                        </tr>
                    <% } %>
                </tbody>
                <tfoot>
                    <tr class="table-secondary">
                        <td colspan="3" class="text-end"><strong>Total Votes:</strong></td>
                        <td colspan="2"><strong><%= totalVotes %></strong></td>
                    </tr>
                </tfoot>
            </table>
        </div>
    </div>
</div>

<!-- VOTE HISTORY -->
<div id="history" class="hidden">
    <div class="card">
        <br>
        <div class="card-header">
            <h4><b><u><i class="bi bi-clock-history"></i> Vote Submission History</u></b></h4>
            <small class="text-muted">Showing votes for current session only</small>
        </div>
        <div class="card-body">
            <table class="table table-striped table-hover">
                <thead class="table-info">
                    <tr>
                        <th>#</th>
                        <th>Voter ID</th>
                        <th>Voter Name</th>
                        <th>Voted For</th>
                        <th>Party</th>
                        <th>Date & Time</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy hh:mm:ss a");
                        int count = 1;
                        for(Map<String, Object> record : voteHistory) {
                    %>
                        <tr>
                            <td><%= count++ %></td>
                            <td><span class="badge bg-primary"><%= record.get("voter_id") %></span></td>
                            <td><%= record.get("voter_name") %></td>
                            <td><strong><%= record.get("candidate_name") %></strong></td>
                            <td><%= record.get("party") %></td>
                            <td><i class="bi bi-calendar-check"></i> <%= sdf.format(record.get("vote_time")) %></td>
                        </tr>
                    <% } %>
                    
                    <% if(voteHistory.isEmpty()) { %>
                        <tr>
                            <td colspan="6" class="text-center text-muted">
                                <i class="bi bi-info-circle"></i> No votes submitted in current session
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>