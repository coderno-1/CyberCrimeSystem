package com.cybercrime.servlet;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.cybercrime.dao.UserDAO;
import com.cybercrime.model.User;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

        private UserDAO userDAO;

        @Override
        public void init() throws ServletException {
                userDAO = new UserDAO();
        }

        @Override
        protected void doPost(HttpServletRequest request,
                        HttpServletResponse response)
                        throws ServletException, IOException {

                request.setCharacterEncoding("UTF-8");

                // 1. Get form data
                String fullName = request.getParameter("fullName");
                String email = request.getParameter("email");
                String password = request.getParameter("password");
                String confirmPassword = request.getParameter("confirmPassword");

                // 2. Null and empty validation
                if (fullName == null || email == null
                                || password == null || confirmPassword == null) {

                        response.sendRedirect(
                                        request.getContextPath() + "/register.jsp?error=invalid");

                        return;
                }

                fullName = fullName.trim();
                email = email.trim().toLowerCase();

                // 3. Full Name Validation
                if (fullName.isEmpty() || fullName.length() > 100
                                || !fullName.matches("^[\\p{L} .'-]+$")) {

                        response.sendRedirect(
                                        request.getContextPath() + "/register.jsp?error=name");

                        return;
                }

                // 4. Email Validation
                if (email.length() > 100
                                || !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {

                        response.sendRedirect(
                                        request.getContextPath() + "/register.jsp?error=email");

                        return;
                }

                // 5. Password Validation
                if (password.length() < 8 || password.length() > 72) {

                        response.sendRedirect(
                                        request.getContextPath() + "/register.jsp?error=password");

                        return;
                }

                // 6. Confirm Password Validation
                if (!password.equals(confirmPassword)) {

                        response.sendRedirect(
                                        request.getContextPath() + "/register.jsp?error=mismatch");

                        return;
                }

                try {

                        // 7. Check Duplicate Email
                        if (userDAO.emailExists(email)) {

                                response.sendRedirect(
                                                request.getContextPath() + "/register.jsp?error=exists");

                                return;
                        }

                        // 8. Password Hashing
                        String hashedPassword = BCrypt.hashpw(
                                        password, BCrypt.gensalt(12));

                        // 9. Create User Object
                        User user = new User(
                                        0,
                                        fullName,
                                        email,
                                        hashedPassword,
                                        "USER",
                                        null);

                        // 10. Insert User into Database
                        boolean isRegistered = userDAO.addUser(user);

                        if (isRegistered) {

                                response.sendRedirect(
                                                request.getContextPath() + "/register.jsp?success=true");

                        } else {

                                response.sendRedirect(
                                                request.getContextPath() + "/register.jsp?error=failed");
                        }

                } catch (SQLException e) {

                        // Duplicate email race-condition handling
                        if ("23000".equals(e.getSQLState())) {

                                response.sendRedirect(
                                                request.getContextPath() + "/register.jsp?error=exists");

                                return;
                        }

                        log("Registration database error", e);

                        response.sendRedirect(
                                        request.getContextPath() + "/login.jsp?registered=success");
                }
        }
}