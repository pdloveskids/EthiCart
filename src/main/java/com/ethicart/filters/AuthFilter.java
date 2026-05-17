package com.ethicart.filters;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import com.ethicart.model.User;

@WebFilter({"/*"})
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String requestURI = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();

        // 1. FIXED: Added "/forgot-password" so users can reset credentials without being logged in
        boolean isPublicPage = requestURI.endsWith(contextPath + "/") || 
                               requestURI.contains("/home") || 
                               requestURI.contains("/about") || 
                               requestURI.contains("/contact") || 
                               requestURI.contains("/login") || 
                               requestURI.contains("/register") || 
                               requestURI.contains("/forgot-password") || // <-- THE MAGIC LINE
                               requestURI.contains("/css/"); // Don't block styling files!

        // 2. Check if a user session profile exists
        boolean isLoggedIn = (session != null && session.getAttribute("user") != null);

        // 3. Traffic Routing Decision Hub
        if (isLoggedIn || isPublicPage) {
            // Safe! Let them pass through to the page they requested
            chain.doFilter(request, response);
        } else {
            // Unauthenticated visitor trying to access a secure area (like /cart or /admin) -> Send to login
            httpResponse.sendRedirect(contextPath + "/login?error=Please log in to continue.");
        }
    }

    @Override
    public void destroy() {}
}