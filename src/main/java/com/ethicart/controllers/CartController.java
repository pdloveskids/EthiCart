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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.ethicart.config.DBConnection;

@WebServlet("/cart")
public class CartController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(true);
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        
        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart);
        }

        List<Map<String, Object>> cartItemsList = new ArrayList<>();
        double cartSubtotal = 0.0;

        if (!cart.isEmpty()) {
            try (Connection conn = DBConnection.getConnection()) {
                // Build a dynamic select query matching all ids currently in the cart map
                StringBuilder sb = new StringBuilder("SELECT * FROM products WHERE id IN (");
                int index = 0;
                for (Integer id : cart.keySet()) {
                    sb.append(id);
                    if (index < cart.size() - 1) sb.append(",");
                    index++;
                }
                sb.append(")");

                try (PreparedStatement stmt = conn.prepareStatement(sb.toString());
                     ResultSet rs = stmt.executeQuery()) {
                    
                    while (rs.next()) {
                        int id = rs.getInt("id");
                        int quantity = cart.get(id);
                        double price = rs.getDouble("price");
                        double lineTotal = price * quantity;
                        
                        cartSubtotal += lineTotal;

                        Map<String, Object> item = new HashMap<>();
                        item.put("id", id);
                        item.put("product_name", rs.getString("product_name"));
                        item.put("brand", rs.getString("brand"));
                        item.put("price", price);
                        item.put("image_path", rs.getString("image_path"));
                        item.put("ethical_status", rs.getString("ethical_status"));
                        item.put("quantity", quantity);
                        item.put("lineTotal", lineTotal); // Bind line totals explicitly
                        
                        cartItemsList.add(item);
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // Bind data attributes directly down to the JSP layout framework context
        request.setAttribute("cartItems", cartItemsList);
        request.setAttribute("subtotal", cartSubtotal);
        request.setAttribute("delivery", cartSubtotal > 0 ? 5.00 : 0.00); // Standard flat shipping rule
        request.setAttribute("grandTotal", cartSubtotal > 0 ? (cartSubtotal + 5.00) : 0.00);

        request.getRequestDispatcher("/WEB-INF/pages/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        // SMARTER CHECK: Default to "add" if action is missing but productId is present!
        if (action == null && request.getParameter("productId") != null) {
            action = "add";
        }
        
        if ("add".equalsIgnoreCase(action)) {
            handleAddToCart(request, response);
        } else if ("updateQuantity".equalsIgnoreCase(action)) {
            handleUpdateCartQuantity(request, response);
        } else if ("remove".equalsIgnoreCase(action)) {
            handleRemoveFromCart(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/cart?error=Unsupported operation constraint.");
        }
    }
    private void handleAddToCart(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            HttpSession session = request.getSession(true);
            
            @SuppressWarnings("unchecked")
            Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
            if (cart == null) {
                cart = new HashMap<>();
                session.setAttribute("cart", cart);
            }

            cart.put(productId, cart.getOrDefault(productId, 0) + 1);
            response.sendRedirect(request.getContextPath() + "/cart?success=Product compiled into basket.");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/home?error=Addition failure: " + e.getMessage());
        }
    }

    @SuppressWarnings("unchecked")
    private void handleUpdateCartQuantity(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            HttpSession session = request.getSession(false);
            if (session != null) {
                Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
                if (cart != null && cart.containsKey(productId)) {
                    if (quantity <= 0) {
                        cart.remove(productId); // Auto drop if drops below bounds
                    } else {
                        cart.put(productId, quantity);
                    }
                    response.sendRedirect(request.getContextPath() + "/cart?success=Quantities refactored successfully.");
                    return;
                }
            }
            response.sendRedirect(request.getContextPath() + "/cart?error=Adjustment context abandoned.");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/cart?error=Processing fault: " + e.getMessage());
        }
    }

    @SuppressWarnings("unchecked")
    private void handleRemoveFromCart(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            HttpSession session = request.getSession(false);
            if (session != null) {
                Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
                if (cart != null) {
                    cart.remove(productId);
                }
            }
            response.sendRedirect(request.getContextPath() + "/cart?success=Product dropped from tracking.");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/cart?error=Removal operational fault.");
        }
    }
}