<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Online Voting System</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
    <link rel="shortcut icon" href="assets/favicon.png">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
        }

        .hero {
            background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)),
                url('https://bootstrapmade.com/content/demo/Passion/assets/img/bg/bg-14.webp') center/cover;
            height: 100vh;
            color: white;
            display: flex;
            align-items: center;
            position: relative;
        }

        .navbar {
            background: transparent !important;
            backdrop-filter: none;
            transition: all 0.3s ease;
            position: absolute;
            top: 0;
            width: 100%;
            z-index: 1000;
        }

        .navbar.scrolled {
            background: rgba(0, 0, 0, 0.9) !important;
            backdrop-filter: blur(10px);
            position: fixed;
        }

        .card:hover {
            transform: scale(1.03);
            transition: 0.3s;
        }

        footer {
            background: #212529;
            color: white;
        }

        .social-icon {
            list-style: none;
            padding: 0;
            display: flex;
            gap: 15px;
        }

        .social-icon-item {
            display: inline-block;
        }

        .social-icon-link {
            color: white;
            text-decoration: none;
            padding: 15px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.1);
            display: inline-block;
            transition: all 0.3s;
            width: 60px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .social-icon-link:hover {
            background: #007bff;
            color: white;
            transform: scale(1.1);
        }

        .social-icon-link i {
            font-size: 2rem !important;
        }

        .site-footer-link {
            color: #ccc;
            text-decoration: none;
        }

        .site-footer-link:hover {
            color: white;
        }

        .Contact {
            background-color: grey;
        }

        .nav-link.active {
            color: #007bff !important;
            font-weight: bold;
            border-bottom: 2px solid #007bff;
        }

        .navbar {
            transition: all 0.3s ease;
        }

        .nav-link {
            color: rgba(255, 255, 255, 0.9) !important;
            font-weight: 500;
        }

        .nav-link:hover {
            color: white !important;
        }

        /* ===== Heading underline like "How We Work" ===== */
        .section-title h2 {
            position: relative;
            display: inline-block;
            padding-bottom: 12px;
        }

        .section-title h2::before {
            content: "";
            position: absolute;
            width: 120px;
            height: 2px;
            background: #ddd;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
        }

        .section-title h2::after {
            content: "";
            position: absolute;
            width: 40px;
            height: 4px;
            background: #198754;
            bottom: -1px;
            left: 50%;
            transform: translateX(-50%);
        }

        .my-icon {
            color: green;
            /* koi bhi color */
            font-size: 30px;
            /* size bhi yahin se */
        }
    </style>
</head>

