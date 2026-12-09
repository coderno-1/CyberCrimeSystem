<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>User Registration | CyberCrime System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

    <div class="container mt-5">

        <div class="row justify-content-center">

            <div class="col-md-6">

                <div class="card shadow">

                    <div class="card-header bg-primary text-white text-center">

                        <h3>User Registration</h3>

                        <p class="mb-0">
                            CyberCrime Case Management System
                        </p>

                    </div>

                    <div class="card-body">

                        <%-- Success Message --%>

                        <% if ("true".equals(request.getParameter("success"))) { %>

                            <div class="alert alert-success">
                                Registration successful!
                            </div>

                        <% } %>

                        <%-- Error Messages --%>

                        <% String error = request.getParameter("error"); %>

                        <% if (error != null) { %>

                            <div class="alert alert-danger">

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

                        <form action="register"
                              method="post"
                              id="registerForm">

                            <!-- Full Name -->

                            <div class="mb-3">

                                <label class="form-label">
                                    Full Name
                                </label>

                                <input type="text"
                                       name="fullName"
                                       class="form-control"
                                       placeholder="Enter full name"
                                       maxlength="100"
                                       required>

                            </div>

                            <!-- Email -->

                            <div class="mb-3">

                                <label class="form-label">
                                    Email Address
                                </label>

                                <input type="email"
                                       name="email"
                                       class="form-control"
                                       placeholder="Enter email"
                                       maxlength="100"
                                       required>

                            </div>

                            <!-- Password -->

                            <div class="mb-3">

                                <label class="form-label">
                                    Password
                                </label>

                                <input type="password"
                                       name="password"
                                       id="password"
                                       class="form-control"
                                       placeholder="Enter password"
                                       minlength="8"
                                       maxlength="72"
                                       required>

                            </div>

                            <!-- Confirm Password -->

                            <div class="mb-3">

                                <label class="form-label">
                                    Confirm Password
                                </label>

                                <input type="password"
                                       name="confirmPassword"
                                       id="confirmPassword"
                                       class="form-control"
                                       placeholder="Confirm password"
                                       minlength="8"
                                       maxlength="72"
                                       required>

                            </div>

                            <!-- Register Button -->

                            <div class="d-grid">

                                <button type="submit"
                                        class="btn btn-primary">

                                    Register

                                </button>

                            </div>

                        </form>

                    </div>

                    <div class="card-footer text-center">

                        Already have an account?

                        <a href="login.jsp">Login</a>

                    </div>

                </div>

            </div>

        </div>

    </div>

    <script src="js/register.js"></script>

</body>

</html>