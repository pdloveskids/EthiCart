package com.ethicart.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import com.ethicart.config.DBConnection;
import com.ethicart.model.User;

public class UserDao {

    // 1. AUTHENTICATION QUERY WITH BRUTE FORCE PROTECTION
    public User authenticateUser(String email, String password) throws SQLException {
        // 1. First, lookup the user by email to check their current lock status
        String checkQuery = "SELECT id, name, email, role, image_path, login_attempts, lock_time FROM users WHERE email = ?";
        String updateAttemptsQuery = "UPDATE users SET login_attempts = login_attempts + 1 WHERE email = ?";
        String lockAccountQuery = "UPDATE users SET lock_time = DATE_ADD(NOW(), INTERVAL 15 MINUTE) WHERE email = ?";
        String resetAttemptsQuery = "UPDATE users SET login_attempts = 0, lock_time = NULL WHERE email = ?";
        String verifyPasswordQuery = "SELECT * FROM users WHERE email = ? AND password = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement checkStmt = conn.prepareStatement(checkQuery)) {
            
            checkStmt.setString(1, email);
            
            try (ResultSet rs = checkStmt.executeQuery()) {
                if (rs.next()) {
                    int id = rs.getInt("id");
                    int attempts = rs.getInt("login_attempts");
                    java.sql.Timestamp lockTime = rs.getTimestamp("lock_time");
                    
                    // 2. Is the account currently locked?
                    if (lockTime != null) {
                        long currentTime = System.currentTimeMillis();
                        if (lockTime.getTime() > currentTime) {
                            // Account is still strictly locked down
                            long minutesLeft = ((lockTime.getTime() - currentTime) / 1000) / 60;
                            throw new SQLException("This account is temporarily locked due to too many failed attempts. Try again in " + (minutesLeft + 1) + " minutes.");
                        } else {
                            // Lock timer expired! Clean slate for the user
                            try (PreparedStatement resetStmt = conn.prepareStatement(resetAttemptsQuery)) {
                                resetStmt.setString(1, email);
                                resetStmt.executeUpdate();
                            }
                            attempts = 0; // Reset local tracking variable
                        }
                    }

                    // 3. Verify credentials against database entries
                    try (PreparedStatement passwordStmt = conn.prepareStatement(verifyPasswordQuery)) {
                        passwordStmt.setString(1, email);
                        passwordStmt.setString(2, password);
                        
                        try (ResultSet passwordRs = passwordStmt.executeQuery()) {
                            if (passwordRs.next()) {
                                // SUCCESS! Clear out any previous bad attempt logs instantly
                                try (PreparedStatement resetStmt = conn.prepareStatement(resetAttemptsQuery)) {
                                    resetStmt.setString(1, email);
                                    resetStmt.executeUpdate();
                                }
                                
                                // Build and return the valid authenticated user object
                                User user = new User();
                                user.setId(passwordRs.getInt("id"));
                                user.setName(passwordRs.getString("name"));
                                user.setEmail(passwordRs.getString("email"));
                                user.setRole(passwordRs.getString("role"));
                                user.setImagePath(passwordRs.getString("image_path"));
                                return user;
                            } else {
                                // FAILURE: Wrong password entered
                                attempts++;
                                if (attempts >= 3) {
                                    // Hit threshold! Trigger lock duration update string query
                                    try (PreparedStatement lockStmt = conn.prepareStatement(lockAccountQuery)) {
                                        lockStmt.setString(1, email);
                                        lockStmt.executeUpdate();
                                    }
                                    throw new SQLException("Too many incorrect attempts. Your account has been locked for 15 minutes.");
                                } else {
                                    // Increment attempt count incrementer 
                                    try (PreparedStatement incrementStmt = conn.prepareStatement(updateAttemptsQuery)) {
                                        incrementStmt.setString(1, email);
                                        incrementStmt.executeUpdate();
                                    }
                                    throw new SQLException("Incorrect password. Attempt " + attempts + " of 3 before temporary lockout.");
                                }
                            }
                        }
                    }
                }
            }
        }
        return null; // Triggers normal "User not found" handling if email doesn't exist
    }

    // 2. REGISTRATION QUERY
    public boolean registerUser(User user) throws SQLException {
        String query = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, 'Member')";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, user.getName());
            stmt.setString(2, user.getEmail()); 
            stmt.setString(3, user.getPassword());
            
            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
        }
    }

    // 3. PASSWORD RECOVERY PHASE 1: Verify user identity by phone and email combined
    public boolean verifyUserByPhone(String email, String phone) throws SQLException {
        String query = "SELECT id FROM users WHERE email = ? AND phone = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, email);
            stmt.setString(2, phone);
            
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next(); // Returns true if a record matches both fields exactly
            }
        }
    }

    // 4. PASSWORD RECOVERY PHASE 2: Overwrite old credentials and clear lockout restrictions
    public boolean resetUserPassword(String email, String newPassword) throws SQLException {
        String query = "UPDATE users SET password = ?, login_attempts = 0, lock_time = NULL WHERE email = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, newPassword);
            stmt.setString(2, email);
            
            int rowsUpdated = stmt.executeUpdate();
            return rowsUpdated > 0;
        }
    }

    // NEW INTEGRATION: 5. PROFILE UPDATE QUERY (Handles empty/optional shipping strings gracefully)
    public boolean updateUserProfile(int userId, String name, String email, String phone, String address) throws SQLException {
        String query = "UPDATE users SET name = ?, email = ?, phone = ?, address = ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, name);
            stmt.setString(2, email);
            
            // If phone or address are empty strings (""), JDBC passes them down safely.
            // Since we set up our DB table to accept blanks, it saves cleanly without throwing errors!
            stmt.setString(3, phone);
            stmt.setString(4, address); 
            
            stmt.setInt(5, userId);
            
            int rowsUpdated = stmt.executeUpdate();
            return rowsUpdated > 0;
        }
    }
}