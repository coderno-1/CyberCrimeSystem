<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.cybercrime.model.Case" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String fullName = (String) session.getAttribute("fullName");
    String role = (String) session.getAttribute("role");

    List<Case> caseList = (List<Case>) request.getAttribute("caseList");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Cases | CyberCrime System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<%= request.getContextPath() %>/dashboard.jsp">
            CyberCrime System
        </a>

        <div class="text-white">
            Welcome, <%= fullName %>
            <a href="<%= request.getContextPath() %>/logout"
               class="btn btn-outline-light btn-sm ms-3">
                Logout
            </a>
        </div>
    </div>
</nav>

<div class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2>Cybercrime Cases</h2>
            <p class="text-muted mb-0">
                View and manage reported cybercrime cases.
            </p>
        </div>

        <a href="<%= request.getContextPath() %>/add-case.jsp"
           class="btn btn-primary">
            + Report New Case
        </a>
    </div>

    <% if ("true".equals(request.getParameter("success"))) { %>
        <div class="alert alert-success alert-dismissible fade show">
            Case reported successfully!
            <button type="button" class="btn-close"
                    data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <div class="card shadow-sm">
        <div class="card-body">

            <% if (caseList == null || caseList.isEmpty()) { %>

                <div class="text-center py-5">
                    <h5>No Cases Found</h5>
                    <p class="text-muted">
                        No cybercrime cases have been reported yet.
                    </p>

                    <a href="<%= request.getContextPath() %>/add-case.jsp"
                       class="btn btn-primary">
                        Report Your First Case
                    </a>
                </div>

            <% } else { %>

                <div class="table-responsive">

                    <table class="table table-bordered table-hover align-middle">

                        <thead class="table-dark">
                            <tr>
                                <th>Case ID</th>
                                <th>Case Title</th>
                                <th>Crime Type</th>
                                <th>Status</th>
                                <th>Reported Date</th>
                            </tr>
                        </thead>

                        <tbody>

                        <% for (Case cyberCase : caseList) { %>

                            <tr>
                                <td><%= cyberCase.getCaseId() %></td>

                                <td>
                                    <%= cyberCase.getCaseTitle() %>
                                </td>

                                <td>
                                    <%= cyberCase.getCrimeType() %>
                                </td>

                                <td>
                                    <% if ("Pending".equalsIgnoreCase(cyberCase.getStatus())) { %>
                                        <span class="badge bg-warning text-dark">
                                            Pending
                                        </span>
                                    <% } else if ("In Progress".equalsIgnoreCase(cyberCase.getStatus())) { %>
                                        <span class="badge bg-primary">
                                            In Progress
                                        </span>
                                    <% } else if ("Closed".equalsIgnoreCase(cyberCase.getStatus())) { %>
                                        <span class="badge bg-success">
                                            Closed
                                        </span>
                                    <% } else { %>
                                        <span class="badge bg-secondary">
                                            <%= cyberCase.getStatus() %>
                                        </span>
                                    <% } %>
                                </td>

                                <td>
                                    <%= cyberCase.getCreatedAt() != null
                                            ? cyberCase.getCreatedAt()
                                            : "N/A" %>
                                </td>
                            </tr>

                        <% } %>

                        </tbody>

                    </table>

                </div>

            <% } %>

        </div>
    </div>

    <div class="mt-3">
        <a href="<%= request.getContextPath() %>/dashboard.jsp"
           class="btn btn-secondary">
            Back to Dashboard
        </a>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>