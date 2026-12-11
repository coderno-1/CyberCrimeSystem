<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String fullName = (String) session.getAttribute("fullName");
    String email = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");

    String firstName = fullName != null && !fullName.isEmpty()
            ? fullName.split(" ")[0] : "User";

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Dashboard | CyberCrime System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>

        body {
            background: #f4f7fb;
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
        }

        /* Sidebar */

        .sidebar {
            width: 260px;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            background: #111c35;
            color: white;
            padding: 25px 18px;
            z-index: 1000;
        }

        .brand {
            font-size: 21px;
            font-weight: 700;
            margin-bottom: 40px;
        }

        .brand i {
            color: #38bdf8;
            margin-right: 10px;
        }

        .sidebar .nav-link {
            color: #b8c4d9;
            padding: 13px 15px;
            border-radius: 8px;
            margin-bottom: 8px;
            transition: 0.3s;
        }

        .sidebar .nav-link:hover,
        .sidebar .nav-link.active {
            background: #243653;
            color: white;
        }

        .sidebar .nav-link i {
            margin-right: 12px;
            font-size: 18px;
        }

        .sidebar-bottom {
            position: absolute;
            bottom: 25px;
            left: 18px;
            right: 18px;
        }

        /* Main Content */

        .main-content {
            margin-left: 260px;
            padding: 30px;
        }

        .topbar {
            background: white;
            padding: 16px 22px;
            border-radius: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 12px rgba(0,0,0,0.04);
            margin-bottom: 30px;
        }

        .profile-icon {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            background: #dbeafe;
            color: #1d4ed8;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        /* Welcome Section */

        .welcome-card {
            background: linear-gradient(120deg, #172554, #1d4ed8);
            color: white;
            padding: 32px;
            border-radius: 15px;
            margin-bottom: 30px;
        }

        .welcome-card h2 {
            font-weight: 700;
        }

        .welcome-card p {
            color: #dbeafe;
        }

        .welcome-icon {
            font-size: 75px;
            opacity: 0.8;
        }

        /* Dashboard Cards */

        .dashboard-card {
            background: white;
            border-radius: 13px;
            padding: 23px;
            height: 100%;
            box-shadow: 0 3px 15px rgba(0,0,0,0.04);
            transition: 0.3s;
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }

        .card-icon {
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            font-size: 23px;
            margin-bottom: 18px;
        }

        .blue {
            background: #dbeafe;
            color: #2563eb;
        }

        .green {
            background: #dcfce7;
            color: #16a34a;
        }

        .purple {
            background: #f3e8ff;
            color: #9333ea;
        }

        .orange {
            background: #ffedd5;
            color: #ea580c;
        }

        .dashboard-card h5 {
            font-weight: 650;
        }

        .dashboard-card p {
            color: #718096;
            font-size: 14px;
        }

        .section-title {
            font-weight: 700;
            margin-bottom: 20px;
            color: #172554;
        }

        .action-card {
            background: white;
            border-radius: 12px;
            padding: 22px;
            height: 100%;
            border: 1px solid #e8edf5;
        }

        .action-card a {
            text-decoration: none;
            font-weight: 600;
        }

        .user-info {
            background: white;
            border-radius: 13px;
            padding: 24px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.04);
        }

        .info-row {
            padding: 13px 0;
            border-bottom: 1px solid #edf0f5;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        .footer {
            color: #8a94a6;
            text-align: center;
            margin-top: 35px;
            font-size: 13px;
        }

        /* Mobile Responsive */

        @media (max-width: 768px) {

            .sidebar {
                width: 70px;
                padding: 20px 10px;
            }

            .brand {
                font-size: 0;
                text-align: center;
            }

            .brand i {
                font-size: 24px;
                margin: 0;
            }

            .sidebar .nav-link {
                text-align: center;
                padding: 13px 5px;
                font-size: 0;
            }

            .sidebar .nav-link i {
                font-size: 20px;
                margin: 0;
            }

            .sidebar-bottom {
                left: 10px;
                right: 10px;
            }

            .main-content {
                margin-left: 70px;
                padding: 15px;
            }

            .welcome-icon {
                display: none;
            }

            .topbar {
                padding: 13px;
            }
        }

    </style>

</head>

<body>

<!-- Sidebar -->

<div class="sidebar">

    <div class="brand">
        <i class="bi bi-shield-lock-fill"></i>
        CyberCrime
    </div>

    <div class="text-uppercase small text-secondary mb-3">
        Main Menu
    </div>

    <nav class="nav flex-column">

        <a class="nav-link active"
           href="<%= contextPath %>/dashboard.jsp">
            <i class="bi bi-grid-fill"></i> Dashboard
        </a>

        <a class="nav-link"
           href="<%= contextPath %>/cases">
            <i class="bi bi-folder2-open"></i> All Cases
        </a>

        <a class="nav-link"
           href="<%= contextPath %>/add-case.jsp">
            <i class="bi bi-plus-circle"></i> Report New Case
        </a>

        <a class="nav-link" href="#">
            <i class="bi bi-file-earmark-lock"></i> Evidence
        </a>

        <a class="nav-link" href="#">
            <i class="bi bi-people"></i> Investigators
        </a>

    </nav>

    <div class="sidebar-bottom">

        <hr class="border-secondary">

        <a class="nav-link" href="#profile">
            <i class="bi bi-person-circle"></i> My Profile
        </a>

        <a class="nav-link text-danger"
           href="<%= contextPath %>/logout">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>

    </div>

</div>


<!-- Main Content -->

<div class="main-content">

    <!-- Topbar -->

    <div class="topbar">

        <div>
            <h5 class="mb-0 fw-bold">Dashboard</h5>
            <small class="text-muted">
                Cybercrime Case Management System
            </small>
        </div>

        <div class="d-flex align-items-center gap-3">

            <div class="text-end d-none d-sm-block">
                <strong><%= fullName %></strong>
                <br>
                <small class="text-muted"><%= role %></small>
            </div>

            <div class="profile-icon">
                <i class="bi bi-person-fill"></i>
            </div>

        </div>

    </div>


    <!-- Welcome Section -->

    <div class="welcome-card">

        <div class="row align-items-center">

            <div class="col-md-9">

                <h2>
                    Welcome back, <%= firstName %>!
                </h2>

                <p class="mb-4">
                    Manage cybercrime cases, track investigations
                    and monitor digital evidence from one place.
                </p>

                <a href="<%= contextPath %>/add-case.jsp"
                   class="btn btn-light fw-semibold">
                    <i class="bi bi-plus-circle me-1"></i>
                    Report New Case
                </a>

            </div>

            <div class="col-md-3 text-end">
                <i class="bi bi-shield-check welcome-icon"></i>
            </div>

        </div>

    </div>


    <!-- Dashboard Overview -->

    <h5 class="section-title">System Overview</h5>

    <div class="row g-4 mb-4">

        <div class="col-sm-6 col-xl-3">

            <div class="dashboard-card">

                <div class="card-icon blue">
                    <i class="bi bi-folder2-open"></i>
                </div>

                <h5>Case Management</h5>

                <p>
                    Create and view reported cybercrime cases.
                </p>

                <a href="<%= contextPath %>/cases"
                   class="btn btn-outline-primary btn-sm">
                    View Cases
                </a>

            </div>

        </div>


        <div class="col-sm-6 col-xl-3">

            <div class="dashboard-card">

                <div class="card-icon green">
                    <i class="bi bi-file-earmark-lock"></i>
                </div>

                <h5>Digital Evidence</h5>

                <p>
                    Store and manage digital evidence.
                </p>

                <span class="badge bg-secondary">
                    Coming Soon
                </span>

            </div>

        </div>


        <div class="col-sm-6 col-xl-3">

            <div class="dashboard-card">

                <div class="card-icon purple">
                    <i class="bi bi-people"></i>
                </div>

                <h5>Investigators</h5>

                <p>
                    Manage investigator information.
                </p>

                <span class="badge bg-secondary">
                    Coming Soon
                </span>

            </div>

        </div>


        <div class="col-sm-6 col-xl-3">

            <div class="dashboard-card">

                <div class="card-icon orange">
                    <i class="bi bi-person-check"></i>
                </div>

                <h5>My Account</h5>

                <p>
                    View your account information.
                </p>

                <a href="#profile"
                   class="btn btn-outline-primary btn-sm">
                    View Profile
                </a>

            </div>

        </div>

    </div>


    <!-- Quick Actions -->

    <h5 class="section-title mt-5">Quick Actions</h5>

    <div class="row g-4 mb-5">

        <div class="col-md-6">

            <div class="action-card">

                <h5>
                    <i class="bi bi-plus-circle text-primary me-2"></i>
                    Report a Cybercrime
                </h5>

                <p class="text-muted mt-2">
                    Register a new cybercrime incident in the system.
                </p>

                <a href="<%= contextPath %>/add-case.jsp">
                    Create New Case →
                </a>

            </div>

        </div>


        <div class="col-md-6">

            <div class="action-card">

                <h5>
                    <i class="bi bi-folder-check text-success me-2"></i>
                    View Reported Cases
                </h5>

                <p class="text-muted mt-2">
                    View the available case records and their status.
                </p>

                <a href="<%= contextPath %>/cases">
                    Explore Cases →
                </a>

            </div>

        </div>

    </div>


    <!-- User Profile -->

    <h5 class="section-title" id="profile">
        My Profile
    </h5>

    <div class="user-info">

        <div class="d-flex align-items-center mb-3">

            <div class="profile-icon me-3"
                 style="width:55px;height:55px;font-size:25px;">
                <i class="bi bi-person-fill"></i>
            </div>

            <div>
                <h5 class="mb-0"><%= fullName %></h5>
                <span class="badge bg-primary mt-1">
                    <%= role %>
                </span>
            </div>

        </div>

        <hr>

        <div class="info-row">
            <strong>User ID:</strong>
            <span class="float-end text-muted">
                <%= session.getAttribute("userId") %>
            </span>
        </div>

        <div class="info-row">
            <strong>Full Name:</strong>
            <span class="float-end text-muted">
                <%= fullName %>
            </span>
        </div>

        <div class="info-row">
            <strong>Email Address:</strong>
            <span class="float-end text-muted">
                <%= email %>
            </span>
        </div>

        <div class="info-row">
            <strong>Account Role:</strong>
            <span class="float-end text-muted">
                <%= role %>
            </span>
        </div>

    </div>


    <!-- Footer -->

    <div class="footer">
        © 2026 Digital Evidence & Cybercrime Case Management System.
        All Rights Reserved.
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>