package com.ethicart.model;

public class Product {
    private int id;
    private String productName;
    private String brand;
    private int sustainabilityScore;
    private String ethicalStatus;
    private double price;
    private String imagePath;
    private String description; // Added description since your admin panel/search queries use it!

    // 1. NEW: Default No-Argument Constructor (Crucial for "new Product()")
    public Product() {
    }

    // Your Original Custom Constructor (Kept perfectly intact!)
    public Product(int id, String productName, String brand, int sustainabilityScore, String ethicalStatus) {
        this.id = id;
        this.productName = productName;
        this.brand = brand;
        this.sustainabilityScore = sustainabilityScore;
        this.ethicalStatus = ethicalStatus;
    }

    // 2. COMPLETE Getters and Setters Mapping Block
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    // Note: This matches camelCase 'productName'. Your controller should call setProductName()
    public String getProductName() { return productName; }
    public void setProductName(String productName) { this.productName = productName; }

    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }

    public int getSustainabilityScore() { return sustainabilityScore; }
    public void setSustainabilityScore(int sustainabilityScore) { this.sustainabilityScore = sustainabilityScore; }

    public String getEthicalStatus() { return ethicalStatus; }
    public void setEthicalStatus(String ethicalStatus) { this.ethicalStatus = ethicalStatus; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}