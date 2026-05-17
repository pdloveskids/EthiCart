<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EthiCart - Connect with Us</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav class="main-nav" style="display: flex; align-items: center; justify-content: space-between; padding: 10px 20px; background: #ffffff; border-bottom: 1px solid #eeeeee;">
        <div class="nav-logo" onclick="location.href='${pageContext.request.contextPath}/home'" style="cursor: pointer; font-size: 20px; font-weight: bold;">EthiCart 🌱</div>
        
        <div style="display: flex; gap: 25px; align-items: center; margin-right: auto; margin-left: 30px;">
            <a href="${pageContext.request.contextPath}/home" style="text-decoration: none; color: #555555; font-weight: 600; transition: color 0.2s;" onmouseover="this.style.color='#2e7d32'" onmouseout="this.style.color='#555555'">
                🛒 Catalog
            </a>
            <a href="${pageContext.request.contextPath}/about" style="text-decoration: none; color: #555555; font-weight: 600; transition: color 0.2s;" onmouseover="this.style.color='#2e7d32'" onmouseout="this.style.color='#555555'">
                ℹ️ About Us
            </a>
            <a href="${pageContext.request.contextPath}/contact" style="text-decoration: none; color: #2e7d32; font-weight: 700;">
                📞 Contact Us
            </a>
        </div>
        
        <div class="nav-actions" style="display: flex; align-items: center; gap: 15px;">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a href="${pageContext.request.contextPath}/cart" style="color: #2e7d32; text-decoration: none; font-weight: 700;">
                        🛒 Basket (${sessionScope.cart != null ? sessionScope.cart.size() : 0})
                    </a>
                    <c:if test="${sessionScope.user.role eq 'Admin'}">
                        <a href="${pageContext.request.contextPath}/home?view=adminPanel" style="background: #0d47a1; color: white; padding: 8px 14px; border-radius: 4px; text-decoration: none; font-weight: bold;">🛡️ Control Panel</a>
                    </c:if>
                    <span class="user-badge" style="background: #f5f5f5; padding: 5px 10px; border-radius: 4px; font-weight: 600;">${sessionScope.user.name}</span>
                    <a class="btn-logout" href="${pageContext.request.contextPath}/logout" style="text-decoration: none; color: #c62828; font-weight: 600;">Log Out</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" style="text-decoration: none; font-weight: bold; color: #2e7d32;">Sign In</a>
                    <a href="${pageContext.request.contextPath}/register" style="text-decoration: none; background: #2e7d32; padding: 8px 16px; border-radius: 4px; color: white; font-weight: bold;">Join EthiCart</a>
                </c:otherwise>
            </c:choose>
        </div>
    </nav>

    <main class="dashboard-container" style="max-width: 900px; margin: 40px auto; padding: 20px;">
        <div style="display: flex; gap: 30px; flex-wrap: wrap;">
            
            <div style="flex: 1.2; min-width: 300px; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.05);">
                <h3 style="margin-top:0; color: #333333;">Send an Inquiry</h3>
                <form action="#" method="POST" onsubmit="alert('Message logged! Our operations desk will connect shortly.'); return false;" style="margin-top: 15px;">
                    <div style="margin-bottom: 12px;">
                        <label style="display:block; font-size:12px; font-weight:600; margin-bottom:4px; color:#555;">Full Name</label>
                        <input type="text" style="width:100%; padding:10px; border:1px solid #ddd; border-radius:4px;" required>
                    </div>
                    <div style="margin-bottom: 12px;">
                        <label style="display:block; font-size:12px; font-weight:600; margin-bottom:4px; color:#555;">Email Address</label>
                        <input type="email" style="width:100%; padding:10px; border:1px solid #ddd; border-radius:4px;" required>
                    </div>
                    <div style="margin-bottom: 15px;">
                        <label style="display:block; font-size:12px; font-weight:600; margin-bottom:4px; color:#555;">Message Content</label>
                        <textarea rows="4" style="width:100%; padding:10px; border:1px solid #ddd; border-radius:4px; font-family:inherit;" placeholder="How can our compliance team help you today?" required></textarea>
                    </div>
                    <button type="submit" class="btn-search" style="width:100%; background:#2e7d32;">Submit Form Request</button>
                </form>
            </div>

            <div style="flex: 0.8; min-width: 250px; background: #fafafa; padding: 30px; border-radius: 8px; border: 1px solid #eeeeee; height: fit-content;">
                <h3 style="margin-top:0; color: #333333;">Operations Center</h3>
                <p style="color:#666666; font-size:14px; line-height:1.5;">Have a product or sourcing credential you want our team to review? Drop us a line directly.</p>
                
                <div style="margin-top: 20px; font-size: 14px; color: #444444;">
                    <p><strong>📧 Corporate Link:</strong> support@ethicart.org</p>
                    <p><strong>📞 Hotline Desk:</strong> +1 (555) 019-2831</p>
                    <p><strong>🕒 Availability Hours:</strong> Mon - Fri, 9 AM - 5 PM</p>
                </div>
            </div>

        </div>
    </main>

</body>
</html>