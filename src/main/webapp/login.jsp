<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Login | CyberCrime System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

    <div class="container mt-5">

        <div class="row justify-content-center">

            <div class="col-md-5">

                <div class="card shadow">

                    <div class="card-header text-center bg-dark text-white">
                        <h3>CyberCrime System</h3>
                        <p class="mb-0">User Login</p>
                    </div>

                    <div class="card-body p-4">

                        <!-- Invalid Login Message -->
                        <% if ("invalid".equals(request.getParameter("error"))) { %>
                            <div class="alert alert-danger">
                                Invalid email or password!
                            </div>
                        <% } %>

                        <!-- Database Error Message -->
                        <% if ("database".equals(request.getParameter("error"))) { %>
                            <div class="alert alert-danger">
                                Database error. Please try again later.
                            </div>
                        <% } %>

                        <!-- Registration Success Message -->
                        <% if ("success".equals(request.getParameter("registered"))) { %>
                            <div class="alert alert-success">
                                Registration successful! Please login.
                            </div>
                        <% } %>

                        <!-- Logout Success Message -->
                        <% if ("success".equals(request.getParameter("logout"))) { %>
                            <div class="alert alert-success">
                                You have successfully logged out!
                            </div>
                        <% } %>

                        <!-- Login Form -->
                        <form action="login" method="post">

                            <div class="mb-3">

                                <label class="form-label">
                                    Email Address
                                </label>

                                <input type="email"
                                       name="email"
                                       class="form-control"
                                       maxlength="100"
                                       placeholder="Enter your email"
                                       required>

                            </div>

                            <div class="mb-3">

                                <label class="form-label">
                                    Password
                                </label>

                                <input type="password"
                                       name="password"
                                       class="form-control"
                                       placeholder="Enter your password"
                                       required>

                            </div>

                            <button type="submit"
                                    class="btn btn-dark w-100">
                                Login
                            </button>

                        </form>

                        <hr>

                        <p class="text-center mb-0">
                            Don't have an account?
                            <a href="register.jsp">Register Here</a>
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </div>

</body>
</html>