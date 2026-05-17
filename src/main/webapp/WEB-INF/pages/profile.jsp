<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Profile | EthiCart</title>
</head>
<body style="background-color: #f9f9f9; font-family: system-ui, sans-serif; margin: 0; padding: 0;">

    <jsp:include page="header.jsp" />

    <main style="max-width: 1000px; margin: 40px auto; padding: 0 20px; box-sizing: border-box;">
        
        <c:if test="${not empty param.success}">
            <div style="background-color: #d4edda; color: #155724; padding: 15px; border-radius: 6px; margin-bottom: 20px; font-weight: 600; font-size: 14px;">
                🎉 ${param.success}
            </div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div style="background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 6px; margin-bottom: 20px; font-weight: 600; font-size: 14px;">
                ⚠️ ${param.error}
            </div>
        </c:if>

        <div style="display: grid; grid-template-columns: 1fr 2fr; gap: 30px;">
            
            <div style="background: white; padding: 30px; border-radius: 12px; border: 1px solid #e2e8f0; text-align: center; height: fit-content;">
                
                <div style="width: 110px; height: 110px; border-radius: 50%; overflow: hidden; margin: 0 auto 20px auto; border: 3px solid #c8e6c9; display: flex; align-items: center; justify-content: center; background-color: #f1f5f9;">
                    <c:choose>
                        <c:when test="${not empty sessionScope.user.imagePath}">
                            <img src="${pageContext.request.contextPath}/${sessionScope.user.imagePath}" style="width: 100%; height: 100%; object-fit: cover;">
                        </c:when>
                        <c:otherwise>
                            <div style="font-size: 36px; font-weight: bold; color: #1b5e20;">
                                <c:out value="${not empty sessionScope.user.name ? sessionScope.user.name.substring(0,1).toUpperCase() : 'U'}" />
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <h2 style="color: #1e293b; margin: 0 0 5px 0; font-size: 20px;"><c:out value="${sessionScope.user.name}" /></h2>
                <p style="color: #64748b; margin: 0 0 20px 0; font-size: 14px;">${sessionScope.user.email}</p>
                <span style="background: #e8f5e9; color: #2e7d32; font-size: 12px; font-weight: bold; padding: 6px 12px; border-radius: 20px;">Verified Eco Citizen</span>
            </div>

            <div style="display: flex; flex-direction: column; gap: 30px;">
                
                <div style="background: white; padding: 30px; border-radius: 12px; border: 1px solid #e2e8f0;">
                    <h3 style="color: #1e293b; font-size: 18px; margin: 0 0 20px 0; border-bottom: 2px solid #f1f5f9; padding-bottom: 10px;">📋 Personal Information</h3>
                    
                    <form action="${pageContext.request.contextPath}/member/profile" method="POST" enctype="multipart/form-data" style="display: flex; flex-direction: column; gap: 15px;">
                        <input type="hidden" name="formType" value="updateInfo">
                        
                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                            <div>
                                <label style="display: block; font-size: 13px; font-weight: 600; color: #475569; margin-bottom: 6px;">Full Name</label>
                                <input type="text" name="fullName" value="${sessionScope.user.name}" required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-size: 14px;">
                            </div>
                            <div>
                                <label style="display: block; font-size: 13px; font-weight: 600; color: #475569; margin-bottom: 6px;">Email Address</label>
                                <input type="email" name="email" value="${sessionScope.user.email}" required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-size: 14px;">
                            </div>
                        </div>

                        <div>
                            <label style="display: block; font-size: 13px; font-weight: 600; color: #475569; margin-bottom: 6px;">Update Profile Picture</label>
                            <input type="file" name="profilePic" accept="image/*" style="width: 100%; padding: 8px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-size: 14px; background: #f8fafc;">
                        </div>

                        <div>
    						<label style="display: block; font-size: 13px; font-weight: 600; color: #475569; margin-bottom: 6px;">Contact Phone Number</label>
    						<input type="text" name="phone" value="${not empty sessionScope.user.phone ? sessionScope.user.phone : ''}" placeholder="Add your phone number" style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-size: 14px;">
						</div>

                        <div>
    						<label style="display: block; font-size: 13px; font-weight: 600; color: #475569; margin-bottom: 6px;">Shipping Address</label>
    						<textarea name="address" rows="3" placeholder="Add your complete shipping address for orders" style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-size: 14px; font-family: inherit; resize: vertical;"><c:out value="${sessionScope.user.address}" /></textarea>
						</div>

                        <button type="submit" style="background-color: #2e7d32; color: white; border: none; padding: 12px 20px; border-radius: 6px; font-size: 14px; font-weight: bold; cursor: pointer; align-self: flex-start; transition: background 0.2s;">
                            Save Profile Changes
                        </button>
                    </form>
                </div>

                <div style="background: white; padding: 30px; border-radius: 12px; border: 1px solid #e2e8f0;">
                    <h3 style="color: #1e293b; font-size: 18px; margin: 0 0 20px 0; border-bottom: 2px solid #f1f5f9; padding-bottom: 10px;">🔒 Security Settings</h3>
                    
                    <form action="${pageContext.request.contextPath}/member/profile" method="POST" style="display: flex; flex-direction: column; gap: 15px;">
                        <input type="hidden" name="formType" value="updatePassword">
                        
                        <div>
                            <label style="display: block; font-size: 13px; font-weight: 600; color: #475569; margin-bottom: 6px;">Current Password</label>
                            <input type="password" name="currentPassword" required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-size: 14px;">
                        </div>

                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                            <div>
                                <label style="display: block; font-size: 13px; font-weight: 600; color: #475569; margin-bottom: 6px;">New Password</label>
                                <input type="password" name="newPassword" required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-size: 14px;">
                            </div>
                            <div>
                                <label style="display: block; font-size: 13px; font-weight: 600; color: #475569; margin-bottom: 6px;">Confirm New Password</label>
                                <input type="password" name="confirmPassword" required style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; font-size: 14px;">
                            </div>
                        </div>

                        <button type="submit" style="background-color: #b91c1c; color: white; border: none; padding: 12px 20px; border-radius: 6px; font-size: 14px; font-weight: bold; cursor: pointer; align-self: flex-start; transition: background 0.2s;">
                            Update Security Password
                        </button>
                    </form>
                </div>

            </div>
        </div>

    </main>

    <jsp:include page="footer.jsp" />

</body>
</html>