package com.cybercrime.servlet;

import java.io.IOException;
import java.sql.SQLException;

import com.cybercrime.dao.CaseDAO;
import com.cybercrime.model.Case;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cases")
public class CaseServlet extends HttpServlet {

    private CaseDAO caseDAO;

    @Override
    public void init() throws ServletException {
        caseDAO = new CaseDAO();
    }

    // Add New Case
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        // Check login session
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String caseTitle = request.getParameter("caseTitle");
        String description = request.getParameter("description");
        String crimeType = request.getParameter("crimeType");

        // Check empty fields
        if (caseTitle == null || description == null || crimeType == null) {
            response.sendRedirect(request.getContextPath() + "/add-case.jsp?error=empty");
            return;
        }

        caseTitle = caseTitle.trim();
        description = description.trim();
        crimeType = crimeType.trim();

        // Validate empty values
        if (caseTitle.isEmpty() || description.isEmpty() || crimeType.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/add-case.jsp?error=empty");
            return;
        }

        // Validate maximum length
        if (caseTitle.length() > 150 ||
                description.length() > 5000 ||
                crimeType.length() > 100) {

            response.sendRedirect(request.getContextPath() + "/add-case.jsp?error=length");
            return;
        }

        // Validate minimum length
        if (caseTitle.length() < 5 || description.length() < 20) {
            response.sendRedirect(request.getContextPath() + "/add-case.jsp?error=short");
            return;
        }

        // Get logged-in user's ID from session
        int reportedBy = (Integer) session.getAttribute("userId");

        Case cyberCase = new Case();

        cyberCase.setCaseTitle(caseTitle);
        cyberCase.setDescription(description);
        cyberCase.setCrimeType(crimeType);
        cyberCase.setStatus("Pending");
        cyberCase.setReportedBy(reportedBy);

        try {

            boolean success = caseDAO.addCase(cyberCase);

            if (success) {

                response.sendRedirect(
                        request.getContextPath() + "/cases?success=true"
                );

            } else {

                response.sendRedirect(
                        request.getContextPath() + "/add-case.jsp?error=failed"
                );
            }

        } catch (SQLException e) {

            log("Error while registering cybercrime case", e);

            response.sendRedirect(
                    request.getContextPath() + "/add-case.jsp?error=database"
            );
        }
    }

    // View Cases According to User Role
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check login session
        if (session == null || session.getAttribute("userId") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );

            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String role = (String) session.getAttribute("role");

        try {

            // Admin and Investigator can view all cases
            if ("ADMIN".equalsIgnoreCase(role)
                    || "INVESTIGATOR".equalsIgnoreCase(role)) {

                request.setAttribute(
                        "caseList",
                        caseDAO.getAllCases()
                );

            } else {

                // Normal user can view only their own cases
                request.setAttribute(
                        "caseList",
                        caseDAO.getCasesByUserId(userId)
                );
            }

            request.getRequestDispatcher("/cases.jsp")
                    .forward(request, response);

        } catch (SQLException e) {

            log("Error while fetching cases", e);

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to load cases."
            );
        }
    }
}