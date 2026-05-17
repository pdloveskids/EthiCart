<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EthiCart - Reset Account Credentials</title>
    <style>
        .reset-screen-container { display: flex; justify-content: center; align-items: center; min-height: 100vh; background-color: #f4f7f5; padding: 20px; font-family: system-ui, sans-serif; }
        .reset-frame-box { background: #ffffff; max-width: 420px; width: 100%; padding: 35px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08); border: 1px solid #e2e8e4; box-sizing: border-box; }
        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; font-size: 13px; font-weight: 600; margin-bottom: 6px; color: #333333; }
        .form-control-input { width: 100%; padding: 12px; border: 1px solid #cccccc; border-radius: 6px; font-size: 14px; box-sizing: border-box; }
        .form-control-input:focus { border-color: #2e7d32; outline: none; }
        .btn-submit-reset { width: 100%; background: #2e7d32; color: white; border: none; padding: 12px; border-radius: 6px; font-size: 15px; font-weight: bold; cursor: pointer; margin-bottom: 15px; }
        .btn-submit-reset:hover { background: #1b5e20; }
        .btn-frame-back { display: block; text-align: center; width: 100%; background: #f5f5f5; color: #555555; border: 1px solid #dddddd; padding: 11px; border-radius: 6px; font-size: 14px; font-weight: 600; text-decoration: none; box-sizing: border-box; }
    </style>
</head>
<body>

    <div class="reset-screen-container">
        <div class="reset-frame-box">
            
            <div style="text-align: center; margin-bottom: 25px;">
                <div style="font-size: 28px; margin-bottom: 5px;">EthiCart 🌱</div>
                <h3 style="margin: 0; color: #111111;">Account Recovery</h3>
                <p style="margin: 5px 0 0 0; font-size: 13px; color: #666666;">Provide account details to set a new password</p>
            </div>

            <c:if test="${not empty requestScope.error}">
                <div style="background: #ffebee; color: #c62828; padding: 10px 15px; border-radius: 6px; font-size: 13px; font-weight: 600; margin-bottom: 20px; border-left: 4px solid #c62828;">
                    ⚠️ ${requestScope.error}
                </div>
            </c:if>

            <c:choose>
                <%-- PHASE 1: User needs to prove who they are using profile parameters --%>
                <c:when test="${sessionScope.verifiedEmail == null}">
                    <form action="${pageContext.request.contextPath}/forgot-password" method="POST">
                        <input type="hidden" name="step" value="verifyIdentity">
                        
                        <div class="form-group">
                            <label>Registered Email Address</label>
                            <input type="email" name="email" class="form-control-input" placeholder="name@example.com" required>
                        </div>
                        
                        <div class="form-group" style="margin-bottom: 25px;">
                            <label>Account Phone Number</label>
                            <input type="text" name="phone" class="form-control-input" placeholder="Enter your profile phone number" required>
                        </div>

                        <button type="submit" class="btn-submit-reset">Verify Account</button>
                    </form>
                </c:when>

                <%-- PHASE 2: Identity cleared! Show them the actual password input fields --%>
                <c:otherwise>
                    <form action="${pageContext.request.contextPath}/forgot-password" method="POST">
                        <input type="hidden" name="step" value="changePassword">
                        
                        <div class="form-group">
                            <label>New Password</label>
                            <input type="password" name="newPassword" class="form-control-input" placeholder="••••••••" required>
                        </div>
                        
                        <div class="form-group" style="margin-bottom: 25px;">
                            <label>Confirm New Password</label>
                            <input type="password" name="confirmPassword" class="form-control-input" placeholder="••••••••" required>
                        </div>

                        <button type="submit" class="btn-submit-reset" style="background-color: #1b5e20;">Save New Password</button>
                    </form>
                </c:otherwise>
            </c:choose>
            
            <a href="${pageContext.request.contextPath}/login" class="btn-frame-back">
                Cancel and Back
            </a>

        </div>
    </div>

</body>
</html>