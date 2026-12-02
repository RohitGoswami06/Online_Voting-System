<script>

    // Toggle Sidebar Function
    function toggleSidebar() {
        const sidebar = document.querySelector('.sidebar');
        const main = document.querySelector('.main');
        const footer = document.querySelector('.admin-footer');
        const toggleBtn = document.getElementById('toggleBtn');
        
        sidebar.classList.toggle('collapsed');
        main.classList.toggle('expanded');
        footer.classList.toggle('expanded');
        toggleBtn.classList.toggle('collapsed');
    }

    // Auto-hide success message after 3 seconds
    window.addEventListener('DOMContentLoaded', function() {
        const alert = document.querySelector('.alert-success');
        if(alert) {
            setTimeout(function() {
                alert.classList.remove('show');
                setTimeout(function() {
                    alert.remove();
                }, 150);
            }, 3000);
        }
    });

    // Check URL parameter and show correct section on page load
    window.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const section = urlParams.get('section');
        
        if(section === 'candidates') {
            document.getElementById('dashboard').classList.add('hidden');
            document.getElementById('candidates').classList.remove('hidden');
            document.querySelectorAll('.nav-link')[1].classList.add('active');
            document.querySelectorAll('.nav-link')[0].classList.remove('active');
        } else if(section === 'voters') {
            document.getElementById('dashboard').classList.add('hidden');
            document.getElementById('voters').classList.remove('hidden');
            document.querySelectorAll('.nav-link')[2].classList.add('active');
            document.querySelectorAll('.nav-link')[0].classList.remove('active');
        } else if(section === 'results') {
            document.getElementById('dashboard').classList.add('hidden');
            document.getElementById('results').classList.remove('hidden');
            document.querySelectorAll('.nav-link')[3].classList.add('active');
            document.querySelectorAll('.nav-link')[0].classList.remove('active');
        }
    });

    function confirmStartVoting() {
        return confirm('Starting a new voting session will clear all previous votes and results. Continue?');
    }

    function showSection(id, el) {
        document.querySelectorAll('#dashboard,#candidates,#voters,#results,#history')
            .forEach(s => s.classList.add('hidden'));
        document.getElementById(id).classList.remove('hidden');

        document.querySelectorAll('.nav-link').forEach(l => l.classList.remove('active'));
        el.classList.add('active');
    }

    // Candidate Form Functions
    function showCandidateForm() {
        document.getElementById('candidateListCard').style.display = 'none';
        document.getElementById('candidateFormCard').style.display = 'block';
        document.getElementById('candidateFormTitle').textContent = 'Add Candidate';
        document.getElementById('candidateFormId').value = '';
        document.getElementById('candidateFormName').value = '';
        document.getElementById('candidateFormParty').value = '';
        document.getElementById('candidateFormDob').value = '';
        document.getElementById('candidateAddBtn').style.display = 'inline-block';
        document.getElementById('candidateUpdateBtn').style.display = 'none';
    }

    function hideCandidateForm() {
        document.getElementById('candidateFormCard').style.display = 'none';
        document.getElementById('candidateListCard').style.display = 'block';
    }

    function editCandidateForm(id, name, party, dob) {
        document.getElementById('candidateListCard').style.display = 'none';
        document.getElementById('candidateFormCard').style.display = 'block';
        document.getElementById('candidateFormTitle').textContent = 'Edit Candidate';
        document.getElementById('candidateFormId').value = id;
        document.getElementById('candidateFormName').value = name;
        document.getElementById('candidateFormParty').value = party;
        document.getElementById('candidateFormDob').value = dob;
        document.getElementById('candidateAddBtn').style.display = 'none';
        document.getElementById('candidateUpdateBtn').style.display = 'inline-block';
    }

    // Voter Form Functions
    function showVoterForm() {
        document.getElementById('voterListCard').style.display = 'none';
        document.getElementById('voterFormCard').style.display = 'block';
        document.getElementById('voterFormTitle').textContent = 'Add Voter';
        document.getElementById('voterFormId').value = '';
        document.getElementById('voterFormName').value = '';
        document.getElementById('voterFormDob').value = '';
        document.getElementById('voterFormVoterId').value = '';
        document.getElementById('voterFormMain').action = 'addVoter.jsp';
        document.getElementById('voterAddBtn').style.display = 'inline-block';
        document.getElementById('voterUpdateBtn').style.display = 'none';
    }

    function hideVoterForm() {
        document.getElementById('voterFormCard').style.display = 'none';
        document.getElementById('voterListCard').style.display = 'block';
    }

    function editVoterForm(id, name, dob, voterId) {
        document.getElementById('voterListCard').style.display = 'none';
        document.getElementById('voterFormCard').style.display = 'block';
        document.getElementById('voterFormTitle').textContent = 'Edit Voter';
        document.getElementById('voterFormId').value = id;
        document.getElementById('voterFormName').value = name;
        document.getElementById('voterFormDob').value = dob;
        document.getElementById('voterFormVoterId').value = voterId;
        document.getElementById('voterFormMain').action = 'updateVoter.jsp';
        document.getElementById('voterAddBtn').style.display = 'none';
        document.getElementById('voterUpdateBtn').style.display = 'inline-block';
    }


    function logout() {
        if (confirm('Are you sure you want to logout?')) {
            window.location.href = 'logout.jsp';
        }
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
