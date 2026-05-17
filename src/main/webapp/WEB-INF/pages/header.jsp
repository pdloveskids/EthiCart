<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<nav class="main-nav" style="display: flex; align-items: center; justify-content: space-between; padding: 10px 20px; background: #ffffff; border-bottom: 1px solid #eeeeee;">
    
    <div class="nav-logo" onclick="location.href='${pageContext.request.contextPath}/home'" style="cursor: pointer; font-size: 20px; font-weight: bold;">EthiCart 🌱</div>
    
    <div style="display: flex; gap: 25px; align-items: center; margin-right: auto; margin-left: 30px;">
        <a href="${pageContext.request.contextPath}/home" style="text-decoration: none; color: #555555; font-weight: 600; transition: color 0.2s;" onmouseover="this.style.color='#2e7d32'" onmouseout="this.style.color='#555555'">
            🛒 Catalog
        </a>
        <a href="${pageContext.request.contextPath}/about" style="text-decoration: none; color: #555555; font-weight: 600; transition: color 0.2s;" onmouseover="this.style.color='#2e7d32'" onmouseout="this.style.color='#555555'">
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
                
                <a href="${pageContext.request.contextPath}/member/profile" style="text-decoration: none; color: #555555; font-weight: 600; transition: color 0.2s;" onmouseover="this.style.color='#2e7d32'" onmouseout="this.style.color='#555555'">
                    👤 My Profile
                </a>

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