<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (session.getAttribute("userId") != null) {
        response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
        return;
    }

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CyberCrime System | Digital Evidence & Case Management</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>

        * {
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f4f7fb;
            color: #172554;
        }

        /* Navbar */

        .navbar {
            background: #111c35;
            padding: 16px 0;
        }

        .navbar-brand {
            color: white !important;
            font-size: 22px;
            font-weight: 700;
        }

        .navbar-brand i {
            color: #38bdf8;
        }

        .navbar .nav-link {
            color: #cbd5e1;
            margin-left: 15px;
            transition: 0.3s;
        }

        .navbar .nav-link:hover {
            color: white;
        }

        /* Hero Section */

        .hero {
            min-height: 650px;
            background: linear-gradient(120deg, #111c35, #1d4ed8);
            display: flex;
            align-items: center;
            padding: 70px 0;
            color: white;
        }

        .hero-title {
            font-size: 45px;
            font-weight: 750;
            line-height: 1.25;
        }

        .hero-description {
            color: #dbeafe;
            font-size: 17px;
            line-height: 1.8;
            margin-top: 20px;
        }

        .hero-icon {
            font-size: 65px;
            color: #38bdf8;
            margin-bottom: 20px;
        }

        /* Login Card */

        .login-card {
            background: white;
            color: #172554;
            padding: 35px;
            border-radius: 16px;
            box-shadow: 0 15px 45px rgba(0, 0, 0, 0.2);
        }

        .login-card h3 {
            font-weight: 750;
        }

        .login-card .form-control {
            padding: 12px;
            border-radius: 8px;
        }

        .login-card .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.2rem rgba(37, 99, 235, 0.15);
        }

        .login-btn {
            background: #1d4ed8;
            color: white;
            padding: 12px;
            border-radius: 8px;
            font-weight: 600;
            border: none;
        }

        .login-btn:hover {
            background: #1e40af;
            color: white;
        }

        .register-link {
            color: #2563eb;
            font-weight: 600;
            text-decoration: none;
        }

        .register-link:hover {
            text-decoration: underline;
        }

        /* Features Section */

        .features-section {
            padding: 85px 0;
        }

        .section-title {
            font-size: 32px;
            font-weight: 750;
            color: #172554;
        }

        .feature-card {
            background: white;
            padding: 30px 22px;
            border-radius: 14px;
            height: 100%;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.05);
            transition: 0.3s;
            border: 1px solid #edf0f5;
        }

        .feature-card:hover {
            transform: translateY(-7px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.09);
        }

        .feature-icon {
            font-size: 38px;
            color: #2563eb;
            margin-bottom: 18px;
        }

        .feature-card h5 {
            font-weight: 700;
            margin-bottom: 12px;
        }

        .feature-card p {
            color: #64748b;
            line-height: 1.7;
        }

        /* About Section */

        .about-section {
            background: white;
            padding: 80px 0;
        }

        .about-icon {
            font-size: 100px;
            color: #2563eb;
        }

        .about-text {
            color: #64748b;
            line-height: 1.9;
        }

        /* Footer */

        footer {
            background: #111c35;
            color: #cbd5e1;
            padding: 25px 0;
            text-align: center;
        }

        footer p {
            margin: 0;
            font-size: 14px;
        }

        /* Responsive Design */

        @media (max-width: 991px) {

            .hero-title {
                font-size: 36px;
            }

            .login-card {
                margin-top: 40px;
            }

        }

        @media (max-width: 576px) {

            .hero {
                padding: 55px 0;
            }

            .hero-title {
                font-size: 30px;
            }

            .section-title {
                font-size: 27px;
            }

            .login-card {
                padding: 25px;
            }

        }

    </style>

</head>

