<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Voter Login</title>

        <!-- Bootstrap 5 -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

        <!-- Bootstrap Icons -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
        <link rel="shortcut icon" href="assets/favicon.png">

        <!-- External CSS -->
        <link rel="stylesheet" href="admin/assets/css/Voter_login.css">
    </head>

    <body>

        <a href="index.jsp" class="home-logo"><b class="bi bi-house-door"> <u>Home</u></b></a>

        <div class="container-box">

            <!-- LEFT OVERLAY -->
            <div class="overlay">
                <div>
                    <h2 class="bi bi-boxes"> Online Voting System</h2>
                    <p class="mt-3">Secure Voter Login</p>
                </div>
            </div>

            <!-- LOGIN FORM -->
            <div class="form-container">
                
                <div class="text-center mb-4">
                    <img style="width: 200px;" src="assets/Website1_logo.jpg"/>
                </div>

                <div class="text-center mb-3">
                    <i class="bi bi-shield-lock-fill logo-icon "></i>
                </div>

                <h3 class="mb-4 text-center">Voter Login</h3>

                <%
                    String msg = request.getParameter("msg");
                    if (msg != null)
                        out.print("<div class='alert alert-danger'>" + msg + "</div>");
                %>

                <form action="checkVoterLogin.jsp" method="POST">
                    <div class="input-box">
                        <div class="icon"><i class="bi bi-person-fill"></i></div>
                        <input type="text" name="voterId" placeholder="Voter ID" required>
                    </div>

                    <div class="input-box">
                        <div class="icon"><i class="bi bi-lock-fill"></i></div>
                        <input type="date" name="dob" placeholder="Date of Birth" required>
                    </div>

                    <div class="text-center mt-3">
                    <button type="submit" class="btn btn-primary mt-3">Login</button>
                    </div>
                </form>
            </div>

        </div>

    </body>
</html>
