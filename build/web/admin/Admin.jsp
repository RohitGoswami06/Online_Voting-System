<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Admin Login </title>

        <%
            // Prevent caching
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);
        %>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">


        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
        <link rel="shortcut icon" href="assets/logo/favicon2.png">

        <!-- External CSS -->
        <link rel="stylesheet" href="assets/css/Admin_login.css">
    </head>

    <body>
        <a href="../index.jsp" class="home-logo"><b class="bi bi-house-door" > Home </b></a>

        <div class="container-box" id="container" >

            <!-- SIGN UP -->
            <!-- Sign up form removed - admin accounts managed directly -->

            <!-- ADMIN LOGIN -->
            <div class="form-container login-container d-flex align-items-center">

                <div class="me-4">
                    <img style="width: 200px;" src="assets/logo/Website1_logo.jpg"/>
                </div>
                
                <div class="w-100">

                    <div class="text-center mb-3">
                        <i class="bi bi-shield-lock-fill logo-icon"></i>
                    </div>

                    <form action="checkAdminLogin.jsp" method="POST">
                        <h3 class="mb-4 text-center">Admin Login</h3>

                        <%
                            String msg = request.getParameter("msg");
                            if (msg != null)
                                out.print("<div class='alert alert-danger'>" + msg + "</div>");
                        %>

                        <div class="input-box">
                            <div class="icon"><i class="bi bi-person-fill"></i></div>
                            <input type="email" name="email" placeholder="Email ID" required>
                        </div>

                        <div class="input-box">
                            <div class="icon"><i class="bi bi-lock-fill"></i></div>
                            <input type="password" name="password" placeholder="Password" required>
                        </div>

                        <div class="text-center mt-3">
                            <button type="submit" class="btn btn-primary">Login</button>
                        </div>
                    </form>

                </div>

            </div>


            <!-- OVERLAY -->
            <div class="overlay">
                <div>
                    <h2 class="bi bi-boxes"> Online Voting System</h2>
                    <p class="mt-3">Secure Admin Panel</p>
                </div>
            </div>

        </div>

        <!-- External JS -->
        <script src="assets/Js/Admin_login.js"></script>

    </body>

</html>