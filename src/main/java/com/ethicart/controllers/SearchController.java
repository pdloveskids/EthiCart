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
import java.util.ArrayList;
import java.util.List;

import com.ethicart.config.DBConnection;
import com.ethicart.model.Product; // Double check if your model package path matches this exactly!

@WebServlet("/search")
public class SearchController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Grab the user's input parameter from the URL query string
        String searchQuery = request.getParameter("query");
        List<Product> searchResults = new ArrayList<>();
        
        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            searchQuery = searchQuery.trim();
            
            // 2. Query using LIKE to search across product names, brands, or descriptions
            String sql = "SELECT * FROM products WHERE product_name LIKE ? OR brand LIKE ? OR description LIKE ?";
            
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(sql)) {
                
                // Construct the wildcard search term (e.g., "%eco%")
                String searchPattern = "%" + searchQuery + "%";
                stmt.setString(1, searchPattern);
                stmt.setString(2, searchPattern);
                stmt.setString(3, searchPattern);
                
                try (ResultSet rs = stmt.executeQuery()) {
                	while (rs.next()) {
                	    Product prod = new Product(); // Works perfectly now thanks to the default constructor!
                	    prod.setId(rs.getInt("id"));
                	    prod.setProductName(rs.getString("product_name")); // Fixed to camelCase setter
                	    prod.setBrand(rs.getString("brand"));
                	    prod.setPrice(rs.getDouble("price"));
                	    prod.setSustainabilityScore(rs.getInt("sustainability_score")); // Fixed to camelCase setter
                	    prod.setEthicalStatus(rs.getString("ethical_status")); // Fixed to camelCase setter
                	    prod.setDescription(rs.getString("description"));
                	    prod.setImagePath(rs.getString("image_path"));
                	    
                	    searchResults.add(prod);
                	}
                }
            } catch (SQLException e) {
                e.printStackTrace();
                // Send the error message down so you can debug constraints safely
                request.setAttribute("errorMessage", "Database lookup error: " + e.getMessage());
            }
        }
        
        // 3. Save parameters to the request scope and forward to your results view
        request.setAttribute("resultsList", searchResults);
        request.setAttribute("searchedTerm", searchQuery);
        
        // Adjust this file path to wherever you want your search results to render!
        request.getRequestDispatcher("/WEB-INF/pages/search_results.jsp").forward(request, response);
    }
}