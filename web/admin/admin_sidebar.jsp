<div class="sidebar p-3">

    <a class="nav-link active" onclick="showSection('dashboard', this)">
        <i class="bi bi-speedometer2 fs-5"></i>
        <span>Dashboard</span>
    </a>

    <a class="nav-link" onclick="showSection('candidates', this)">
        <i class="bi bi-people-fill fs-5 text-primary"></i>
        <span>Candidates</span>
    </a>

    <a class="nav-link" onclick="showSection('voters', this)">
        <i class="bi bi-person-check-fill fs-5 text-success"></i>
        <span>Voters</span>
    </a>

    <a class="nav-link" onclick="showSection('results', this)">
        <i class="bi bi-bar-chart-line-fill fs-5 text-warning"></i>
        <span>Results</span>
    </a>

    <a class="nav-link" onclick="showSection('history', this)">
        <i class="bi bi-clock-history fs-5 text-info"></i>
        <span>Vote History</span>
    </a>

    <hr>
    <a class="nav-link text-danger" onclick="logout()">
        <i class="bi bi-box-arrow-left fs-5"></i>
        <span>Logout</span>
    </a>
</div>
