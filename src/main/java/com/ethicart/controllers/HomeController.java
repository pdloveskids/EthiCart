package com.ethicart.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.ethicart.config.DBConnection;

@WebServlet("/home")
public class HomeController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String viewParam = request.getParameter("view");
        HttpSession session = request.getSession(false);

        // 🛡️ ROUTE 1: ADMINISTRATIVE PANEL ZONE
        if ("adminPanel".equals(viewParam)) {
            
            // Security Gate: Ensure a user session exists
            if (session == null || session.getAttribute("user") == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            
            // Role Gate: Verify the user is strictly an Authorized Administrator
            try {
                com.ethicart.model.User loggedInUser = (com.ethicart.model.User) session.getAttribute("user");
                if (loggedInUser == null || !"Admin".equalsIgnoreCase(loggedInUser.getRole())) {
                    response.sendRedirect(request.getContextPath() + "/home?error=Unauthorized security access block.");
                    return;
                }
            } catch (Exception e) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            
            int totalProducts = 0;
            int totalUsers = 0;
            List<Map<String, Object>> adminProductList = new ArrayList<>();
            List<Map<String, Object>> adminMemberList = new ArrayList<>(); 

            String productCountSQL = "SELECT COUNT(*) FROM products";
            String userCountSQL = "SELECT COUNT(*) FROM users";
            String selectAllProductsSQL = "SELECT id, product_name, brand, price, sustainability_score, ethical_status, description, image_path FROM products ORDER BY id DESC";
            
            // Safe Fallback Query: Pulls member parameters cleanly to isolate any join anomalies
            String selectMembersSQL = "SELECT id, name, email, phone, role FROM users ORDER BY id DESC";

            try (Connection conn = DBConnection.getConnection()) {
                
                // 1. Fetch total products count
                try (PreparedStatement stmt = conn.prepareStatement(productCountSQL);
                     ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        totalProducts = rs.getInt(1);
                    }
                }
                
                // 2. Fetch total registered members count
                try (PreparedStatement stmt = conn.prepareStatement(userCountSQL);
                     ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        totalUsers = rs.getInt(1);
                    }
                }
                
                // 3. Load entire product inventory table
                try (PreparedStatement stmt = conn.prepareStatement(selectAllProductsSQL);
                     ResultSet rs = stmt.executeQuery()) {
                    while (rs.next()) {
                        Map<String, Object> product = new HashMap<>();
                        product.put("id", rs.getInt("id"));
                        product.put("product_name", rs.getString("product_name"));
                        product.put("brand", rs.getString("brand"));
                        product.put("price", rs.getDouble("price"));
                        product.put("sustainability_score", rs.getInt("sustainability_score"));
                        product.put("ethical_status", rs.getString("ethical_status"));
                        product.put("description", rs.getString("description"));
                        product.put("image_path", rs.getString("image_path"));
                        adminProductList.add(product);
                    }
                }

                // 4. Load member list safely with column index mapping fallbacks
                try (PreparedStatement stmt = conn.prepareStatement(selectMembersSQL);
                     ResultSet rs = stmt.executeQuery()) {
                    while (rs.next()) {
                        Map<String, Object> member = new HashMap<>();
                        
                        // Fallback processing using index tracking to prevent silent spelling failures
                        member.put("id", rs.getInt(1));
                        
                        // Name Check
                        String nameValue = "Unknown Member";
                        try { nameValue = rs.getString("name"); } 
                        catch (Exception e) {
                            try { nameValue = rs.getString("username"); } 
                            catch (Exception ex) { nameValue = rs.getString(2); }
                        }
                        member.put("name", nameValue);
                        
                        // Email Check
                        String emailValue = "N/A";
                        try { emailValue = rs.getString("email"); } 
                        catch (Exception e) { emailValue = rs.getString(3); }
                        member.put("email", emailValue);
                        
                        // Phone Check
                        String phoneValue = "N/A";
                        try { phoneValue = rs.getString("phone"); } 
                        catch (Exception e) {
                            try { phoneValue = rs.getString("mobile"); }
                            catch (Exception ex) { phoneValue = "N/A"; }
                        }
                        member.put("phone", phoneValue);
                        
                        // Role Check
                        String roleValue = "User";
                        try { roleValue = rs.getString("role"); } 
                        catch (Exception e) { roleValue = "User"; }
                        member.put("role", roleValue);
                        
                        // Financial safe baseline placeholder
                        member.put("totalSpent", 0.00);
                        
                        adminMemberList.add(member);
                    }
                }
                
            } catch (SQLException e) {
                e.printStackTrace();
            }

         // 1. Bind structural data collections cleanly
            request.setAttribute("totalProducts", Integer.valueOf(totalProducts));
            request.setAttribute("totalUsers", Integer.valueOf(totalUsers));
            request.setAttribute("adminProducts", adminProductList);
            request.setAttribute("adminMembers", adminMemberList); 

            // 2. CRITICAL JSTL 1.2 VISIBILITY RE-ROUTE: 
            // Older JSTL engine scopes sometimes struggle to read deep nested parameters 
            // inside a single request chain if it isn't explicitly exposed to the session context.
            if (session != null) {
                session.setAttribute("adminProducts", adminProductList);
                session.setAttribute("adminMembers", adminMemberList);
            }

            // 3. Forward downstream to your template view
            request.getRequestDispatcher("/WEB-INF/pages/admin.jsp").forward(request, response);
            return;
        }

        // 🛍️ ROUTE 2: PUBLIC GUEST VIEW ZONE (Default Catalog Landing)
        List<Map<String, Object>> publicProductsList = new ArrayList<>();
        String publicProductsSQL = "SELECT id, product_name, brand, price, sustainability_score, ethical_status, image_path FROM products ORDER BY id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(publicProductsSQL);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Map<String, Object> product = new HashMap<>();
                product.put("id", rs.getInt("id"));
                product.put("product_name", rs.getString("product_name"));
                product.put("brand", rs.getString("brand"));
                product.put("price", rs.getDouble("price"));
                product.put("sustainability_score", rs.getInt("sustainability_score"));
                product.put("ethical_status", rs.getString("ethical_status"));
                product.put("image_path", rs.getString("image_path"));
                publicProductsList.add(product);
            }
         // ... (Your SQL while loop stays exactly the same) ...
        } catch (SQLException e) {
            e.printStackTrace();
        }

        // 1. Bind to request scope (Good practice)
        request.setAttribute("products", publicProductsList);
        
        // 2. THE FIX: Explicitly duplicate it to the session scope for JSTL 1.2 visibility!
        if (session != null) {
            session.setAttribute("products", publicProductsList);
        }

        // 3. Forward down to your homepage template
        request.getRequestDispatcher("/WEB-INF/pages/home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}