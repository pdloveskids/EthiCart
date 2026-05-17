package com.ethicart.model;

import java.io.Serializable;

public class User implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private int id;
    private String username; // Acts as your email login matching your DB rules
    private String password;
    private String address;
    private String name;
    private String phone;    // Added missing private property field
    private String role;
    private String email;  
    private String imagePath;

    // Zero-argument constructor
    public User() {}

    // Overloaded constructor for initialization (Updated to include phone fields)
    public User(int id, String username, String password, String name, String phone, String role) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.name = name;
        this.phone = phone;
        this.role = role;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    // ✉️ EMAIL INTERACTION COMPATIBILITY STUBS FOR PROFILE CONTROLLER
    // Maps your controller's email demands straight to your DB username property
    public String getEmail() { return username; }
    public void setEmail(String email) { this.username = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    // 📱 PHONE GETTER & SETTER SYSTEM
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    
    public String getAddress() {
        return address;
    }
    public void setAddress(String address) {
        this.address = address;
    }
    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
}