<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Check User Session
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String fullName = (String) session.getAttribute("fullName");
    String email = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Dashboard | CyberCrime System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

    <!-- Navigation Bar -->

    <nav class="navbar navbar-dark bg-dark">

        <div class="container">

            <a class="navbar-brand" href="dashboard.jsp">
                CyberCrime System
            </a>

            <a href="<%= request.getContextPath() %>/logout"
               class="btn btn-outline-light btn-sm">
                Logout
            </a>

        </div>

    </nav>


    <!-- Dashboard Content -->

    <div class="container mt-5">

        <div class="card shadow">

            <div class="card-body p-4">

                <h2 class="mb-3">
                    Welcome, <%= fullName %>!
                </h2>

                <p class="text-muted">
                    You have successfully logged in to the system.
                </p>

                <hr>

                <h5>User Information</h5>

                <p>
                    <strong>User ID:</strong>
                    <%= session.getAttribute("userId") %>
                </p>

                <p>
                    <strong>Full Name:</strong>
                    <%= fullName %>
                </p>

                <p>
                    <strong>Email:</strong>
                    <%= email %>
                </p>

                <p>
                    <strong>Role:</strong>
                    <span class="badge bg-primary">
                        <%= role %>
                    </span>
                </p>

            </div>

        </div>

    </div>

</body>
</html>