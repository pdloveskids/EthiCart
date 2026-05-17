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
import com.ethicart.model.User;
import com.ethicart.util.PasswordUtil; 

@WebServlet({"/login", "/register", "/logout"})
public class AuthController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDao userDao;

    @Override
    public void init() throws ServletException {
        this.userDao = new UserDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String path = request.getServletPath();
        
        if ("/login".equals(path)) {
            request.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(request, response);
        } else if ("/register".equals(path)) {
            request.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(request, response);
        } else if ("/logout".equals(path)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect(request.getContextPath() + "/login?message=Logged out successfully");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/login".equals(path)) {
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
                request.setAttribute("error", "All input fields are mandatory!");
                request.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(request, response);
                return;
            }

            // Hash the user's login attempt to check it against the scrambled database string
            String hashedPasswordAttempt = PasswordUtil.hashPassword(password);

            try {
                User authenticatedUser = userDao.authenticateUser(email.trim(), hashedPasswordAttempt);
                if (authenticatedUser != null) {
                    HttpSession session = request.getSession();
                    session.setAttribute("user", authenticatedUser);
                    response.sendRedirect(request.getContextPath() + "/home");
                } else {
                    request.setAttribute("error", "Incorrect email or password. Please try again.");
                    request.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(request, response);
                }
            } catch (SQLException e) {
                String incomingError = e.getMessage();
                String displayedError;

                if (incomingError != null && (incomingError.contains("locked") || incomingError.contains("Attempt"))) {
                    displayedError = incomingError;
                } else {
                    displayedError = "Database connection failed! Technical details: " + incomingError;
                }

                request.setAttribute("error", displayedError);
                request.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(request, response);
            }

        } else if ("/register".equals(path)) {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            if (name == null || name.trim().isEmpty() || email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
                request.setAttribute("error", "All fields are required to register!");
                request.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(request, response);
                return;
            }

            // Intercept the raw password and turn it into scrambled text before saving it
            String secureHashedPassword = PasswordUtil.hashPassword(password);

            User newUser = new User();
            
            // 🌟 FIXED: Setting the name property on your model so it's not null anymore!
            newUser.setName(name.trim());
            
            newUser.setEmail(email.trim());
            
            try { newUser.setUsername(email.trim()); } catch(Exception e) {}
            
            // Feed the encrypted scrambled hash to your user model instead of plain text!
            newUser.setPassword(secureHashedPassword);

            try {
                boolean success = userDao.registerUser(newUser);
                if (success) {
                    response.sendRedirect(request.getContextPath() + "/login?success=Account created successfully!");
                } else {
                    request.setAttribute("error", "Registration rejected. Try again.");
                    request.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(request, response);
                }
            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("error", "Database Rejected Registration! Error Details: " + e.getMessage());
                request.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(request, response);
            }
        }
    }
}