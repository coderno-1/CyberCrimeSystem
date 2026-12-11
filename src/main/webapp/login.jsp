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

    <title>Login | CyberCrime System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #101b35, #173b83, #1d4ed8);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 15px;
        }

        .login-wrapper {
            width: 100%;
            max-width: 1000px;
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.25);
        }

        /* LEFT PANEL */

        .login-info {
            background: linear-gradient(145deg, #101b35, #1d4ed8);
            color: white;
            height: 100%;
            min-height: 550px;
            padding: 55px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .brand-icon {
            font-size: 75px;
            color: #38bdf8;
            margin-bottom: 25px;
        }

        .login-info h2 {
            font-size: 32px;
            font-weight: 800;
            line-height: 1.3;
            margin-bottom: 20px;
        }

        .login-info p {
            color: #dbeafe;
            line-height: 1.8;
        }

        .info-point {
            margin-top: 20px;
            color: #e0f2fe;
            font-size: 15px;
        }

        .info-point i {
            color: #38bdf8;
            margin-right: 10px;
        }

        /* RIGHT PANEL */

        .login-form-panel {
            padding: 55px 45px;
        }

        .login-heading {
            font-size: 30px;
            font-weight: 800;
            color: #172554;
        }

        .login-subtitle {
            color: #64748b;
            margin-bottom: 30px;
        }

        .form-label {
            font-weight: 600;
            color: #334155;
            margin-bottom: 8px;
        }

        .input-group-text {
            background: #f1f5f9;
            color: #2563eb;
            border-color: #dbe3ef;
            padding: 12px 15px;
        }

        .form-control {
            padding: 12px;
            border-color: #dbe3ef;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.2rem rgba(37, 99, 235, 0.12);
        }

        .login-btn {
            background: linear-gradient(90deg, #1d4ed8, #0284c7);
            color: white;
            border: none;
            padding: 13px;
            border-radius: 8px;
            font-weight: 700;
            font-size: 16px;
            transition: 0.3s;
        }

        .login-btn:hover {
            background: linear-gradient(90deg, #1e40af, #0369a1);
            color: white;
            transform: translateY(-2px);
        }

        .register-link {
            color: #2563eb;
            font-weight: 700;
            text-decoration: none;
        }

        .register-link:hover {
            text-decoration: underline;
        }

        .home-link {
            color: #64748b;
            text-decoration: none;
            font-size: 14px;
        }

        .home-link:hover {
            color: #2563eb;
        }

        .alert {
            font-size: 14px;
            border-radius: 8px;
        }

        @media (max-width: 767px) {

            .login-info {
                min-height: auto;
                padding: 35px 25px;
                text-align: center;
            }

            .brand-icon {
                font-size: 55px;
                margin-bottom: 15px;
            }

            .login-info h2 {
                font-size: 26px;
            }

            .login-form-panel {
                padding: 35px 25px;
            }

            .login-heading {
                font-size: 26px;
            }

        }

    </style>

</head>

<body>

    <div class="login-wrapper">

        <div class="row g-0">

            <!-- LEFT INFORMATION PANEL -->

            <div class="col-md-5">

                <div class="login-info">

                    <div class="text-center">

                        <i class="bi bi-shield-lock-fill brand-icon"></i>

                        <h2>
                            CyberCrime<br>
                            Management System
                        </h2>

                        <p>
                            A centralized platform for managing cybercrime
                            cases, digital evidence and investigation records.
                        </p>

                    </div>

                    <div class="mt-3">

                        <div class="info-point">
                            <i class="bi bi-check-circle-fill"></i>
                            Secure User Authentication
                        </div>

                        <div class="info-point">
                            <i class="bi bi-check-circle-fill"></i>
                            Digital Evidence Management
                        </div>

                        <div class="info-point">
                            <i class="bi bi-check-circle-fill"></i>
                            Cybercrime Case Tracking
                        </div>

                    </div>

                </div>

            </div>


            <!-- RIGHT LOGIN PANEL -->

            <div class="col-md-7">

                <div class="login-form-panel">

                    <div class="mb-4">

                        <h2 class="login-heading">
                            Welcome Back!
                        </h2>

                        <p class="login-subtitle">
                            Login to access your account and dashboard.
                        </p>

                    </div>


                    <!-- INVALID LOGIN MESSAGE -->

                    <% if ("invalid".equals(request.getParameter("error"))) { %>

                        <div class="alert alert-danger">
                            <i class="bi bi-exclamation-circle-fill me-2"></i>
                            Invalid email or password!
                        </div>

                    <% } %>


                    <!-- DATABASE ERROR MESSAGE -->

                    <% if ("database".equals(request.getParameter("error"))) { %>

                        <div class="alert alert-danger">
                            <i class="bi bi-database-exclamation me-2"></i>
                            Database error. Please try again later.
                        </div>

                    <% } %>


                    <!-- REGISTRATION SUCCESS -->

                    <% if ("success".equals(request.getParameter("registered"))) { %>

                        <div class="alert alert-success">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            Registration successful! Please login.
                        </div>

                    <% } %>


                    <!-- LOGOUT SUCCESS -->

                    <% if ("success".equals(request.getParameter("logout"))) { %>

                        <div class="alert alert-success">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            You have successfully logged out!
                        </div>

                    <% } %>


                    <!-- LOGIN FORM -->

                    <form action="<%= contextPath %>/login"
                          method="post">

                        <div class="mb-4">

                            <label class="form-label">
                                Email Address
                            </label>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="bi bi-envelope-fill"></i>
                                </span>

                                <input type="email"
                                       name="email"
                                       class="form-control"
                                       maxlength="100"
                                       placeholder="Enter your email address"
                                       autocomplete="email"
                                       required>

                            </div>

                        </div>


                        <div class="mb-4">

                            <label class="form-label">
                                Password
                            </label>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="bi bi-lock-fill"></i>
                                </span>

                                <input type="password"
                                       name="password"
                                       id="password"
                                       class="form-control"
                                       placeholder="Enter your password"
                                       autocomplete="current-password"
                                       required>

                                <button class="btn btn-outline-secondary"
                                        type="button"
                                        id="togglePassword">

                                    <i class="bi bi-eye" id="eyeIcon"></i>

                                </button>

                            </div>

                        </div>


                        <div class="d-grid mt-4">

                            <button type="submit" class="btn login-btn">

                                <i class="bi bi-box-arrow-in-right me-2"></i>
                                Login to Dashboard

                            </button>

                        </div>

                    </form>


                    <hr class="my-4">


                    <div class="text-center">

                        <p class="text-muted mb-2">
                            Don't have an account?
                        </p>

                        <a href="<%= contextPath %>/register.jsp"
                           class="register-link">

                            Create New Account

                        </a>

                    </div>


                    <div class="text-center mt-4">

                        <a href="<%= contextPath %>/"
                           class="home-link">

                            <i class="bi bi-arrow-left me-1"></i>
                            Back to Homepage

                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>


    <!-- SHOW / HIDE PASSWORD -->

    <script>

        const passwordInput = document.getElementById("password");
        const togglePassword = document.getElementById("togglePassword");
        const eyeIcon = document.getElementById("eyeIcon");

        togglePassword.addEventListener("click", function () {

            if (passwordInput.type === "password") {

                passwordInput.type = "text";
                eyeIcon.classList.remove("bi-eye");
                eyeIcon.classList.add("bi-eye-slash");

            } else {

                passwordInput.type = "password";
                eyeIcon.classList.remove("bi-eye-slash");
                eyeIcon.classList.add("bi-eye");

            }

        });

    </script>

</body>

</html>