package com.ethicart.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.ethicart.config.DBConnection;
import com.ethicart.model.User;

@WebServlet("/member/profile")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 10,       // 10MB max file size
    maxRequestSize = 1024 * 1024 * 50     // 50MB total request size max
)
public class ProfileController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=Please log in to view your profile.");
            return;
        }

        request.getRequestDispatcher("/WEB-INF/pages/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        User userSession = (User) session.getAttribute("user");
        int userId = userSession.getId();

        String formType = request.getParameter("formType");
        
        if (formType == null && request.getPart("formType") != null) {
            formType = new String(request.getPart("formType").getInputStream().readAllBytes()).trim();
        }

        if ("updateInfo".equalsIgnoreCase(formType)) {
            String fullName = request.getPart("fullName") != null ? new String(request.getPart("fullName").getInputStream().readAllBytes(), "UTF-8").trim() : userSession.getName();
            String email = request.getPart("email") != null ? new String(request.getPart("email").getInputStream().readAllBytes(), "UTF-8").trim() : userSession.getEmail();
            
            // Extract phone input stream safely
            String phone = "";
            if (request.getPart("phone") != null) {
                phone = new String(request.getPart("phone").getInputStream().readAllBytes(), "UTF-8").trim();
            }
            
            // Extract address input stream safely
            String address = "";
            if (request.getPart("address") != null) {
                address = new String(request.getPart("address").getInputStream().readAllBytes(), "UTF-8").trim();
            }

            String savedImagePath = userSession.getImagePath(); 
            Part filePart = request.getPart("profilePic");
            
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = System.currentTimeMillis() + "_" + getFileName(filePart);
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdir();
                }
                
                filePart.write(uploadPath + File.separator + fileName);
                savedImagePath = "uploads/" + fileName; 
            }

            // Database processing block
            String query = "UPDATE users SET name = ?, email = ?, phone = ?, address = ?, image_path = ? WHERE id = ?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(query)) {
                
                stmt.setString(1, fullName);
                stmt.setString(2, email);
                
                // SAFETY CHECK: If string variables are empty, pass them down as an empty string text pattern safely
                stmt.setString(3, (phone.isEmpty() ? "" : phone));
                stmt.setString(4, (address.isEmpty() ? "" : address));
                
                stmt.setString(5, savedImagePath);
                stmt.setInt(6, userId);
                
                int rowsUpdated = stmt.executeUpdate();
                if (rowsUpdated > 0) {
                    userSession.setName(fullName);
                    userSession.setEmail(email);
                    userSession.setImagePath(savedImagePath);
                    
                    try { userSession.setPhone(phone); } catch(Exception e){}
                    try { userSession.setAddress(address); } catch(Exception e){}
                    
                    session.setAttribute("user", userSession);
                    
                    response.sendRedirect(request.getContextPath() + "/member/profile?success=Profile configurations updated successfully!");
                    return;
                }
            } catch (SQLException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/member/profile?error=Database mapping constraint violation: " + e.getMessage());
                return;
            }

        } else if ("updatePassword".equalsIgnoreCase(formType)) {
            String currentPassword = request.getParameter("currentPassword");
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");

            if (!newPassword.equals(confirmPassword)) {
                response.sendRedirect(request.getContextPath() + "/member/profile?error=New passwords do not match.");
                return;
            }

            String query = "UPDATE users SET password = ? WHERE id = ? AND password = ?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(query)) {
                
                stmt.setString(1, newPassword);
                stmt.setInt(2, userId);
                stmt.setString(3, currentPassword);
                
                int rowsUpdated = stmt.executeUpdate();
                if (rowsUpdated > 0) {
                    response.sendRedirect(request.getContextPath() + "/member/profile?success=Password updated successfully!");
                } else {
                    response.sendRedirect(request.getContextPath() + "/member/profile?error=Incorrect current password.");
                }
            } catch (SQLException e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/member/profile?error=Password mutation execution failure.");
            }
        }
    }

    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] tokens = contentDisp.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "profile.png";
    }
}