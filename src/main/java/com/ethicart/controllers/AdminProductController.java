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
import java.sql.SQLException;

import com.ethicart.config.DBConnection;

@WebServlet("/admin/product")
public class AdminProductController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Security Check: Verify user is logged in and is an Admin
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        com.ethicart.model.User user = (com.ethicart.model.User) session.getAttribute("user");
        if (!"Admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/home?error=Unauthorized");
            return;
        }

        String operation = request.getParameter("operation");

        if ("create".equalsIgnoreCase(operation)) {
            handleCreateProduct(request, response);
        } else if ("update".equalsIgnoreCase(operation)) {
            handleUpdateProduct(request, response);
        } else if ("delete".equalsIgnoreCase(operation)) { // <-- INTEGRATED OPERATION BRANCH
            handleDeleteProduct(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/home?view=adminPanel&error=Unknown action");
        }
    }

    private void handleCreateProduct(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String sql = "INSERT INTO products (product_name, brand, price, sustainability_score, ethical_status, description, image_path) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, request.getParameter("product_name"));
            stmt.setString(2, request.getParameter("brand"));
            stmt.setDouble(3, Double.parseDouble(request.getParameter("price")));
            stmt.setInt(4, Integer.parseInt(request.getParameter("sustainability_score")));
            stmt.setString(5, request.getParameter("ethical_status"));
            stmt.setString(6, request.getParameter("description"));
            stmt.setString(7, request.getParameter("image_path"));

            stmt.executeUpdate();
            response.sendRedirect(request.getContextPath() + "/home?view=adminPanel&success=New item listed successfully!");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/home?view=adminPanel&error=Insertion failed: " + e.getMessage());
        }
    }

    private void handleUpdateProduct(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String sql = "UPDATE products SET product_name=?, brand=?, price=?, sustainability_score=?, ethical_status=?, description=?, image_path=? WHERE id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, request.getParameter("product_name"));
            stmt.setString(2, request.getParameter("brand"));
            stmt.setDouble(3, Double.parseDouble(request.getParameter("price")));
            stmt.setInt(4, Integer.parseInt(request.getParameter("sustainability_score")));
            stmt.setString(5, request.getParameter("ethical_status"));
            stmt.setString(6, request.getParameter("description"));
            stmt.setString(7, request.getParameter("image_path"));
            stmt.setInt(8, Integer.parseInt(request.getParameter("id")));

            stmt.executeUpdate();
            response.sendRedirect(request.getContextPath() + "/home?view=adminPanel&success=Product changes saved successfully!");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/home?view=adminPanel&error=Update failed: " + e.getMessage());
        }
    }

    // NEW INTEGRATION: 3. DELETION HANDLER (Wipes items smoothly via product identity match)
    private void handleDeleteProduct(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String sql = "DELETE FROM products WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, Integer.parseInt(request.getParameter("id")));
            
            int rowsDeleted = stmt.executeUpdate();
            if (rowsDeleted > 0) {
                response.sendRedirect(request.getContextPath() + "/home?view=adminPanel&success=Product permanently removed from catalog.");
            } else {
                response.sendRedirect(request.getContextPath() + "/home?view=adminPanel&error=Product selection record not found.");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/home?view=adminPanel&error=Wipe interaction failure: " + e.getMessage());
        }
    }
}