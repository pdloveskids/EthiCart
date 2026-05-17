<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Basket - EthiCart</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body style="background-color: #fcfcfc; font-family: system-ui, -apple-system, sans-serif; margin: 0; padding: 0;">

    <jsp:include page="header.jsp" />

    <main style="width: 100%; max-width: 100%; padding: 40px 50px; box-sizing: border-box;">
        <h1 style="color: #1b5e20; font-size: 28px; margin-bottom: 30px; font-weight: 800;">🛒 Your Eco-Conscious Basket</h1>

        <c:if test="${not empty param.success}">
            <div style="background: #e8f5e9; color: #2e7d32; padding: 12px 20px; border-radius: 6px; margin-bottom: 25px; font-weight: 600;">✨ ${param.success}</div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div style="background: #ffebee; color: #c62828; padding: 12px 20px; border-radius: 6px; margin-bottom: 25px; font-weight: 600;">⚠️ ${param.error}</div>
        </c:if>

        <c:choose>
            <c:when test="${not empty cartItems}">
                <div style="display: flex; gap: 40px; flex-wrap: wrap; width: 100%;">
                    
                    <div style="flex: 2; min-width: 600px;">
                        <table style="width: 100%; border-collapse: collapse; background: white; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.03); overflow: hidden; border: 1px solid #eee;">
                            <thead>
                                <tr style="background: #f5f5f5; text-align: left; color: #555555; font-size: 14px; text-transform: uppercase;">
                                    <th style="padding: 15px 20px;">Product Details</th>
                                    <th style="padding: 15px;">Price</th>
                                    <th style="padding: 15px; text-align: center;">Quantity</th>
                                    <th style="padding: 15px; text-align: right;">Total Price</th>
                                    <th style="padding: 15px; text-align: center;">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="item" items="${cartItems}">
                                    <tr style="border-bottom: 1px solid #f0f0f0; transition: background 0.1s;" onmouseover="this.style.background='#fafafa'" onmouseout="this.style.background='transparent'">
                                        <td style="padding: 20px; display: flex; align-items: center; gap: 15px;">
                                            <div style="width: 70px; height: 70px; background: #fafafa; border-radius: 6px; padding: 5px; display: flex; align-items: center; justify-content: center; border: 1px solid #eee;">
                                                <img src="${pageContext.request.contextPath}/${not empty item.image_path ? item.image_path : 'default-product.png'}" 
                                                     alt="Product" style="max-height: 100%; max-width: 100%; object-fit: contain;">
                                            </div>
                                            <div>
                                                <span style="font-size: 11px; text-transform: uppercase; color: #888; font-weight: bold;">${item.brand}</span>
                                                <h3 style="margin: 2px 0 5px 0; font-size: 16px; color: #333;">${item.product_name}</h3>
                                                <span style="font-size: 11px; background: #e3f2fd; color: #0d47a1; padding: 2px 6px; border-radius: 4px; font-weight: 600;">${item.ethical_status}</span>
                                            </div>
                                        </td>
                                        
                                        <td style="padding: 15px; font-size: 16px; font-weight: 600; color: #444;">
                                            $<fmt:formatNumber value="${item.price}" minFractionDigits="2" maxFractionDigits="2" />
                                        </td>
                                        
                                        <td style="padding: 15px; vertical-align: middle;">
                                            <div style="display: flex; align-items: center; justify-content: center; gap: 5px;">
                                                
                                                <form action="${pageContext.request.contextPath}/cart?action=updateQuantity" method="POST" style="margin: 0;">
                                                    <input type="hidden" name="productId" value="${item.id}">
                                                    <input type="hidden" name="quantity" value="${item.quantity - 1}">
                                                    <button type="submit" style="background: #f5f5f5; border: 1px solid #ccc; color: #333; width: 28px; height: 30px; border-radius: 4px; font-weight: bold; cursor: pointer;">-</button>
                                                </form>

                                                <form action="${pageContext.request.contextPath}/cart?action=updateQuantity" method="POST" style="margin: 0;" id="form-qty-${item.id}">
                                                    <input type="hidden" name="productId" value="${item.id}">
                                                    <input type="number" name="quantity" value="${item.quantity}" min="1" max="99" 
                                                           onchange="document.getElementById('form-qty-${item.id}').submit();"
                                                           style="width: 45px; height: 26px; text-align: center; border: 1px solid #ccc; border-radius: 4px; font-weight: 700; font-size: 14px;">
                                                </form>

                                                <form action="${pageContext.request.contextPath}/cart?action=updateQuantity" method="POST" style="margin: 0;">
                                                    <input type="hidden" name="productId" value="${item.id}">
                                                    <input type="hidden" name="quantity" value="${item.quantity + 1}">
                                                    <button type="submit" style="background: #e8f5e9; border: 1px solid #a5d6a7; color: #2e7d32; width: 28px; height: 30px; border-radius: 4px; font-weight: bold; cursor: pointer;">+</button>
                                                </form>
                                            </div>
                                        </td>
                                        
                                        <td style="padding: 15px; text-align: right; font-size: 16px; font-weight: 700; color: #222;">
                                            $<fmt:formatNumber value="${item.lineTotal}" minFractionDigits="2" maxFractionDigits="2" />
                                        </td>
                                        
                                        <td style="padding: 15px; text-align: center;">
                                            <form action="${pageContext.request.contextPath}/cart?action=remove" method="POST" style="margin: 0;">
                                                <input type="hidden" name="productId" value="${item.id}">
                                                <button type="submit" style="background: transparent; border: none; color: #c62828; font-weight: 600; cursor: pointer; font-size: 13px; text-decoration: underline;">Remove</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <div style="flex: 1; min-width: 320px;">
                        <div style="background: white; padding: 30px; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.03); border: 1px solid #eee; position: sticky; top: 20px;">
                            <h2 style="margin: 0 0 20px 0; font-size: 20px; color: #333; border-bottom: 2px solid #f5f5f5; padding-bottom: 12px;">Order Summary</h2>
                            
                            <div style="display: flex; justify-content: space-between; margin-bottom: 12px; color: #666; font-size: 15px;">
                                <span>Cart Subtotal</span>
                                <span style="font-weight: 600; color: #333;">$<fmt:formatNumber value="${subtotal}" minFractionDigits="2" maxFractionDigits="2" /></span>
                            </div>
                            
                            <div style="display: flex; justify-content: space-between; margin-bottom: 20px; color: #666; font-size: 15px;">
                                <span>Eco-Friendly Shipping</span>
                                <span style="font-weight: 600; color: #333;">$<fmt:formatNumber value="${delivery}" minFractionDigits="2" maxFractionDigits="2" /></span>
                            </div>
                            
                            <hr style="border: 0; border-top: 1px solid #eee; margin-bottom: 20px;">
                            
                            <div style="display: flex; justify-content: space-between; margin-bottom: 30px;">
                                <span style="font-size: 18px; font-weight: bold; color: #1b5e20;">Total Balance</span>
                                <span style="font-size: 22px; font-weight: 800; color: #1b5e20;">$<fmt:formatNumber value="${grandTotal}" minFractionDigits="2" maxFractionDigits="2" /></span>
                            </div>

                            <button onclick="location.href='${pageContext.request.contextPath}/checkout'" 
                                    style="width: 100%; background: #2e7d32; color: white; border: none; padding: 15px; border-radius: 8px; font-size: 16px; font-weight: bold; cursor: pointer; transition: background 0.2s;"
                                    onmouseover="this.style.background='#1b5e20'" onmouseout="this.style.background='#2e7d32'">
                                Proceed to Checkout
                            </button>
                            
                            <a href="${pageContext.request.contextPath}/home" style="display: block; text-align: center; margin-top: 15px; color: #555; font-size: 14px; text-decoration: none; font-weight: 600;">← Continue Browsing</a>
                        </div>
                    </div>

                </div>
            </c:when>
            <c:otherwise>
                <div style="text-align: center; padding: 80px 20px; background: white; border-radius: 10px; border: 1px solid #eee; box-shadow: 0 4px 12px rgba(0,0,0,0.02);">
                    <h2 style="color: #666; margin-bottom: 8px;">Your shopping basket is completely empty</h2>
                    <p style="color: #999; margin-bottom: 25px; font-size: 15px;">Explore our catalog items to accumulate sustainable metrics!</p>
                    <a href="${pageContext.request.contextPath}/home" style="background: #2e7d32; color: white; text-decoration: none; padding: 12px 30px; border-radius: 6px; font-weight: bold; font-size: 15px; display: inline-block;">Browse Catalog</a>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <jsp:include page="footer.jsp" />

</body>
</html>