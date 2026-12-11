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

    <title>Register | CyberCrime System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #081a35, #123d70, #087eaa);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 15px;
            font-family: Arial, sans-serif;
        }

        .register-container {
            width: 100%;
            max-width: 1000px;
            background: #ffffff;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        }

        .brand-section {
            background: linear-gradient(150deg, #09234a, #075b91);
            color: white;
            padding: 55px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            height: 100%;
        }

        .brand-icon {
            font-size: 65px;
            margin-bottom: 20px;
            color: #54d6ff;
        }

        .brand-section h2 {
            font-weight: 700;
            margin-bottom: 15px;
        }

        .brand-section p {
            color: #d4e8fa;
            line-height: 1.7;
        }

        .feature {
            margin-top: 22px;
            display: flex;
            align-items: center;
            gap: 12px;
            color: #e2f3ff;
        }

        .feature i {
            color: #54d6ff;
            font-size: 21px;
        }

        .form-section {
            padding: 40px 45px;
        }

        .form-title {
            color: #102e53;
            font-weight: 700;
        }

        .form-subtitle {
            color: #718096;
            font-size: 14px;
        }

        .form-label {
            font-weight: 600;
            color: #263b53;
            font-size: 14px;
        }

        .form-control {
            padding: 11px 13px;
            border-radius: 8px;
            border: 1px solid #d5deea;
        }

        .form-control:focus {
            border-color: #087eaa;
            box-shadow: 0 0 0 3px rgba(8, 126, 170, 0.12);
        }

        .input-group .btn {
            border-color: #d5deea;
        }

        .register-btn {
            background: linear-gradient(90deg, #075b91, #087eaa);
            border: none;
            color: white;
            padding: 12px;
            border-radius: 8px;
            font-weight: 600;
            transition: 0.3s;
        }

        .register-btn:hover {
            background: linear-gradient(90deg, #064574, #066b91);
            color: white;
            transform: translateY(-1px);
        }

        .login-link {
            color: #087eaa;
            font-weight: 600;
            text-decoration: none;
        }

        .login-link:hover {
            text-decoration: underline;
        }

        .home-link {
            color: #718096;
            text-decoration: none;
            font-size: 14px;
        }

        .home-link:hover {
            color: #087eaa;
        }

        @media (max-width: 767px) {
            .brand-section {
                padding: 30px;
                text-align: center;
            }

            .brand-icon {
                font-size: 45px;
            }

            .feature {
                justify-content: center;
            }

            .form-section {
                padding: 30px 22px;
            }
        }
    </style>
</head>

<body>

<div class="register-container">

    <div class="row g-0">

        <!-- LEFT BRAND SECTION -->

        <div class="col-md-5">

            <div class="brand-section">

                <div class="brand-icon">
                    <i class="bi bi-shield-lock-fill"></i>
                </div>

                <h2>Create Your Account</h2>

                <p>
                    Join the Digital Evidence and Cybercrime Case
                    Management System to report and manage cybercrime cases securely.
                </p>

                <div class="feature">
                    <i class="bi bi-shield-check"></i>
                    <span>Secure User Registration</span>
                </div>

                <div class="feature">
                    <i class="bi bi-folder-check"></i>
                    <span>Manage Cybercrime Cases</span>
                </div>

                <div class="feature">
                    <i class="bi bi-database-lock"></i>
                    <span>Protected User Information</span>
                </div>

            </div>

        </div>

        <!-- RIGHT REGISTRATION FORM -->

        <div class="col-md-7">

            <div class="form-section">

                <div class="mb-4">

                    <h3 class="form-title">User Registration</h3>

                    <p class="form-subtitle">
                        Fill in your details to create an account.
                    </p>

                </div>

                <!-- SUCCESS MESSAGE -->

                <% if ("true".equals(request.getParameter("success"))) { %>

                    <div class="alert alert-success">
                        <i class="bi bi-check-circle-fill me-2"></i>
                        Registration successful!
                    </div>

                <% } %>

                <!-- ERROR MESSAGES -->

                <% String error = request.getParameter("error"); %>

                <% if (error != null) { %>

                    <div class="alert alert-danger">

                        <i class="bi bi-exclamation-circle-fill me-2"></i>

                        <% switch (error) {

                            case "name": %>
                                Please enter a valid full name.
                            <% break;

                            case "email": %>
                                Please enter a valid email address.
                            <% break;

                            case "password": %>
                                Password must be 8-72 characters.
                            <% break;

                            case "mismatch": %>
                                Passwords do not match.
                            <% break;

                            case "exists": %>
                                Email is already registered.
                            <% break;

                            case "database": %>
                                Database error. Please try again later.
                            <% break;

                            case "failed": %>
                                Registration failed.
                            <% break;

                            default: %>
                                Invalid registration details.
                            <% break;

                        } %>

                    </div>

                <% } %>

                <form action="<%= contextPath %>/register"
                      method="post"
                      id="registerForm">

                    <!-- FULL NAME -->

                    <div class="mb-3">

                        <label class="form-label">
                            <i class="bi bi-person me-1"></i>
                            Full Name
                        </label>

                        <input type="text"
                               name="fullName"
                               class="form-control"
                               placeholder="Enter your full name"
                               maxlength="100"
                               required>

                    </div>

                    <!-- EMAIL -->

                    <div class="mb-3">

                        <label class="form-label">
                            <i class="bi bi-envelope me-1"></i>
                            Email Address
                        </label>

                        <input type="email"
                               name="email"
                               class="form-control"
                               placeholder="Enter your email address"
                               maxlength="100"
                               required>

                    </div>

                    <!-- PASSWORD -->

                    <div class="mb-3">

                        <label class="form-label">
                            <i class="bi bi-lock me-1"></i>
                            Password
                        </label>

                        <div class="input-group">

                            <input type="password"
                                   name="password"
                                   id="password"
                                   class="form-control"
                                   placeholder="Create a password"
                                   minlength="8"
                                   maxlength="72"
                                   required>

                            <button class="btn btn-outline-secondary"
                                    type="button"
                                    onclick="togglePassword('password', 'passwordIcon')">

                                <i class="bi bi-eye" id="passwordIcon"></i>

                            </button>

                        </div>

                        <small class="text-muted">
                            Password must be 8-72 characters.
                        </small>

                    </div>

                    <!-- CONFIRM PASSWORD -->

                    <div class="mb-4">

                        <label class="form-label">
                            <i class="bi bi-lock-fill me-1"></i>
                            Confirm Password
                        </label>

                        <div class="input-group">

                            <input type="password"
                                   name="confirmPassword"
                                   id="confirmPassword"
                                   class="form-control"
                                   placeholder="Confirm your password"
                                   minlength="8"
                                   maxlength="72"
                                   required>

                            <button class="btn btn-outline-secondary"
                                    type="button"
                                    onclick="togglePassword('confirmPassword', 'confirmPasswordIcon')">

                                <i class="bi bi-eye" id="confirmPasswordIcon"></i>

                            </button>

                        </div>

                    </div>

                    <!-- REGISTER BUTTON -->

                    <div class="d-grid">

                        <button type="submit" class="btn register-btn">

                            <i class="bi bi-person-plus-fill me-2"></i>
                            Create Account

                        </button>

                    </div>

                </form>

                <div class="text-center mt-4">

                    <p class="mb-2 text-muted">
                        Already have an account?

                        <a href="<%= contextPath %>/login.jsp"
                           class="login-link">
                            Login
                        </a>
                    </p>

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

<script>
    function togglePassword(inputId, iconId) {

        const input = document.getElementById(inputId);
        const icon = document.getElementById(iconId);

        if (input.type === "password") {

            input.type = "text";
            icon.classList.remove("bi-eye");
            icon.classList.add("bi-eye-slash");

        } else {

            input.type = "password";
            icon.classList.remove("bi-eye-slash");
            icon.classList.add("bi-eye");

        }
    }
</script>

<script src="<%= contextPath %>/js/register.js"></script>

</body>
</html>