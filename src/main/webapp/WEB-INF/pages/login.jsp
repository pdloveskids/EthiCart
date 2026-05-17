<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EthiCart - Secure Access Frame</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        /* Center the login box layout perfectly on the screen view */
        .login-screen-container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background-color: #f4f7f5;
            padding: 20px;
        }
        /* The primary interactive frame container box */
        .login-frame-box {
            background: #ffffff;
            max-width: 420px;
            width: 100%;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            border: 1px solid #e2e8e4;
        }
        .form-group {
            margin-bottom: 18px;
        }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #333333;
        }
        .form-control-input {
            width: 100%;
            padding: 12px;
            border: 1px solid #cccccc;
            border-radius: 6px;
            font-size: 14px;
            box-sizing: border-box;
        }
        .form-control-input:focus {
            border-color: #2e7d32;
            outline: none;
        }
        /* Clean style variations for our interactive triggers */
        .btn-submit-login {
            width: 100%;
            background: #2e7d32;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 6px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            margin-bottom: 15px;
            transition: background 0.2s;
        }
        .btn-submit-login:hover {
            background: #1b5e20;
        }
        .btn-frame-back {
            display: block;
            text-align: center;
            width: 100%;
            background: #f5f5f5;
            color: #555555;
            border: 1px solid #dddddd;
            padding: 11px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
            box-sizing: border-box;
            transition: all 0.2s;
        }
        .btn-frame-back:hover {
            background: #e0e0e0;
            color: #222222;
        }
    </style>
</head>
<body>

    <div class="login-screen-container">
        <div class="login-frame-box">
            
            <div style="text-align: center; margin-bottom: 25px;">
                <div style="font-size: 28px; margin-bottom: 5px;">EthiCart 🌱</div>
                <h3 style="margin: 0; color: #111111;">Sign In to Account</h3>
                <p style="margin: 5px 0 0 0; font-size: 13px; color: #666666;">Access your personalized environmental cart metrics</p>
            </div>

            <c:if test="${not empty param.error or not empty requestScope.error}">
                <div style="background: #ffebee; color: #c62828; padding: 10px 15px; border-radius: 6px; font-size: 13px; font-weight: 600; margin-bottom: 20px; border-left: 4px solid #c62828; box-sizing: border-box; width: 100%;">
                    ⚠️ <c:out value="${not empty param.error ? param.error : requestScope.error}" />
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="POST">
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" class="form-control-input" placeholder="name@example.com" required autocomplete="email">
                </div>
                
                <div class="form-group" style="margin-bottom: 25px;">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px;">
                        <label style="margin: 0;">Account Password</label>
                        <a href="${pageContext.request.contextPath}/forgot-password" style="color: #2e7d32; font-size: 13px; font-weight: 600; text-decoration: none;">Forgot Password?</a>
                    </div>
                    <input type="password" name="password" class="form-control-input" placeholder="••••••••" required>
                </div>

                <button type="submit" class="btn-submit-login">Verify Credentials</button>
                
                <a href="${pageContext.request.contextPath}/home" class="btn-frame-back">
                    ← Back to Catalog
                </a>
            </form>

            <div style="text-align: center; margin-top: 25px; font-size: 13px; color: #555555;">
                New to our platform? <a href="${pageContext.request.contextPath}/register" style="color: #2e7d32; font-weight: 600; text-decoration: none;">Create an account</a>
            </div>

        </div>
    </div>

</body>
</html>