<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <img src="assets/Website_logo.png" style="height:120px;">

            <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#navMenu">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navMenu">
                <ul class="navbar-nav ms-auto align-items-lg-center">
                    <li class="nav-item"><a class="nav-link" href="#" onclick="setActive(this)">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="#about" onclick="setActive(this)">About Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="#services" onclick="setActive(this)">Services</a>
                    </li>
                    <li class="nav-item"><a class="nav-link" href="#contact" onclick="setActive(this)">Contact Us</a>
                    </li>

                    <li class="nav-item ms-lg-3">
                        <a href="Voter_login.jsp"> <button class="btn btn-outline-light btn-lg btn-sm">
                                Voter Now
                            </button>
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- HERO -->
    <section class="hero">
        <div class="container text-center">
            <h1 class="display-4 fw-bold">Secure Online Voting System</h1>
            <p class="lead mt-4 fs-5">
                Fast, transparent and secure digital elections
            </p>
            <div class="mt-5">
                <a href="Voter_login.jsp" class="btn btn-outline-light btn-lg btn-lg me-3">Vote Now</a>

            </div>
        </div>
    </section>

    <!-- SLIDER -->
    <section class="py-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-8">
                    <div id="votingSlider" class="carousel slide" data-bs-ride="carousel" data-bs-interval="2000">
                        <div class="carousel-indicators">
                            <button type="button" data-bs-target="#votingSlider" data-bs-slide-to="0"
                                class="active"></button>
                            <button type="button" data-bs-target="#votingSlider" data-bs-slide-to="1"></button>
                            <button type="button" data-bs-target="#votingSlider" data-bs-slide-to="2"></button>
                        </div>
                        <div class="carousel-inner">
                            <div class="carousel-item active">
                                <img src="https://images.unsplash.com/photo-1586227740560-8cf2732c1531"
                                    class="d-block w-100" style="height: 350px; object-fit: cover;">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Secure Digital Voting</h5>
                                    <p>Advanced encryption ensures your vote remains private and secure.</p>
                                </div>
                            </div>
                            <div class="carousel-item">
                                <img src="https://images.unsplash.com/photo-1434030216411-0b793f4b4173"
                                    class="d-block w-100" style="height: 350px; object-fit: cover;">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Easy to Use</h5>
                                    <p>Simple interface makes voting accessible to everyone.</p>
                                </div>
                            </div>
                            <div class="carousel-item">
                                <img src="https://bootstrapmade.com/content/demo/Strive/assets/img/slider/slider-14.webp"
                                    class="d-block w-100" style="height: 350px; object-fit: cover;">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Real-time Results</h5>
                                    <p>Get instant updates and transparent election results.</p>
                                </div>
                            </div>
                        </div>
                        <button class="carousel-control-prev" type="button" data-bs-target="#votingSlider"
                            data-bs-slide="prev">
                            <span class="carousel-control-prev-icon"></span>
                        </button>
                        <button class="carousel-control-next" type="button" data-bs-target="#votingSlider"
                            data-bs-slide="next">
                            <span class="carousel-control-next-icon"></span>
                        </button>
                    </div>
                </div>
                <div class="col-lg-4 ps-3">
                    <div style="background: white; padding: 30px; border: none;">
                        <h4 class="text-primary mb-4"><i class="bi bi-clipboard-data-fill"></i> Why Choose Us?</h4>
                        <ul class="list-unstyled">
                            <li class="mb-3 margin-left-2">
                                <strong> <i class="bi bi-check-all my-icon"></i>
                                    100% Secure</strong><br>
                                <small class="text-muted">End-to-end encryption protects your vote</small>
                            </li>
                            <li class="mb-3">
                                <strong><i class="bi bi-check-all my-icon"></i> Easy Access</strong><br>
                                <small class="text-muted">Vote from anywhere, anytime</small>
                            </li>
                            <li class="mb-3">
                                <strong><i class="bi bi-check-all my-icon"></i> Transparent</strong><br>
                                <small class="text-muted">Real-time results and audit trails</small>
                            </li>
                            <li class="mb-3">
                                <strong><i class="bi bi-check-all my-icon"></i> Verified</strong><br>
                                <small class="text-muted">Secure authentication system</small>
                            </li>
                        </ul>
                        <a href="#about" class="btn btn-primary mt-3">Learn More</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ABOUT -->
    <section id="about" class="py-5">
        <div class="container">
            <div class="section-title text-center">
                <h2>About Us</h2>
            </div>

            <div class="row align-items-center mt-4">
                <!-- Left Side - Description -->
                <div class="col-lg-6">
                    <h3 class="mb-4">Empowering Democracy Through Digital Innovation</h3>
                    <p class="text-muted">
                        Our Online Voting System is designed to provide a secure, reliable, and easy-to-use platform for
                        digital
                        elections. It allows voters to cast their votes conveniently while ensuring complete privacy and
                        accuracy. The system uses secure authentication to prevent unauthorized access and protect voter
                        data.
                        With a simple interface for voters and efficient tools for administrators, the platform ensures
                        transparent and trustworthy election management.
                    </p>
                </div>

                <!-- Right Side - Overlapping Images -->
                <div class="col-lg-6">
                    <div style="position: relative; height: 400px;">
                        <!-- Larger Image (Back) -->
                        <img src="assets/photo2.webp" alt="Democracy"
                            style="position: absolute; right: 0; top: 0; width: 80%; height: 90%; object-fit: cover; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.2);">

                        <!-- Smaller Image (Front - Left Bottom) -->
                        <img src="assets/photo.webp" alt="Voting"
                            style="position: absolute; left: 0; bottom: 0; width: 50%; height: 60%; object-fit: cover; border-radius: 10px; box-shadow: 0 6px 20px rgba(0,0,0,0.3); border: 5px solid white;">
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- SERVICES -->
    <section id="services" class="py-5 bg-light">
        <div class="container text-center">
            <div class="section-title">
                <h2>Our Services</h2>
            </div>
            <div class="row g-4 mt-3">

                <div class="col-md-4">
                    <div class="card shadow text-center p-3">
                        <img src="https://images.unsplash.com/photo-1551836022-d5d88e9218df" class="img-fluid mb-3">
                        <h5>Secure Voting</h5>
                        <p>Encrypted votes and authenticated voters.</p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card shadow text-center p-3">
                        <img src="https://th.bing.com/th/id/OIP.xQ2bAi0taOGt4sWmKq1nTAHaEl?w=161&h=108&c=7&qlt=90&bgcl=10c84b&r=0&o=6&dpr=1.1&pid=13.1"
                            class="img-fluid mb-3">
                        <h5>Admin Management</h5>
                        <p>Admins control elections, candidates, and voters.</p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card shadow text-center p-3">
                        <img src="https://images.unsplash.com/photo-1600195077077-7c815f540a3d" class="img-fluid mb-3">
                        <h5>Live Results</h5>
                        <p>Real-time vote counting and result display.</p>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- VOTER LOGIN -->
    <div class="modal fade" id="voterLogin">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5>Voter Login</h5>
                    <button class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input class="form-control mb-3" placeholder="Voter ID">
                    <input type="password" class="form-control mb-3" placeholder="Password">
                    <button class="btn btn-success w-100">Login</button>
                </div>
            </div>
        </div>
    </div>

    <!-- ADMIN LOGIN -->
    <div class="modal fade" id="adminLogin">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5>Admin Login</h5>
                    <button class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input class="form-control mb-3" placeholder="Admin Email">
                    <input type="password" class="form-control mb-3" placeholder="Password">
                    <button class="btn btn-primary w-100 mb-2">Login</button>
                    <a href="#" data-bs-toggle="modal" data-bs-target="#adminSignup">
                        New Admin? Sign Up
                    </a>
                </div>
            </div>
        </div>
    </div>

   

    <!-- FOOTER -->
    <footer class="site-footer" id="contact">
        <div class="container">
            <div class="row">
                <!-- LEFT SIDE - Contact Details -->
                <div class="col-lg-4 col-10">d
                    <br>
                    <br><br><br><br>
                    <em class="text-white d-block mb-4"><u>Contact</u></em>
                    <p class="d-flex mb-1">
                        <strong class="me-2"><i class="bi bi-telephone"></i> Phone:</strong>
                        <a href="tel: 305-240-9671" class="site-footer-link">
                            9302073627
                        </a>
                    </p>
                    <p class="d-flex mb-4">
                        <strong class="me-2"><i class="bi bi-envelope"></i><span> Email:</span></strong>
                        <a href="mailto:info@yourgmail.com" class="site-footer-link">
                            rg674921@gmail.com
                        </a>
                    </p>

                    <!-- Follow Us -->
                    <em class="text-white d-block mb-3"> <u>Follow Us</u> </em>
                    <ul class="social-icon">
                        <li class="social-icon-item">
                            <a href="#" class="social-icon-link">
                                <i class="bi bi-linkedin"></i>
                            </a>
                        </li>
                        <li class="social-icon-item">
                            <a href="#" class="social-icon-link">
                                <i class="bi bi-instagram"></i>
                            </a>
                        </li>
                        <li class="social-icon-item">
                            <a href="#" class="social-icon-link">
                                <i class="bi bi-twitter"></i>
                            </a>
                        </li>
                    </ul>
                </div>

                <!-- RIGHT SIDE - Contact Form -->
                <div class="col-lg-5 col-12 offset-lg-3">
                    <form class="p-3 rounded mt-5"
                        style="background: rgba(255,255,255,0.1); border-radius: 8px !important; max-width: 350px; margin-left: auto;">
                        <h6 class="text-white mb-3 text-center">
                            <u>Contact & Feedback</u>
                        </h6>

                        <div class="mb-2">
                            <label class="text-white small">Name</label>
                            <input type="text" class="form-control form-control-sm" required>
                        </div>
                        <div class="mb-2">
                            <label class="text-white small">Email</label>
                            <input type="email" class="form-control form-control-sm" required>
                        </div>
                        <div class="mb-2">
                            <label class="text-white small">Mobile</label>
                            <input type="tel" class="form-control form-control-sm" required>
                        </div>
                        <div class="mb-2">
                            <label class="text-white small">Message</label>
                            <textarea class="form-control form-control-sm" rows="2" required></textarea>
                        </div>
                        <button class="btn btn-primary btn-sm w-100">Submit</button>
                    </form>
                </div>
            </div>
        </div>
        <p class="text text-center mt-4">� 2026 Online Voting System | All Rights Reserved</p>
    </footer>

    <!-- Bootstrap 5 JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        // Set active navigation link
        function setActive(element) {
            // Remove active class from all nav links
            document.querySelectorAll('.nav-link').forEach(link => {
                link.classList.remove('active');
            });
            // Add active class to clicked link
            element.classList.add('active');
        }

        // Navbar scroll effect
        window.addEventListener('scroll', function () {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }

            // Auto-highlight nav links based on scroll position
            const sections = ['about', 'services', 'contact'];
            const navLinks = document.querySelectorAll('.nav-link');

            let current = 'home';

            sections.forEach(section => {
                const element = document.getElementById(section);
                if (element) {
                    const rect = element.getBoundingClientRect();
                    if (rect.top <= 100 && rect.bottom >= 100) {
                        current = section;
                    }
                }
            });

            // Remove active from all
            navLinks.forEach(link => link.classList.remove('active'));

            // Add active to current section
            if (current === 'home') {
                navLinks[0].classList.add('active');
            } else {
                const activeLink = document.querySelector(`a[href="#${current}"]`);
                if (activeLink)
                    activeLink.classList.add('active');
            }
        });

        // Set home as active on page load
        document.addEventListener('DOMContentLoaded', function () {
            document.querySelector('.nav-link[href="#"]').classList.add('active');
        });
    </script>

</body>




<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>