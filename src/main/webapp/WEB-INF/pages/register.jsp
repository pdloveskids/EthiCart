<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EthiCart - Community Registration</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <div class="auth-wrapper">
        <div class="auth-card">
            <h2 class="auth-title">Join EthiCart</h2>
            <p class="auth-subtitle">Start making mindful, ethical purchasing choices today.</p>

            <c:if test="${not empty error}">
                <div class="alert alert-danger">
                    ${error}
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/register" method="POST">
                <div class="form-group">
                    <label class="form-label" for="name">Full Legal Name</label>
                    <input class="form-input" type="text" id="name" name="name" 
                           placeholder="e.g., Tek Bahadur" required autocomplete="name">
                </div>

                <div class="form-group">
                    <label class="form-label" for="email">Primary Email Address</label>
                    <input class="form-input" type="email" id="email" name="email" 
                           placeholder="name@example.com" required autocomplete="username">
                </div>

                <div class="form-group">
                    <label class="form-label" for="password">Create Secure Password</label>
                    <input class="form-input" type="password" id="password" name="password" 
                           placeholder="Minimum 6 characters" required>
                </div>

                <button type="submit" class="btn-submit">Register Member Profile</button>
            </form>

            <p class="auth-footer-link">
                Already registered? 
                <a href="${pageContext.request.contextPath}/login">Return to Log In</a>
            </p>
        </div>
    </div>

</body>
</html>