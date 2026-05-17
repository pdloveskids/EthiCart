package com.ethicart.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;

import com.ethicart.config.DBConnection;

@WebServlet("/product/details")
public class ProductDetailsController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/home?error=Missing product identifier.");
            return;
        }

        int productId = Integer.parseInt(idStr);
        Map<String, Object> productDetails = null;

        String query = "SELECT * FROM products WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setInt(1, productId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    productDetails = new HashMap<>();
                    productDetails.put("id", rs.getInt("id"));
                    productDetails.put("product_name", rs.getString("product_name"));
                    productDetails.put("brand", rs.getString("brand"));
                    productDetails.put("sustainability_score", rs.getInt("sustainability_score"));
                    productDetails.put("ethical_status", rs.getString("ethical_status"));
                    productDetails.put("description", rs.getString("description"));
                    productDetails.put("price", rs.getDouble("price"));
                    productDetails.put("image_path", rs.getString("image_path"));
                }
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Database link interrupted: " + e.getMessage());
        }

        if (productDetails != null) {
            request.setAttribute("item", productDetails);
            request.getRequestDispatcher("/WEB-INF/pages/details.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/home?error=Product record could not be found.");
        }
    }
}