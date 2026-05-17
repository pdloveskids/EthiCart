<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Home | EthiCart</title>
</head>
<body style="background-color: #f9f9f9; font-family: system-ui, sans-serif; margin: 0; padding: 0;">

    <jsp:include page="header.jsp" />

    <div style="max-width: 1200px; margin: 30px auto; padding: 0 20px;">
        <div style="background-color: #c8e6c9; padding: 50px; border-radius: 12px; text-align: center; position: relative;">
            <h1 style="color: #1b5e20; font-size: 36px; font-weight: 800; margin: 0 0 10px 0;">Shop Consciously, Live Sustainably</h1>
            <p style="color: #2e7d32; font-size: 16px; margin: 0 0 30px 0;">Search products with authentic, supply-chain verified EcoScores.</p>
            
            <form action="${pageContext.request.contextPath}/search" method="GET" style="display: flex; max-width: 600px; margin: 0 auto; gap: 10px;">
                <input type="text" name="query" placeholder="Search brands, clothes, eco-essentials..." style="flex: 1; padding: 15px 20px; border: 1px solid #a5d6a7; border-radius: 8px; font-size: 15px; outline: none;">
                <button type="submit" style="background-color: #2e7d32; color: white; border: none; padding: 0 30px; border-radius: 8px; font-weight: bold; font-size: 15px; cursor: pointer;">Search</button>
            </form>
        </div>
    </div>

    <main style="max-width: 1200px; margin: 0 auto; padding: 20px; box-sizing: border-box;">
        
        <div style="margin-bottom: 50px;">
            <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 25px;">
                <h2 style="color: #1e293b; font-size: 24px; font-weight: 700; margin: 0;">✨ New Arrivals</h2>
                <span style="background-color: #2e7d32; color: white; font-size: 11px; font-weight: 700; padding: 3px 8px; border-radius: 4px; text-transform: uppercase;">Fresh Track</span>
            </div>

            <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 25px;">
                
                <%-- Limit loop to top 3 items --%>
                <c:forEach var="prod" items="${not empty requestScope.products ? requestScope.products : sessionScope.products}" end="2">
                    <div style="background: white; border-radius: 8px; border: 1px solid #e2e8f0; overflow: hidden; display: flex; flex-direction: column; justify-content: space-between; min-height: 380px;">
                        
                        <a href="${pageContext.request.contextPath}/product/details?id=${prod.id}" style="text-decoration: none; display: block;">
                            <div style="background: #f8fafc; height: 200px; display: flex; align-items: center; justify-content: center; padding: 15px; position: relative;">
                                <img src="${pageContext.request.contextPath}/${prod.image_path}" alt="${prod.product_name}" style="max-height: 100%; max-width: 100%; object-fit: contain;">
                                <span style="position: absolute; top: 10px; left: 10px; background: #e8f5e9; color: #2e7d32; padding: 4px 8px; border-radius: 4px; font-size: 11px; font-weight: bold;">
                                    🌱 Score: ${prod.sustainability_score}
                                </span>
                            </div>
                        </a>

                        <div style="padding: 20px; flex-grow: 1; display: flex; flex-direction: column; justify-content: space-between;">
                            <div>
                                <span style="color: #94a3b8; font-size: 11px; font-weight: 700; text-transform: uppercase;">${prod.brand}</span>
                                <a href="${pageContext.request.contextPath}/product/details?id=${prod.id}" style="text-decoration: none; display: block;">
                                    <h3 style="color: #1e293b; font-size: 16px; margin: 5px 0 8px 0; font-weight: 700;">${prod.product_name}</h3>
                                </a>
                                <p style="color: #0d47a1; font-size: 12px; font-weight: 600; margin: 0 0 15px 0;">🛡️ Compliance: ${prod.ethical_status}</p>
                            </div>

                            <div style="display: flex; align-items: center; justify-content: space-between; border-top: 1px solid #f1f5f9; padding-top: 15px;">
                                <span style="font-size: 20px; font-weight: 800; color: #334155;">$${prod.price}</span>
                                
                                <form action="${pageContext.request.contextPath}/cart" method="POST" style="margin: 0;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="${prod.id}">
                                    <button type="submit" style="background-color: #2e7d32; color: white; border: none; padding: 8px 16px; border-radius: 6px; font-size: 13px; font-weight: 700; cursor: pointer; font-family: system-ui, sans-serif;">
                                        Add To Basket
                                    </button>
                                </form>
                            </div>
                        </div>

                    </div>
                </c:forEach>

            </div>

            <%-- Fallback Check Display Notice --%>
            <c:if test="${empty requestScope.products && empty sessionScope.products}">
                <p style="color: #64748b; font-style: italic; margin: 0; font-size: 14px;">No new additions found inside this rotation block.</p>
            </c:if>
        </div>

        <div style="margin-top: 40px;">
            <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 25px;">
                <h2 style="color: #1e293b; font-size: 24px; font-weight: 700; margin: 0;">🌿 Explore Full Sustainable Directory</h2>
            </div>
            
            <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 25px;">
                
                <c:forEach var="prod" items="${not empty requestScope.products ? requestScope.products : sessionScope.products}" begin="3">
                    <div style="background: white; border-radius: 8px; border: 1px solid #e2e8f0; overflow: hidden; display: flex; flex-direction: column; justify-content: space-between; min-height: 380px;">
                        
                        <a href="${pageContext.request.contextPath}/product/details?id=${prod.id}" style="text-decoration: none; display: block;">
                            <div style="background: #f8fafc; height: 200px; display: flex; align-items: center; justify-content: center; padding: 15px; position: relative;">
                                <img src="${pageContext.request.contextPath}/${prod.image_path}" alt="${prod.product_name}" style="max-height: 100%; max-width: 100%; object-fit: contain;">
                                <span style="position: absolute; top: 10px; left: 10px; background: #e8f5e9; color: #2e7d32; padding: 4px 8px; border-radius: 4px; font-size: 11px; font-weight: bold;">
                                    🌱 Score: ${prod.sustainability_score}
                                </span>
                            </div>
                        </a>

                        <div style="padding: 20px; flex-grow: 1; display: flex; flex-direction: column; justify-content: space-between;">
                            <div>
                                <span style="color: #94a3b8; font-size: 11px; font-weight: 700; text-transform: uppercase;">${prod.brand}</span>
                                <a href="${pageContext.request.contextPath}/product/details?id=${prod.id}" style="text-decoration: none; display: block;">
                                    <h3 style="color: #1e293b; font-size: 16px; margin: 5px 0 8px 0; font-weight: 700;">${prod.product_name}</h3>
                                </a>
                                <p style="color: #0d47a1; font-size: 12px; font-weight: 600; margin: 0 0 15px 0;">🛡️ Compliance: ${prod.ethical_status}</p>
                            </div>

                            <div style="display: flex; align-items: center; justify-content: space-between; border-top: 1px solid #f1f5f9; padding-top: 15px;">
                                <span style="font-size: 20px; font-weight: 800; color: #334155;">$${prod.price}</span>
                                
                                <form action="${pageContext.request.contextPath}/cart" method="POST" style="margin: 0;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="${prod.id}">
                                    <button type="submit" style="background-color: #2e7d32; color: white; border: none; padding: 8px 16px; border-radius: 6px; font-size: 13px; font-weight: 700; cursor: pointer; font-family: system-ui, sans-serif;">
                                        Add To Basket
                                    </button>
                                </form>
                            </div>
                        </div>

                    </div>
                </c:forEach>

            </div>
        </div>

    </main>

    <jsp:include page="footer.jsp" />

</body>
</html>