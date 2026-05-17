package com.ethicart.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class PasswordUtil {

    public static String hashPassword(String plainPassword) {
        try {
            // Set up the SHA-256 mathematical algorithm engine
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hashBytes = digest.digest(plainPassword.getBytes());
            
            // Convert the raw bytes into a readable hexadecimal string format
            StringBuilder hexString = new StringBuilder();
            for (byte b : hashBytes) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString(); // Returns the safe gibberish string
            
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Hashing algorithm configuration failure", e);
        }
    }
}