<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Results - EthiCart</title>
</head>
<body style="background-color: #f9f9f9; font-family: system-ui, sans-serif; margin: 0; padding: 0;">

    <jsp:include page="header.jsp" />

    <main style="max-width: 1200px; margin: 40px auto; padding: 0 20px; box-sizing: border-box;">
        <h1 style="color: #1b5e20;">🔍 Search Results for: <span style="color:#475569;">"${searchedTerm}"</span></h1>
        
        <c:if test="${not empty errorMessage}">
            <div style="background: #ffebee; color: #c62828; padding: 12px; border-radius: 6px; margin-bottom: 20px;">${errorMessage}</div>
        </c:if>

        <c:choose>
            <c:when test="${not empty resultsList}">
                <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 20px; margin-top: 30px;">
                    <c:forEach var="item" items="${resultsList}">
                        
                        <div style="background: white; border: 1px solid #e2e8f0; border-radius: 8px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.02); display: flex; flex-direction: column; justify-content: space-between; transition: transform 0.2s, box-shadow 0.2s;"
                             onmouseover="this.style.transform='translateY(-4px)'; this.style.boxShadow='0 6px 20px rgba(0,0,0,0.05)';" 
                             onmouseout="this.style.transform='translateY(0)'; this.style.boxShadow='0 2px 5px rgba(0,0,0,0.02)';">
                            
                            <a href="${pageContext.request.contextPath}/home?id=${item.id}" style="text-decoration: none; color: inherit; display: block; flex-grow: 1; margin-bottom: 15px;">
                                <img src="${pageContext.request.contextPath}/${item.imagePath}" alt="${item.productName}" style="width: 100%; height: 180px; object-fit: contain; margin-bottom: 15px;">
                                
                                <h3 style="margin: 0 0 5px 0; color: #1e293b; font-size: 16px; font-weight: 700;">${item.productName}</h3>
                                <p style="margin: 0 0 10px 0; color: #64748b; font-size: 13px;">Brand: ${item.brand}</p>
                                
                                <div style="display: flex; justify-content: space-between; align-items: center;">
                                    <span style="font-weight: 700; color: #1e293b; font-size: 18px;">$${item.price}</span>
                                    <span style="background: #e8f5e9; color: #2e7d32; padding: 4px 8px; border-radius: 4px; font-size: 11px; font-weight: bold; text-transform: uppercase; letter-spacing: 0.5px;">🌱 Eco: ${item.sustainabilityScore}</span>
                                </div>
                            </a>
                            
                            <form action="${pageContext.request.contextPath}/cart" method="POST" style="margin: 0; padding: 0; display: block; width: 100%;">
                                <input type="hidden" name="productId" value="${item.id}">
                                <input type="hidden" name="quantity" value="1">
                                
                                <button type="submit" style="width: 100%; background: #2e7d32; color: white; border: none; padding: 11px; border-radius: 6px; font-weight: 700; cursor: pointer; font-size: 13px; display: flex; align-items: center; justify-content: center; gap: 8px; transition: background 0.15s;"
                                        onmouseover="this.style.background='#1b5e20'" 
                                        onmouseout="this.style.background='#2e7d32'">
                                    🛒 Add to Cart
                                </button>
                            </form>
                            
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div style="background: white; border: 1px solid #e2e8f0; border-radius: 8px; padding: 40px; text-align: center; margin-top: 30px;">
                    <p style="color: #64748b; font-size: 16px; margin: 0;">No sustainable items match your query. Try searching for something else!</p>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <jsp:include page="footer.jsp" />

</body>
</html>