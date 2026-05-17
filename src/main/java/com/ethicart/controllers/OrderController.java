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

@WebServlet("/checkout")
public class OrderController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        @SuppressWarnings("unchecked")
        HashMap<Integer, Integer> cart = (HashMap<Integer, Integer>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/home?error=Your basket is empty!");
            return;
        }

        List<Map<String, Object>> checkoutItems = new ArrayList<>();
        double subTotal = 0;
        int totalEcoScore = 0;
        int totalItems = 0;

        // Fetch product information to build an invoice preview
        String query = "SELECT * FROM products WHERE id = ?";
        try (Connection conn = DBConnection.getConnection()) {
            for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                try (PreparedStatement stmt = conn.prepareStatement(query)) {
                    stmt.setInt(1, entry.getKey());
                    try (ResultSet rs = stmt.executeQuery()) {
                        if (rs.next()) {
                            Map<String, Object> item = new HashMap<>();
                            // Hardcoded simulated pricing framework ($15.00 flat rate per piece for coursework simplicity)
                            double mockPrice = 15.00; 
                            int qty = entry.getValue();
                            int score = rs.getInt("sustainability_score");

                            item.put("name", rs.getString("product_name"));
                            item.put("brand", rs.getString("brand"));
                            item.put("quantity", qty);
                            item.put("price", mockPrice);
                            item.put("itemTotal", mockPrice * qty);

                            checkoutItems.add(item);
                            subTotal += (mockPrice * qty);
                            totalEcoScore += (score * qty);
                            totalItems += qty;
                        }
                    }
                }
            }
        } catch (SQLException e) {
            request.setAttribute("error", "System error compiling invoice details.");
        }

        int finalAverageEcoScore = (totalItems > 0) ? (totalEcoScore / totalItems) : 0;

        // Forward checkout variables straight to the view
        request.setAttribute("checkoutItems", checkoutItems);
        request.setAttribute("subTotal", subTotal);
        request.setAttribute("finalAverageEcoScore", finalAverageEcoScore);
        request.getRequestDispatcher("/WEB-INF/pages/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String address = request.getParameter("address");
        String phone = request.getParameter("phone");

        // Basic input validation rule
        if (address == null || address.trim().isEmpty() || phone == null || phone.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/checkout?error=All address details are required.");
            return;
        }

        // Securely pass shipping logs down into memory session parameters for the payment processing module
        session.setAttribute("shippingAddress", address.trim());
        session.setAttribute("shippingPhone", phone.trim());
        
        // Advance smoothly to the payment simulation view
        response.sendRedirect(request.getContextPath() + "/payment");
    }
}