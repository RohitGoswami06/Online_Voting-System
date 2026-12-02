<%@ page import="java.util.*,DAO.CandidateDAO,DTO.CandidateDTO" %>
<%@ page import="java.util.*,DAO.VoterDAO,DTO.VoterDTO" %>
<%@ page import="DAO.VotingStatusDAO" %>

<%
    // Prevent caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // Session check
    if(session.getAttribute("adminEmail") == null) {
        response.sendRedirect("Admin.jsp?msg=Please login !");
        return;
    }
%>

<%
    CandidateDAO dao = new CandidateDAO();
    List<CandidateDTO> candidateList = dao.getAllCandidates();
    int candidateCount = dao.getCandidateCount();

    VoterDAO voterDao = new VoterDAO();
    List<VoterDTO> voterList = voterDao.getAllVoters();
    int voterCount = voterList.size();
    
    VotingStatusDAO votingStatusDao = new VotingStatusDAO();
    boolean isVotingActive = votingStatusDao.isVotingActive();
    String[] votingTimes = votingStatusDao.getVotingTimes();
    int currentSessionId = votingStatusDao.getCurrentSessionId();
    
    List<Map<String, Object>> voteResults = dao.getVoteResults(currentSessionId);
    List<Map<String, Object>> voteHistory = voterDao.getVoteHistory(currentSessionId);

    // Set attributes for included JSP
    request.setAttribute("candidateList", candidateList);
    request.setAttribute("candidateCount", candidateCount);
    request.setAttribute("voterList", voterList);
    request.setAttribute("voterCount", voterCount);
    request.setAttribute("voteResults", voteResults);
    request.setAttribute("isVotingActive", isVotingActive);
    request.setAttribute("votingTimes", votingTimes);
    request.setAttribute("voteHistory", voteHistory);
%>



<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AdminPanel</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="shortcut icon" href="assets/logo/favicon2.png">


    <style>
        body {
            background: linear-gradient(rgba(255, 255, 255, 0.7), rgba(255, 255, 255, 0.7)),
                url('assets/Admin_Slidebar.jpg') center/cover;
            background-size: cover;
            font-family: 'Segoe UI', sans-serif;
        }

        .sidebar {
            width: 240px;
            height: 100vh;
            position: fixed;
            background: white !important;
            border-right: 1px solid #ddd;
            transition: all 0.3s;
        }

        .sidebar.collapsed {
            width: 70px;
        }

        .sidebar.collapsed .nav-link span {
            display: none;
        }

        .sidebar.collapsed img {
            width: 40px;
            height: auto;
        }

        .sidebar .nav-link {
            padding: 12px 18px;
            margin-bottom: 6px;
            border-radius: 10px;
            color: #555;
            cursor: pointer;
        }

        .sidebar .nav-link.active {
            background: #4c88e2;
            color: #fff;
        }

        .main {
            margin-left: 240px;
            padding: 25px;
            padding-bottom: 80px;
            transition: all 0.3s;
        }

        .main.expanded {
            margin-left: 70px;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, .08);
        }

        .hidden {
            display: none;
        }

        .admin-footer {
            position: fixed;
            bottom: 0;
            left: 240px;
            right: 0;
            background: #f8f9fa;
            border-top: 1px solid #ddd;
            padding: 10px 25px;
            z-index: 100;
            transition: all 0.3s;
        }

        .admin-footer.expanded {
            left: 70px;
        }

        .toggle-btn {
            position: fixed;
            top: 20px;
            left: 200px;
            z-index: 1000;
            background: #4c88e2;
            color: white;
            border: none;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .toggle-btn.collapsed {
            left: 30px;
        }
    </style>
</head>

<body>

    <!-- TOGGLE BUTTON -->
    <button class="toggle-btn" id="toggleBtn" onclick="toggleSidebar()">
        <i class="bi bi-list"></i>
    </button>
     <!-- HEADER -->
        <jsp:include page="admin_header.jsp" />

    <!-- SIDEBAR -->
    <jsp:include page="admin_sidebar.jsp" />
 
    <div class="main">

        <!-- BODY -->
        <jsp:include page="admin_body.jsp" />

    </div>

    <!-- FOOTER -->
    <jsp:include page="admin_footer.jsp" />
    
    <!-- FOOTER CONTENT -->
    <jsp:include page="admin_footer_content.jsp" />

</body>

</html>
