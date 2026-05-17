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
import java.sql.Statement;
import java.util.HashMap;
import java.util.Map;

import com.ethicart.config.DBConnection;
import com.ethicart.model.User;

@WebServlet("/payment")
public class PaymentController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Safety gate check: ensure shipping details were filled out first
        String address = (String) session.getAttribute("shippingAddress");
        if (address == null) {
            response.sendRedirect(request.getContextPath() + "/checkout?error=Please fill out delivery options first.");
            return;
        }

        request.getRequestDispatcher("/WEB-INF/pages/payment.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        String address = (String) session.getAttribute("shippingAddress");
        String phone = (String) session.getAttribute("shippingPhone");
        
        @SuppressWarnings("unchecked")
        HashMap<Integer, Integer> cart = (HashMap<Integer, Integer>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/home?error=Session lost. Basket empty.");
            return;
        }

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Enable ACID transaction management control

            // 1. Calculate matching totals matching checkout metrics
            double subTotal = 0;
            int totalEcoScore = 0;
            int totalItems = 0;

            String selectQuery = "SELECT * FROM products WHERE id = ?";
            for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                try (PreparedStatement stmt = conn.prepareStatement(selectQuery)) {
                    stmt.setInt(1, entry.getKey());
                    try (ResultSet rs = stmt.executeQuery()) {
                        if (rs.next()) {
                            double mockPrice = 15.00;
                            int qty = entry.getValue();
                            subTotal += (mockPrice * qty);
                            totalEcoScore += (rs.getInt("sustainability_score") * qty);
                            totalItems += qty;
                        }
                    }
                }
            }
            int averageEcoScore = (totalItems > 0) ? (totalEcoScore / totalItems) : 0;

            // 2. Insert master parent row inside orders table
            String insertOrderSQL = "INSERT INTO orders (user_id, shipping_address, phone_number, total_amount, average_ecoscore) VALUES (?, ?, ?, ?, ?)";
            int generatedOrderId = 0;
            
            try (PreparedStatement orderStmt = conn.prepareStatement(insertOrderSQL, Statement.RETURN_GENERATED_KEYS)) {
                orderStmt.setInt(1, user.getId());
                orderStmt.setString(2, address);
                orderStmt.setString(3, phone);
                orderStmt.setDouble(4, subTotal);
                orderStmt.setInt(5, averageEcoScore);
                orderStmt.executeUpdate();

                try (ResultSet generatedKeys = orderStmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        generatedOrderId = generatedKeys.getInt(1);
                    }
                }
            }

            // 3. Loop and populate order items relational rows split
            String insertItemsSQL = "INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (?, ?, ?, ?)";
            for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                try (PreparedStatement itemStmt = conn.prepareStatement(insertItemsSQL)) {
                    itemStmt.setInt(1, generatedOrderId);
                    itemStmt.setInt(2, entry.getKey());
                    itemStmt.setInt(3, entry.getValue());
                    itemStmt.setDouble(4, 15.00); // flat tracking rate
                    itemStmt.executeUpdate();
                }
            }

            conn.commit(); // Transaction success! Push changes to disk.
            
            // 4. Wipe cart from session so user can start fresh
            session.removeAttribute("cart");
            session.removeAttribute("shippingAddress");
            session.removeAttribute("shippingPhone");

            // Save final metrics to request so the success screen can access them
            request.setAttribute("confirmedOrderId", generatedOrderId);
            request.setAttribute("finalEcoScore", averageEcoScore);
            
            request.getRequestDispatcher("/WEB-INF/pages/success.jsp").forward(request, response);

        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { e.addSuppressed(ex); }
            }
            response.sendRedirect(request.getContextPath() + "/checkout?error=Payment system fault: " + e.getMessage());
        } finally {
            if (conn != null) {
                try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        }
    }
}