package com.ethicart.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import com.ethicart.dao.UserDao;

@WebServlet("/forgot-password")
public class ForgotPasswordController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDao userDao;

    @Override
    public void init() throws ServletException {
        this.userDao = new UserDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Clear out any old recovery sessions when visiting the page fresh
        HttpSession session = request.getSession();
        session.removeAttribute("verifiedEmail");
        
        request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String step = request.getParameter("step");
        HttpSession session = request.getSession();

        try {
            if ("verifyIdentity".equalsIgnoreCase(step)) {
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");

                if (email == null || email.trim().isEmpty() || phone == null || phone.trim().isEmpty()) {
                    request.setAttribute("error", "All identification fields are mandatory!");
                    request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
                    return;
                }

                // Query database to see if this matches
                boolean match = userDao.verifyUserByPhone(email.trim(), phone.trim());
                if (match) {
                    // Success! Lock their verified email securely into memory session space
                    session.setAttribute("verifiedEmail", email.trim());
                    request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
                } else {
                    request.setAttribute("error", "No account matched those verification records.");
                    request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
                }

            } else if ("changePassword".equalsIgnoreCase(step)) {
                // SECURITY GUARD CHECKS: Ensure they actually cleared Phase 1 first!
                String verifiedEmail = (String) session.getAttribute("verifiedEmail");
                if (verifiedEmail == null) {
                    response.sendRedirect(request.getContextPath() + "/forgot-password?error=Session expired.");
                    return;
                }

                String newPassword = request.getParameter("newPassword");
                String confirmPassword = request.getParameter("confirmPassword");

                if (newPassword == null || newPassword.isEmpty() || !newPassword.equals(confirmPassword)) {
                    request.setAttribute("error", "Passwords do not match!");
                    request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
                    return;
                }

                // Write the new password and unlock the account if it was brute-forced out!
                boolean updated = userDao.resetUserPassword(verifiedEmail, newPassword);
                if (updated) {
                    session.removeAttribute("verifiedEmail"); // Clean up session token memory
                    response.sendRedirect(request.getContextPath() + "/login?success=Password reset completed safely. Sign in now!");
                } else {
                    request.setAttribute("error", "Mutation action failed. Try again.");
                    request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
                }
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database validation system encountered an error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
        }
    }
}