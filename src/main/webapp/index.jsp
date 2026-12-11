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

    <title>CyberCrime System | Digital Evidence Management</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f5f7fc;
            color: #172554;
        }

        /* NAVBAR */

        .navbar {
            background: #101b35;
            padding: 17px 0;
        }

        .navbar-brand {
            font-size: 23px;
            font-weight: 750;
            color: white !important;
        }

        .navbar-brand i {
            color: #38bdf8;
        }

        .navbar-nav .nav-link {
            color: #cbd5e1;
            margin: 0 10px;
            font-weight: 500;
            transition: 0.3s;
        }

        .navbar-nav .nav-link:hover {
            color: #38bdf8;
        }

        .btn-login {
            background: transparent;
            color: white;
            border: 1px solid #38bdf8;
            padding: 9px 24px;
            border-radius: 7px;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
        }

        .btn-login:hover {
            background: #38bdf8;
            color: #101b35;
        }

        .btn-register {
            background: #0ea5e9;
            color: white;
            padding: 10px 22px;
            border-radius: 7px;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
        }

        .btn-register:hover {
            background: #0284c7;
            color: white;
        }

        /* HERO SECTION */

        .hero {
            background: linear-gradient(125deg, #101b35, #173b83, #1d4ed8);
            color: white;
            min-height: 610px;
            display: flex;
            align-items: center;
            padding: 80px 0;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: "";
            position: absolute;
            width: 450px;
            height: 450px;
            border-radius: 50%;
            background: rgba(56, 189, 248, 0.10);
            top: -180px;
            right: -100px;
        }

        .hero-content {
            position: relative;
            z-index: 2;
        }

        .hero-badge {
            display: inline-block;
            background: rgba(56, 189, 248, 0.15);
            color: #7dd3fc;
            border: 1px solid rgba(125, 211, 252, 0.3);
            padding: 9px 17px;
            border-radius: 30px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 25px;
        }

        .hero-title {
            font-size: 49px;
            line-height: 1.2;
            font-weight: 800;
            margin-bottom: 25px;
        }

        .hero-title span {
            color: #38bdf8;
        }

        .hero-description {
            color: #dbeafe;
            font-size: 17px;
            line-height: 1.9;
            max-width: 650px;
        }

        .hero-buttons {
            margin-top: 32px;
        }

        .btn-primary-custom {
            background: #06b6d4;
            color: #082f49;
            padding: 14px 25px;
            border-radius: 8px;
            font-weight: 700;
            text-decoration: none;
            display: inline-block;
            transition: 0.3s;
        }

        .btn-primary-custom:hover {
            background: #38bdf8;
            color: #082f49;
            transform: translateY(-3px);
        }

        .btn-outline-custom {
            color: white;
            border: 1px solid #94a3b8;
            padding: 13px 25px;
            border-radius: 8px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            margin-left: 10px;
            transition: 0.3s;
        }

        .btn-outline-custom:hover {
            background: white;
            color: #172554;
        }

        /* HERO VISUAL */

        .hero-visual {
            position: relative;
            text-align: center;
            padding: 35px;
        }

        .security-box {
            background: rgba(255, 255, 255, 0.09);
            border: 1px solid rgba(255, 255, 255, 0.18);
            border-radius: 25px;
            padding: 55px 25px;
            backdrop-filter: blur(12px);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.2);
        }

        .security-box i {
            font-size: 130px;
            color: #7dd3fc;
        }

        .security-box h4 {
            margin-top: 25px;
            font-weight: 700;
        }

        .security-box p {
            color: #cbd5e1;
            margin-top: 10px;
        }

        /* COMMON SECTION */

        .section-padding {
            padding: 85px 0;
        }

        .section-heading {
            text-align: center;
            margin-bottom: 55px;
        }

        .section-heading h2 {
            font-size: 34px;
            font-weight: 800;
            color: #172554;
        }

        .section-heading p {
            color: #64748b;
            margin-top: 12px;
        }

        .heading-line {
            width: 65px;
            height: 4px;
            background: #0ea5e9;
            border-radius: 5px;
            margin: 17px auto;
        }

        /* FEATURES */

        .feature-card {
            background: white;
            padding: 32px 25px;
            border-radius: 15px;
            height: 100%;
            border: 1px solid #e8edf5;
            box-shadow: 0 5px 20px rgba(15, 23, 42, 0.04);
            transition: 0.3s;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(15, 23, 42, 0.10);
            border-color: #bae6fd;
        }

        .feature-icon {
            width: 65px;
            height: 65px;
            border-radius: 14px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 29px;
            margin-bottom: 23px;
        }

        .icon-blue {
            background: #dbeafe;
            color: #2563eb;
        }

        .icon-green {
            background: #dcfce7;
            color: #16a34a;
        }

        .icon-purple {
            background: #f3e8ff;
            color: #9333ea;
        }

        .icon-orange {
            background: #ffedd5;
            color: #ea580c;
        }

        .feature-card h5 {
            font-weight: 750;
            margin-bottom: 13px;
        }

        .feature-card p {
            color: #64748b;
            line-height: 1.8;
            margin-bottom: 0;
        }

        /* HOW IT WORKS */

        .workflow-section {
            background: #eaf1fb;
        }

        .workflow-card {
            background: white;
            padding: 28px 20px;
            text-align: center;
            border-radius: 13px;
            height: 100%;
            box-shadow: 0 5px 18px rgba(0, 0, 0, 0.04);
        }

        .workflow-number {
            width: 48px;
            height: 48px;
            background: #1d4ed8;
            color: white;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 20px;
            font-weight: 700;
            margin: 0 auto 18px;
        }

        .workflow-card h5 {
            font-weight: 700;
        }

        .workflow-card p {
            color: #64748b;
            font-size: 14px;
            line-height: 1.7;
            margin-bottom: 0;
        }

        /* ABOUT */

        .about-section {
            background: white;
        }

        .about-icon {
            font-size: 150px;
            color: #2563eb;
        }

        .about-content h2 {
            font-size: 34px;
            font-weight: 800;
            margin-bottom: 22px;
        }

        .about-content p {
            color: #64748b;
            line-height: 1.9;
            font-size: 16px;
        }

        .about-point {
            margin-top: 17px;
            color: #334155;
            font-weight: 600;
        }

        .about-point i {
            color: #16a34a;
            margin-right: 10px;
        }

        /* CTA */

        .cta-section {
            background: linear-gradient(120deg, #172554, #1d4ed8);
            padding: 65px 20px;
            text-align: center;
            color: white;
        }

        .cta-section h2 {
            font-size: 33px;
            font-weight: 800;
            margin-bottom: 15px;
        }

        .cta-section p {
            color: #dbeafe;
            margin-bottom: 28px;
        }

        /* FOOTER */

        footer {
            background: #101b35;
            color: #cbd5e1;
            padding: 45px 0 20px;
        }

        .footer-brand {
            font-size: 22px;
            color: white;
            font-weight: 750;
            margin-bottom: 15px;
        }

        .footer-brand i {
            color: #38bdf8;
        }

        .footer-text {
            color: #94a3b8;
            line-height: 1.8;
            font-size: 14px;
        }

        .footer-link {
            display: block;
            color: #cbd5e1;
            text-decoration: none;
            margin-bottom: 12px;
            font-size: 14px;
        }

        .footer-link:hover {
            color: #38bdf8;
        }

        .footer-bottom {
            border-top: 1px solid #334155;
            margin-top: 30px;
            padding-top: 20px;
            text-align: center;
            color: #94a3b8;
            font-size: 13px;
        }

        /* RESPONSIVE */

        @media (max-width: 991px) {

            .hero-title {
                font-size: 40px;
            }

            .hero-visual {
                margin-top: 45px;
            }

        }

        @media (max-width: 576px) {

            .hero {
                padding: 65px 0;
            }

            .hero-title {
                font-size: 33px;
            }

            .hero-description {
                font-size: 15px;
            }

            .section-padding {
                padding: 60px 0;
            }

            .section-heading h2,
            .about-content h2 {
                font-size: 28px;
            }

            .btn-outline-custom {
                margin-left: 0;
                margin-top: 12px;
            }

            .security-box i {
                font-size: 90px;
            }

        }

    </style>

</head>

<body>

    <!-- NAVBAR -->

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
                        <a class="nav-link" href="#workflow">How It Works</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="#about">About</a>
                    </li>

                    <li class="nav-item ms-lg-2 mt-3 mt-lg-0">
                        <a class="btn-login"
                           href="<%= contextPath %>/login.jsp">
                            <i class="bi bi-box-arrow-in-right me-1"></i>
                            Login
                        </a>
                    </li>

                    <li class="nav-item ms-lg-3 mt-3 mt-lg-0">
                        <a class="btn-register"
                           href="<%= contextPath %>/register.jsp">
                            Get Started
                        </a>
                    </li>

                </ul>

            </div>

        </div>

    </nav>


    <!-- HERO SECTION -->

    <section class="hero" id="home">

        <div class="container">

            <div class="row align-items-center">

                <div class="col-lg-7 hero-content">

                    <div class="hero-badge">
                        <i class="bi bi-shield-check me-2"></i>
                        DIGITAL SECURITY & CASE MANAGEMENT
                    </div>

                    <h1 class="hero-title">

                        Digital Evidence &

                        <span>Cybercrime</span>

                        Case Management System

                    </h1>

                    <p class="hero-description">

                        A centralized platform for organizing cybercrime cases,
                        maintaining digital evidence records, and tracking
                        investigation progress through a secure web-based system.

                    </p>

                    <div class="hero-buttons">

                        <a href="<%= contextPath %>/login.jsp"
                           class="btn-primary-custom">

                            Access System
                            <i class="bi bi-arrow-right ms-2"></i>

                        </a>

                        <a href="#features"
                           class="btn-outline-custom">

                            Explore Features

                        </a>

                    </div>

                </div>


                <div class="col-lg-5">

                    <div class="hero-visual">

                        <div class="security-box">

                            <i class="bi bi-shield-lock-fill"></i>

                            <h4>Digital Security</h4>

                            <p>
                                Organize. Manage. Monitor.
                            </p>

                            <div class="d-flex justify-content-center gap-4 mt-4">

                                <div>
                                    <i class="bi bi-folder2-open fs-3"></i>
                                    <div class="small mt-2">Cases</div>
                                </div>

                                <div>
                                    <i class="bi bi-file-earmark-lock fs-3"></i>
                                    <div class="small mt-2">Evidence</div>
                                </div>

                                <div>
                                    <i class="bi bi-graph-up-arrow fs-3"></i>
                                    <div class="small mt-2">Tracking</div>
                                </div>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- FEATURES SECTION -->

    <section class="section-padding" id="features">

        <div class="container">

            <div class="section-heading">

                <h2>System Features</h2>

                <div class="heading-line"></div>

                <p>
                    Everything you need to organize and manage cybercrime investigations.
                </p>

            </div>


            <div class="row g-4">

                <div class="col-md-6 col-lg-3">

                    <div class="feature-card">

                        <div class="feature-icon icon-blue">
                            <i class="bi bi-folder-fill"></i>
                        </div>

                        <h5>Case Management</h5>

                        <p>
                            Create, organize and track cybercrime case records
                            through a centralized platform.
                        </p>

                    </div>

                </div>


                <div class="col-md-6 col-lg-3">

                    <div class="feature-card">

                        <div class="feature-icon icon-green">
                            <i class="bi bi-file-earmark-lock-fill"></i>
                        </div>

                        <h5>Digital Evidence</h5>

                        <p>
                            Maintain digital evidence descriptions,
                            reference details and associated records.
                        </p>

                    </div>

                </div>


                <div class="col-md-6 col-lg-3">

                    <div class="feature-card">

                        <div class="feature-icon icon-purple">
                            <i class="bi bi-search"></i>
                        </div>

                        <h5>Investigation Tracking</h5>

                        <p>
                            Monitor investigation progress, case updates
                            and status information.
                        </p>

                    </div>

                </div>


                <div class="col-md-6 col-lg-3">

                    <div class="feature-card">

                        <div class="feature-icon icon-orange">
                            <i class="bi bi-people-fill"></i>
                        </div>

                        <h5>User Management</h5>

                        <p>
                            Organize user accounts and provide
                            role-based access to the system.
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- HOW IT WORKS -->

    <section class="section-padding workflow-section" id="workflow">

        <div class="container">

            <div class="section-heading">

                <h2>How It Works</h2>

                <div class="heading-line"></div>

                <p>
                    A simple workflow for managing cybercrime case information.
                </p>

            </div>


            <div class="row g-4">

                <div class="col-md-4">

                    <div class="workflow-card">

                        <div class="workflow-number">01</div>

                        <h5>Create Account</h5>

                        <p>
                            Register an account to access the
                            cybercrime management platform.
                        </p>

                    </div>

                </div>


                <div class="col-md-4">

                    <div class="workflow-card">

                        <div class="workflow-number">02</div>

                        <h5>Report a Case</h5>

                        <p>
                            Submit cybercrime incident information
                            through the case reporting module.
                        </p>

                    </div>

                </div>


                <div class="col-md-4">

                    <div class="workflow-card">

                        <div class="workflow-number">03</div>

                        <h5>Track Progress</h5>

                        <p>
                            View case records and monitor
                            investigation status.
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- ABOUT SECTION -->

    <section class="section-padding about-section" id="about">

        <div class="container">

            <div class="row align-items-center">

                <div class="col-md-5 text-center mb-4 mb-md-0">

                    <i class="bi bi-shield-lock-fill about-icon"></i>

                </div>


                <div class="col-md-7 about-content">

                    <h2>About Our System</h2>

                    <div class="heading-line ms-0"></div>

                    <p>

                        The Digital Evidence & Cybercrime Case Management
                        System is designed to provide a centralized platform
                        for managing cybercrime case information.

                    </p>

                    <p>

                        The system helps organize case records, maintain
                        digital evidence information and monitor
                        investigation progress through a structured
                        web-based application.

                    </p>

                    <div class="about-point">
                        <i class="bi bi-check-circle-fill"></i>
                        Centralized Case Management
                    </div>

                    <div class="about-point">
                        <i class="bi bi-check-circle-fill"></i>
                        Secure User Authentication
                    </div>

                    <div class="about-point">
                        <i class="bi bi-check-circle-fill"></i>
                        Organized Digital Records
                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- CALL TO ACTION -->

    <section class="cta-section">

        <div class="container">

            <h2>Ready to Access the System?</h2>

            <p>
                Login to manage your cybercrime case records.
            </p>

            <a href="<%= contextPath %>/login.jsp"
               class="btn btn-info text-dark fw-bold px-4 py-3">

                Login to System
                <i class="bi bi-arrow-right ms-2"></i>

            </a>

        </div>

    </section>


    <!-- FOOTER -->

    <footer>

        <div class="container">

            <div class="row g-4">

                <div class="col-md-6">

                    <div class="footer-brand">
                        <i class="bi bi-shield-lock-fill me-2"></i>
                        CyberCrime System
                    </div>

                    <p class="footer-text">

                        Digital Evidence & Cybercrime Case Management System.
                        A centralized platform for organizing cybercrime
                        case information and investigation records.

                    </p>

                </div>


                <div class="col-md-3">

                    <h6 class="text-white fw-bold mb-3">
                        Quick Links
                    </h6>

                    <a href="#home" class="footer-link">Home</a>

                    <a href="#features" class="footer-link">Features</a>

                    <a href="#about" class="footer-link">About</a>

                </div>


                <div class="col-md-3">

                    <h6 class="text-white fw-bold mb-3">
                        Account
                    </h6>

                    <a href="<%= contextPath %>/login.jsp"
                       class="footer-link">
                        Login
                    </a>

                    <a href="<%= contextPath %>/register.jsp"
                       class="footer-link">
                        Register
                    </a>

                </div>

            </div>


            <div class="footer-bottom">

                © 2026 Digital Evidence & Cybercrime Case Management System.
                All Rights Reserved.

            </div>

        </div>

    </footer>


    <!-- Bootstrap JavaScript -->

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>