<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EthiCart - Mock Payment Processing</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav class="main-nav">
        <div class="nav-logo">EthiCart 🌱</div>
    </nav>

    <main class="dashboard-container" style="max-width: 550px;">
        <div style="background: white; padding: 35px; border-radius: 8px; box-shadow: 0 4px 15px rgba(0,0,0,0.06); border-top: 4px solid #2e7d32;">
            <h3 style="margin-top: 0; color: #111111;">Secure Payment Simulation</h3>
            <p style="color: #666666; font-size: 14px; margin-bottom: 25px;">Your connection is fully simulated for coursework evaluation.</p>

            <form action="${pageContext.request.contextPath}/payment" method="POST">
                <div style="margin-bottom: 18px;">
                    <label style="display: block; font-size: 13px; font-weight: 600; color: #444444; margin-bottom: 6px;">Cardholder Full Name</label>
                    <input type="text" style="width: 100%; padding: 12px; border: 1px solid #cccccc; border-radius: 6px; font-size: 14px;" placeholder="e.g. Tek Bahadur" required>
                </div>

                <div style="margin-bottom: 18px;">
                    <label style="display: block; font-size: 13px; font-weight: 600; color: #444444; margin-bottom: 6px;">Mock Card Number</label>
                    <input type="text" maxlength="16" style="width: 100%; padding: 12px; border: 1px solid #cccccc; border-radius: 6px; font-size: 14px; font-family: monospace;" placeholder="4000 1234 5678 9010" required>
                </div>

                <div style="display: flex; gap: 15px; margin-bottom: 25px;">
                    <div style="flex: 1;">
                        <label style="display: block; font-size: 13px; font-weight: 600; color: #444444; margin-bottom: 6px;">Expiry MM/YY</label>
                        <input type="text" maxlength="5" style="width: 100%; padding: 12px; border: 1px solid #cccccc; border-radius: 6px; font-size: 14px;" placeholder="12/28" required>
                    </div>
                    <div style="flex: 1;">
                        <label style="display: block; font-size: 13px; font-weight: 600; color: #444444; margin-bottom: 6px;">CVV Security Code</label>
                        <input type="password" maxlength="3" style="width: 100%; padding: 12px; border: 1px solid #cccccc; border-radius: 6px; font-size: 14px;" placeholder="***" required>
                    </div>
                </div>

                <button type="submit" class="btn-search" style="width: 100%; background-color: #2e7d32; padding: 14px 0; font-size: 15px; font-weight: bold;">🌱 Authorize Green Payment</button>
            </form>
        </div>
    </main>

</body>
</html>