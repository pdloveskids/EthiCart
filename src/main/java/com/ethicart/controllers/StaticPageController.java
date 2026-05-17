package com.ethicart.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

// Map this single controller to handle both paths at once!
@WebServlet(urlPatterns = {"/about", "/contact"})
public class StaticPageController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String path = request.getServletPath();
        
        if ("/about".equals(path)) {
            // Forwards down to your about page template
            request.getRequestDispatcher("/WEB-INF/pages/about.jsp").forward(request, response);
        } else if ("/contact".equals(path)) {
            // Forwards down to your contact page template
            request.getRequestDispatcher("/WEB-INF/pages/contact.jsp").forward(request, response);
        }
    }
}