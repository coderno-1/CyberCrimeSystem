package com.cybercrime.servlet;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.cybercrime.dao.UserDAO;
import com.cybercrime.model.User;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO;

    // Initialize UserDAO
    @Override
    public void init() throws ServletException {

        userDAO = new UserDAO();
    }

    // Handle Login Request
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // 1. Get Form Data
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // 2. Null and Empty Validation
        if (email == null || password == null
                || email.trim().isEmpty() || password.isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp?error=invalid");

            return;
        }

        email = email.trim().toLowerCase();

        // 3. Email Validation
        if (email.length() > 100
                || !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp?error=invalid");

            return;
        }

        try {

            // 4. Get User from Database
            User user = userDAO.getUserByEmail(email);

            // 5. Check User and Verify Password
            if (user != null
                    && user.getPassword() != null
                    && BCrypt.checkpw(password, user.getPassword())) {

                // 6. Create Secure Session
                HttpSession session = request.getSession();

                // Prevent Session Fixation
                request.changeSessionId();

                // 7. Store User Information in Session
                session.setAttribute("userId", user.getUserId());
                session.setAttribute("fullName", user.getFullName());
                session.setAttribute("email", user.getEmail());
                session.setAttribute("role", user.getRole());

                // 8. Set Session Timeout (30 Minutes)
                session.setMaxInactiveInterval(30 * 60);

                // 9. Redirect to Dashboard
                response.sendRedirect(
                        request.getContextPath() + "/dashboard.jsp");

            } else {

                // Invalid Credentials
                response.sendRedirect(
                        request.getContextPath() + "/login.jsp?error=invalid");
            }

        } catch (SQLException e) {

            // Database Error Handling
            log("Login database error", e);

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp?error=database");
        }
    }

    // Handle Direct GET Request
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
                request.getContextPath() + "/login.jsp");
    }
}