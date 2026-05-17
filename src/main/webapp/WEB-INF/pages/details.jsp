<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EthiCart - ${item.product_name} Profile</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .details-layout-box {
            display: flex;
            gap: 40px;
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            margin-top: 20px;
            flex-wrap: wrap;
        }
        .details-media-pane {
            flex: 1.2;
            min-width: 300px;
            text-align: center;
            background: #fafafa;
            padding: 20px;
            border-radius: 8px;
            border: 1px solid #eeeeee;
        }
        .details-info-pane {
            flex: 1.8;
            min-width: 320px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .big-eco-badge {
            display: inline-block;
            background: #e8f5e9;
            color: #2e7d32;
            padding: 8px 16px;
            border-radius: 6px;
            font-weight: bold;
            font-size: 16px;
            margin-bottom: 15px;
        }
        .btn-return-gallery {
            text-decoration: none;
            color: #666666;
            font-weight: 600;
            font-size: 14px;
            display: inline-block;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

    <nav class="main-nav">
        <div class="nav-logo" onclick="location.href='${pageContext.request.contextPath}/home'" style="cursor:pointer;">EthiCart 🌱</div>
        <div style="display: flex; gap: 20px;"><a href="${pageContext.request.contextPath}/home" style="text-decoration:none; color:#333; font-weight:600;">Catalog</a></div>
        <div class="nav-actions">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a href="${pageContext.request.contextPath}/cart" style="color: #2e7d32; text-decoration: none; font-weight: 700; margin-right: 15px;">🛒 Basket</a>
                    <span class="user-badge">${sessionScope.user.name}</span>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" style="text-decoration: none; font-weight: bold; color: var(--primary-color);">Sign In</a>
                </c:otherwise>
            </c:choose>
        </div>
    </nav>

    <main class="dashboard-container">
        
        <a href="${pageContext.request.contextPath}/home" class="btn-return-gallery">← Return to Global Catalog</a>

        <div class="details-layout-box">
            
            <div class="details-media-pane">
                <img src="${pageContext.request.contextPath}/${not empty item.image_path ? item.image_path : 'default-product.png'}" 
                     alt="${item.product_name}" style="max-width: 100%; max-height: 400px; object-fit: contain; border-radius: 6px;">
            </div>

            <div class="details-info-pane">
                <div>
                    <span style="text-transform: uppercase; font-size: 12px; font-weight: 800; color: #888888; letter-spacing: 1px;">
                        ${item.brand} Enterprise
                    </span>
                    <h1 style="font-size: 30px; margin: 5px 0 15px 0; color: #111111;">${item.product_name}</h1>
                    
                    <div style="display: flex; gap: 15px; flex-wrap: wrap;">
                        <span class="big-eco-badge">🌱 Sustainability EcoScore: ${item.sustainability_score} / 100</span>
                        <span style="display: inline-block; background: #e3f2fd; color: #0d47a1; padding: 8px 16px; border-radius: 6px; font-weight: bold; font-size: 16px; h-max: fit-content;">
                            🛡️ ${item.ethical_status}
                        </span>
                    </div>

                    <div style="margin: 25px 0; border-top: 1px solid #eee; padding-top: 20px;">
                        <h4 style="margin: 0 0 10px 0; color: #333; font-size: 15px;">Verified Sourcing Credentials</h4>
                        <p style="line-height: 1.6; color: #555555; margin: 0; font-size: 15px;">${item.description}</p>
                    </div>
                </div>

                <div style="background: #fcfcfc; border: 1px solid #eeeeee; padding: 25px; border-radius: 8px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 20px;">
                    <div>
                        <span style="font-size: 13px; color: #666666; display: block; margin-bottom: 2px;">Retail Market Valuation</span>
                        <span style="font-size: 28px; font-weight: 800; color: #111111;">$${item.price}</span>
                    </div>

                    <form action="${pageContext.request.contextPath}/cart" method="POST" style="margin: 0; min-width: 200px;">
                        <input type="hidden" name="productId" value="${item.id}">
                        <button type="submit" class="btn-search" style="width: 100%; background-color: #2e7d32; border: none; padding: 14px; border-radius: 6px; color: white; font-size: 15px; font-weight: bold; cursor: pointer;">
                            🌱 Add to Eco-Cart Basket
                        </button>
                    </form>
                </div>

            </div>
        </div>

    </main>

</body>
</html>