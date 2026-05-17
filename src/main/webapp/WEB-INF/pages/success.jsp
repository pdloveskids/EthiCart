<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EthiCart - Transaction Complete</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav class="main-nav">
        <div class="nav-logo">EthiCart 🌱</div>
    </nav>

    <main class="dashboard-container" style="max-width: 600px; text-align: center; margin-top: 40px;">
        <div style="background: white; padding: 40px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.05);">
            <div style="font-size: 60px; margin-bottom: 15px;">🎉</div>
            <h2 style="color: #2e7d32; margin-bottom: 5px;">Order Placed Successfully!</h2>
            <p style="color: #666666; font-size: 15px;">Thank you for shopping mindfully and prioritizing ethical production metrics.</p>

            <div style="background: #f9fafb; border: 1px solid #eeeeee; padding: 20px; border-radius: 8px; margin: 30px 0; text-align: left;">
                <div style="display: flex; justify-content: space-between; margin-bottom: 12px; font-size: 14px;">
                    <span style="color: #777777;">System Order ID Reference:</span>
                    <strong style="color: #111111;">#00${requestScope.confirmedOrderId}</strong>
                </div>
                <div style="display: flex; justify-content: space-between; align-items: center; font-size: 14px;">
                    <span style="color: #777777;">Purchase Green Grade Score:</span>
                    <span style="background: #e8f5e9; color: #2e7d32; font-weight: bold; padding: 3px 8px; border-radius: 4px;">${requestScope.finalEcoScore} / 100</span>
                </div>
            </div>

            <c:choose>
                <c:when test="${requestScope.finalEcoScore >= 85}">
                    <p style="color: #33691e; font-weight: 600; font-size: 14px; margin-bottom: 30px;">🌍 Brilliant! Your transaction choice prevents high carbon usage indicators!</p>
                </c:when>
                <c:otherwise>
                    <p style="color: #e65100; font-weight: 600; font-size: 14px; margin-bottom: 30px;">🌿 Good start! Consider balancing future baskets with alternative high-score items.</p>
                </c:otherwise>
            </c:choose>

            <a href="${pageContext.request.contextPath}/home" class="btn-search" style="text-decoration: none; display: inline-block; padding: 12px 30px; background-color: var(--primary-color); color: white; border-radius: 6px; font-weight: 600;">Return to Product Directory</a>
        </div>
    </main>

</body>
</html>