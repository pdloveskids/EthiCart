<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EthiCart - Order Review</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav class="main-nav">
        <div class="nav-logo">EthiCart 🌱</div>
        <div class="nav-actions">
            <a href="${pageContext.request.contextPath}/cart" style="text-decoration: none; font-weight: 600; color: var(--primary-color);">← Edit Basket</a>
        </div>
    </nav>

    <main class="dashboard-container">
        <h2>Review Your Sustainable Order</h2>
        <p style="color: #666666; margin-bottom: 30px;">Verify your details and item breakdown before proceeding to payment.</p>

        <c:if test="${not empty param.error}">
            <div class="alert alert-danger" style="margin-bottom: 20px; color: #c62828; background: #ffebee; padding: 12px; border-radius: 4px; font-weight: bold;">
                ⚠️ ${param.error}
            </div>
        </c:if>

        <div style="display: flex; gap: 30px; flex-wrap: wrap;">
            
            <div style="flex: 1.2; min-width: 300px; background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.05);">
                <h3 style="margin-top:0; color:#111111; border-bottom: 2px solid #eeeeee; padding-bottom: 10px;">Delivery Information</h3>
                
                <form action="${pageContext.request.contextPath}/checkout" method="POST" style="margin-top: 20px;">
                    <div style="margin-bottom: 20px;">
                        <label style="display: block; font-size: 13px; font-weight: 600; color: #444444; margin-bottom: 8px;">Full Shipping Address</label>
                        <textarea name="address" rows="4" style="width: 100%; padding: 12px; border: 1px solid #cccccc; border-radius: 6px; font-family: inherit; font-size: 14px;" placeholder="Enter your full street name, apartment number, and city codes..." required></textarea>
                    </div>

                    <div style="margin-bottom: 25px;">
                        <label style="display: block; font-size: 13px; font-weight: 600; color: #444444; margin-bottom: 8px;">Contact Phone Number</label>
                        <input type="text" name="phone" style="width: 100%; padding: 12px; border: 1px solid #cccccc; border-radius: 6px; font-size: 14px;" placeholder="e.g., +977 98XXXXXXXX" required>
                    </div>

                    <button type="submit" class="btn-search" style="width: 100%; background-color: #2e7d32; padding: 14px 0; font-size: 15px;">Continue to Payment Gateway →</button>
                </form>
            </div>

            <div style="flex: 1; min-width: 280px; background: #fafafa; padding: 25px; border-radius: 8px; border: 1px solid #eeeeee; height: fit-content;">
                <h3 style="margin-top: 0; color: #111111;">Order Invoice</h3>
                <hr style="border: 0; border-top: 1px solid #eeeeee; margin: 15px 0;">

                <div style="max-height: 200px; overflow-y: auto; margin-bottom: 20px;">
                    <c:forEach var="item" items="${checkoutItems}">
                        <div style="display: flex; justify-content: space-between; font-size: 14px; margin-bottom: 12px; color: #555555;">
                            <span>${item.name} <strong>(x${item.quantity})</strong></span>
                            <span style="font-weight: 600;">$${item.itemTotal}0</span>
                        </div>
                    </c:forEach>
                </div>

                <hr style="border: 0; border-top: 1px solid #eeeeee; margin: 15px 0;">
                
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px;">
                    <span style="font-size: 14px; color: #666666;">Basket EcoScore Rating:</span>
                    <span style="font-weight: 700; color: #2e7d32; background: #e8f5e9; padding: 2px 8px; border-radius: 4px;">${finalAverageEcoScore} / 100</span>
                </div>

                <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 20px; padding-top: 15px; border-top: 2px dashed #dddddd;">
                    <span style="font-size: 16px; font-weight: bold; color: #111111;">Total Amount:</span>
                    <span style="font-size: 22px; font-weight: 800; color: #111111;">$${subTotal}0</span>
                </div>
            </div>

        </div>
    </main>

</body>
</html>