<body>

    <!-- Navbar -->

    <nav class="navbar navbar-expand-lg navbar-dark sticky-top">

        <div class="container">

            <a class="navbar-brand" href="<%= contextPath %>/">
                <i class="bi bi-shield-lock-fill me-2"></i>
                CyberCrime System
            </a>

            <button class="navbar-toggler"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#navbarMenu">

                <span class="navbar-toggler-icon"></span>

            </button>

            <div class="collapse navbar-collapse" id="navbarMenu">

                <ul class="navbar-nav ms-auto align-items-lg-center">

                    <li class="nav-item">
                        <a class="nav-link" href="#home">Home</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="#features">Features</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="#about">About</a>
                    </li>

                    <li class="nav-item">
                        <a class="btn btn-info text-dark fw-semibold ms-lg-3 mt-2 mt-lg-0"
                           href="#login">
                            Login
                        </a>
                    </li>

                </ul>

            </div>

        </div>

    </nav>


    <!-- Hero and Login Section -->

    <section class="hero" id="home">

        <div class="container">

            <div class="row align-items-center">

                <!-- Left Content -->

                <div class="col-lg-7">

                    <i class="bi bi-shield-check hero-icon"></i>

                    <h1 class="hero-title">
                        Digital Evidence & Cybercrime Case Management System
                    </h1>

                    <p class="hero-description">

                        A centralized platform for organizing cybercrime cases,
                        maintaining digital evidence records, and tracking
                        investigation progress.

                    </p>

                    <div class="mt-4">

                        <a href="#features"
                           class="btn btn-info text-dark fw-bold px-4 py-3">

                            Explore System
                            <i class="bi bi-arrow-right ms-2"></i>

                        </a>

                    </div>

                </div>


                <!-- Login Form -->

                <div class="col-lg-5" id="login">

                    <div class="login-card">

                        <div class="text-center mb-4">

                            <div class="feature-icon">
                                <i class="bi bi-person-circle"></i>
                            </div>

                            <h3>Welcome Back!</h3>

                            <p class="text-muted">
                                Login to access your account
                            </p>

                        </div>


                        <form action="<%= contextPath %>/login"
                              method="post"
                              id="loginForm">

                            <div class="mb-3">

                                <label class="form-label fw-semibold">
                                    Email Address
                                </label>

                                <div class="input-group">

                                    <span class="input-group-text bg-light">
                                        <i class="bi bi-envelope"></i>
                                    </span>

                                    <input type="email"
                                           class="form-control"
                                           name="email"
                                           placeholder="Enter your email"
                                           required>

                                </div>

                            </div>


                            <div class="mb-3">

                                <label class="form-label fw-semibold">
                                    Password
                                </label>

                                <div class="input-group">

                                    <span class="input-group-text bg-light">
                                        <i class="bi bi-lock"></i>
                                    </span>

                                    <input type="password"
                                           class="form-control"
                                           name="password"
                                           id="password"
                                           placeholder="Enter your password"
                                           required>

                                    <button class="btn btn-outline-secondary"
                                            type="button"
                                            id="togglePassword">

                                        <i class="bi bi-eye"></i>

                                    </button>

                                </div>

                            </div>


                            <div class="d-grid mt-4">

                                <button type="submit"
                                        class="btn login-btn">

                                    <i class="bi bi-box-arrow-in-right me-2"></i>
                                    Login to Dashboard

                                </button>

                            </div>

                        </form>


                        <div class="text-center mt-4">

                            <p class="text-muted mb-1">
                                Don't have an account?
                            </p>

                            <a href="<%= contextPath %>/register.jsp"
                               class="register-link">

                                Create New Account

                            </a>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- Features Section -->

    <section class="features-section" id="features">

        <div class="container">

            <div class="text-center mb-5">

                <h2 class="section-title">
                    System Features
                </h2>

                <p class="text-muted mt-2">
                    Powerful tools to organize and manage cybercrime investigations.
                </p>

            </div>


            <div class="row g-4">

                <div class="col-md-4">

                    <div class="feature-card text-center">

                        <div class="feature-icon">
                            <i class="bi bi-folder-fill"></i>
                        </div>

                        <h5>Case Management</h5>

                        <p>
                            Create, organize and track cybercrime case
                            records efficiently.
                        </p>

                    </div>

                </div>


                <div class="col-md-4">

                    <div class="feature-card text-center">

                        <div class="feature-icon">
                            <i class="bi bi-search"></i>
                        </div>

                        <h5>Digital Evidence</h5>

                        <p>
                            Maintain digital evidence descriptions,
                            reference details and records.
                        </p>

                    </div>

                </div>


                <div class="col-md-4">

                    <div class="feature-card text-center">

                        <div class="feature-icon">
                            <i class="bi bi-bar-chart-line-fill"></i>
                        </div>

                        <h5>Investigation Tracking</h5>

                        <p>
                            Record investigation progress,
                            case updates and status information.
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- About Section -->

    <section class="about-section" id="about">

        <div class="container">

            <div class="row align-items-center">

                <div class="col-md-4 text-center">

                    <i class="bi bi-shield-lock-fill about-icon"></i>

                </div>

                <div class="col-md-8">

                    <h2 class="section-title mb-3">
                        About Our System
                    </h2>

                    <p class="about-text">

                        The Digital Evidence & Cybercrime Case Management System
                        is designed to provide a centralized platform for
                        managing cybercrime case information.

                        It helps organize case records, maintain digital
                        evidence information and monitor investigation progress
                        through a structured web-based application.

                    </p>

                </div>

            </div>

        </div>

    </section>


    <!-- Footer -->

    <footer>

        <div class="container">

            <p>
                © 2026 Digital Evidence & Cybercrime Case Management System.
                All Rights Reserved.
            </p>

        </div>

    </footer>


    <!-- Bootstrap JavaScript -->

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


    <!-- Show / Hide Password -->

    <script>

        const passwordInput = document.getElementById("password");

        const togglePassword = document.getElementById("togglePassword");

        togglePassword.addEventListener("click", function () {

            const isPassword = passwordInput.type === "password";

            passwordInput.type = isPassword ? "text" : "password";

            this.innerHTML = isPassword
                ? '<i class="bi bi-eye-slash"></i>'
                : '<i class="bi bi-eye"></i>';

        });

    </script>

</body>

</html>