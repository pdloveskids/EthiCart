<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EthiCart - Our Mission</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav class="main-nav" style="display: flex; align-items: center; justify-content: space-between; padding: 10px 20px; background: #ffffff; border-bottom: 1px solid #eeeeee;">
        <div class="nav-logo" onclick="location.href='${pageContext.request.contextPath}/home'" style="cursor: pointer; font-size: 20px; font-weight: bold;">EthiCart 🌱</div>
        
        <div style="display: flex; gap: 25px; align-items: center; margin-right: auto; margin-left: 30px;">
            <a href="${pageContext.request.contextPath}/home" style="text-decoration: none; color: #555555; font-weight: 600; transition: color 0.2s;" onmouseover="this.style.color='#2e7d32'" onmouseout="this.style.color='#555555'">
                🛒 Catalog
            </a>
            <a href="${pageContext.request.contextPath}/about" style="text-decoration: none; color: #2e7d32; font-weight: 700;">
                ℹ️ About Us
            </a>
            <a href="${pageContext.request.contextPath}/contact" style="text-decoration: none; color: #555555; font-weight: 600; transition: color 0.2s;" onmouseover="this.style.color='#2e7d32'" onmouseout="this.style.color='#555555'">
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

    <main class="dashboard-container" style="max-width: 800px; margin: 40px auto; padding: 20px;">
        <div style="background: white; padding: 40px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.05);">
            <h1 style="color: #1b5e20; margin-top: 0;">Our Environmental Mission</h1>
            <p style="color: #666666; font-size: 16px; line-height: 1.6;">
                Welcome to EthiCart. We believe that everyday shopping choices shouldn't cost the Earth. Our platform is built to clear the fog of marketing buzzwords and give you verified, clear environmental data.
            </p>
            
            <hr style="border: 0; border-top: 1px solid #eeeeee; margin: 30px 0;">
            
            <h3 style="color: #333333;">How We Calculate the EcoScore</h3>
            <p style="color: #555555; line-height: 1.6;">
                Every item inside our dynamic catalog undergoes a thorough evaluation check. We study raw product sourcing, enterprise manufacturing transparency, and circular packaging lifecycles to produce an authentic score rated out of 100 points.
            </p>

            <div style="display: flex; gap: 20px; margin-top: 25px; flex-wrap: wrap;">
                <div style="flex: 1; background: #f1f8e9; padding: 20px; border-radius: 6px; border-left: 4px solid #2e7d32;">
                    <strong style="color: #33691e; display: block; margin-bottom: 5px;">Pure Transparency</strong>
                    <span style="font-size: 14px; color: #555555;">No greenwashing gimmicks. Just honest, clear metrics.</span>
                </div>
                <div style="flex: 1; background: #e3f2fd; padding: 20px; border-radius: 6px; border-left: 4px solid #0d47a1;">
                    <strong style="color: #0d47a1; display: block; margin-bottom: 5px;">Verified Credentials</strong>
                    <span style="font-size: 14px; color: #555555;">Every single item field is verified against real supply chain standards.</span>
                </div>
            </div>
        </div>
    </main>

</body>
</html>