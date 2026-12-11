<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Report Cybercrime | CyberCrime System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="dashboard.jsp">
            CyberCrime System
        </a>

        <a href="logout" class="btn btn-outline-light btn-sm">
            Logout
        </a>
    </div>
</nav>

<div class="container mt-5 mb-5">

    <div class="row justify-content-center">

        <div class="col-lg-8">

            <div class="card shadow">

                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0">Report a Cybercrime</h4>
                </div>

                <div class="card-body p-4">

                    <% if ("empty".equals(error)) { %>
                        <div class="alert alert-danger">
                            All fields are required.
                        </div>
                    <% } else if ("length".equals(error)) { %>
                        <div class="alert alert-danger">
                            Input exceeds the allowed character limit.
                        </div>
                    <% } else if ("short".equals(error)) { %>
                        <div class="alert alert-danger">
                            Case title must have at least 5 characters
                            and description at least 20 characters.
                        </div>
                    <% } else if ("failed".equals(error)) { %>
                        <div class="alert alert-danger">
                            Case registration failed. Please try again.
                        </div>
                    <% } else if ("database".equals(error)) { %>
                        <div class="alert alert-danger">
                            Database error. Please try again later.
                        </div>
                    <% } %>

                    <form action="<%= request.getContextPath() %>/cases"
                          method="post"
                          onsubmit="return validateCaseForm()">

                        <!-- Case Title -->
                        <div class="mb-3">

                            <label class="form-label">
                                Case Title
                            </label>

                            <input type="text"
                                   class="form-control"
                                   id="caseTitle"
                                   name="caseTitle"
                                   maxlength="150"
                                   placeholder="Enter case title"
                                   required>

                        </div>

                        <!-- Crime Type -->
                        <div class="mb-3">

                            <label class="form-label">
                                Crime Type
                            </label>

                            <select class="form-select"
                                    id="crimeType"
                                    name="crimeType"
                                    required>

                                <option value="">Select Crime Type</option>

                                <option value="Online Banking Fraud">
                                    Online Banking Fraud
                                </option>

                                <option value="Phishing">
                                    Phishing
                                </option>

                                <option value="Identity Theft">
                                    Identity Theft
                                </option>

                                <option value="Social Media Hacking">
                                    Social Media Hacking
                                </option>

                                <option value="Cyber Stalking">
                                    Cyber Stalking
                                </option>

                                <option value="Data Theft">
                                    Data Theft
                                </option>

                                <option value="Other">
                                    Other
                                </option>

                            </select>

                        </div>

                        <!-- Description -->
                        <div class="mb-3">

                            <label class="form-label">
                                Case Description
                            </label>

                            <textarea class="form-control"
                                      id="description"
                                      name="description"
                                      rows="5"
                                      maxlength="5000"
                                      placeholder="Describe the cybercrime incident..."
                                      required></textarea>

                            <div class="form-text">
                                Minimum 20 and maximum 5000 characters.
                            </div>

                        </div>

                        <!-- Submit -->
                        <div class="d-flex gap-2">

                            <button type="submit"
                                    class="btn btn-primary">
                                Submit Case
                            </button>

                            <a href="dashboard.jsp"
                               class="btn btn-secondary">
                                Cancel
                            </a>

                        </div>

                    </form>

                </div>
            </div>

        </div>

    </div>

</div>

<script>
    function validateCaseForm() {

        const title = document.getElementById("caseTitle").value.trim();
        const description = document.getElementById("description").value.trim();
        const crimeType = document.getElementById("crimeType").value;

        if (title.length < 5) {
            alert("Case title must contain at least 5 characters.");
            return false;
        }

        if (description.length < 20) {
            alert("Description must contain at least 20 characters.");
            return false;
        }

        if (crimeType === "") {
            alert("Please select a crime type.");
            return false;
        }

        return true;
    }
</script>

</body>
</html>
