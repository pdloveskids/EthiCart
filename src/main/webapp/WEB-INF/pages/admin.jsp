<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Control Panel - EthiCart</title>
</head>
<body style="background-color: #f9f9f9; font-family: system-ui, sans-serif; margin: 0; padding: 0;">

    <jsp:include page="header.jsp" />

    <main style="width: 100%; padding: 40px 50px; box-sizing: border-box;">
        <h1 style="color: #1b5e20; font-weight: 800; margin-bottom: 30px;">🛡️ Administrative Control Tower</h1>

        <c:if test="${not empty param.success}">
            <div style="background: #e8f5e9; color: #2e7d32; padding: 12px 20px; border-radius: 6px; margin-bottom: 25px; font-weight: 600;">✨ ${param.success}</div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div style="background: #ffebee; color: #c62828; padding: 12px 20px; border-radius: 6px; margin-bottom: 25px; font-weight: 600;">⚠️ ${param.error}</div>
        </c:if>

        <div style="display: flex; gap: 30px; margin-bottom: 40px; flex-wrap: wrap;">
            <div onclick="switchAdminTab('products-view')" style="flex: 1; min-width: 250px; background: white; padding: 25px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.02); border: 1px solid #e2e8f0; cursor: pointer;">
                <span style="color: #64748b; font-size: 14px; font-weight: 600; text-transform: uppercase;">Active Inventory</span>
                <h2 style="color: #2e7d32; font-size: 36px; margin: 10px 0 5px 0; font-weight: 800;">${totalProducts} Items</h2>
                <p style="margin: 0; color: #94a3b8; font-size: 13px;">Click to manage warehouse products or add new inventory</p>
            </div>

            <div onclick="switchAdminTab('members-view')" style="flex: 1; min-width: 250px; background: white; padding: 25px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.02); border: 1px solid #e2e8f0; cursor: pointer;">
                <span style="color: #64748b; font-size: 14px; font-weight: 600; text-transform: uppercase;">User Base Registry</span>
                <h2 style="color: #0d47a1; font-size: 36px; margin: 10px 0 5px 0; font-weight: 800;">${totalUsers} Members</h2>
                <p style="margin: 0; color: #94a3b8; font-size: 13px;">Click to view names, emails, and lifetime revenue spent</p>
            </div>
        </div>

        <div id="products-view" class="admin-data-panel" style="display: block;">
            
            <section style="background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.02); border: 1px solid #e2e8f0; margin-bottom: 40px;">
                <h3 id="form-title" style="color: #1b5e20; margin-top: 0; margin-bottom: 20px; font-size: 18px;">➕ Add New Catalog Product</h3>
                
                <form id="product-crud-form" action="${pageContext.request.contextPath}/admin/product" method="POST" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 15px;">
                    <input type="hidden" id="form-operation" name="operation" value="create">
                    <input type="hidden" id="prod-id" name="id" value="">

                    <div>
                        <label style="display:block; font-size:12px; font-weight:600; color:#555; margin-bottom:5px;">Product Name</label>
                        <input type="text" id="prod-name" name="product_name" required style="width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; box-sizing:border-box;">
                    </div>
                    <div>
                        <label style="display:block; font-size:12px; font-weight:600; color:#555; margin-bottom:5px;">Brand Name</label>
                        <input type="text" id="prod-brand" name="brand" required style="width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; box-sizing:border-box;">
                    </div>
                    <div>
                        <label style="display:block; font-size:12px; font-weight:600; color:#555; margin-bottom:5px;">Price ($)</label>
                        <input type="number" id="prod-price" name="price" step="0.01" required style="width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; box-sizing:border-box;">
                    </div>
                    <div>
                        <label style="display:block; font-size:12px; font-weight:600; color:#555; margin-bottom:5px;">EcoScore (1-100)</label>
                        <input type="number" id="prod-score" name="sustainability_score" min="1" max="100" required style="width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; box-sizing:border-box;">
                    </div>
                    <div>
                        <label style="display:block; font-size:12px; font-weight:600; color:#555; margin-bottom:5px;">Ethical Compliance Status</label>
                        <input type="text" id="prod-status" name="ethical_status" placeholder="e.g. Vegan, Organic" required style="width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; box-sizing:border-box;">
                    </div>
                    <div>
                        <label style="display:block; font-size:12px; font-weight:600; color:#555; margin-bottom:5px;">Image Storage Path</label>
                        <input type="text" id="prod-image" name="image_path" value="images/products/default.png" required style="width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; box-sizing:border-box;">
                    </div>
                    <div style="grid-column: span 1;">
                        <label style="display:block; font-size:12px; font-weight:600; color:#555; margin-bottom:5px;">Description Summary</label>
                        <input type="text" id="prod-desc" name="description" required style="width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; box-sizing:border-box;">
                    </div>
                    <div style="display: flex; align-items: flex-end; gap: 10px;">
                        <button type="submit" id="submit-btn" style="flex:1; background:#2e7d32; color:white; border:none; padding:11px; border-radius:6px; font-weight:bold; cursor:pointer;">Save Record</button>
                        <button type="button" id="reset-btn" onclick="clearForm()" style="background:#748894; color:white; border:none; padding:11px; border-radius:6px; cursor:pointer; display:none;">Cancel</button>
                    </div>
                </form>
            </section>

            <h2 style="color: #334155; font-size: 22px; margin-bottom: 20px;">📦 Current Product Stock</h2>
            <table style="width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.02); border: 1px solid #e2e8f0;">
                <thead>
                    <tr style="background: #f8fafc; text-align: left; color: #64748b; font-size: 13px; text-transform: uppercase; border-bottom: 1px solid #e2e8f0;">
                        <th style="padding: 15px 20px;">Item Details</th>
                        <th style="padding: 15px;">Brand</th>
                        <th style="padding: 15px;">Price</th>
                        <th style="padding: 15px;">EcoScore</th>
                        <th style="padding: 15px;">Compliance</th>
                        <th style="padding: 15px; text-align: center;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="prod" items="${adminProducts}">
                        <tr style="border-bottom: 1px solid #f1f5f9;">
                            <td style="padding: 15px 20px; font-weight: 600; color: #1e293b;">${prod.product_name} <span style="font-size:11px; color:#94a3b8; font-weight:400;">(#${prod.id})</span></td>
                            <td style="padding: 15px; color: #475569;">${prod.brand}</td>
                            <td style="padding: 15px; font-weight: 700; color: #334155;">$${prod.price}</td>
                            <td style="padding: 15px;"><span style="background: #e8f5e9; color: #2e7d32; padding: 4px 8px; border-radius: 4px; font-size: 12px; font-weight: bold;">🌱 ${prod.sustainability_score}</span></td>
                            <td style="padding: 15px; font-size: 13px; color: #0d47a1; font-weight: 600;">${prod.ethical_status}</td>
                            <td style="padding: 15px; text-align: center; display: flex; align-items: center; justify-content: center; gap: 10px;">
                                <button type="button" onclick="populateEditForm('${prod.id}', '${prod.product_name}', '${prod.brand}', '${prod.price}', '${prod.sustainability_score}', '${prod.ethical_status}', '${prod.description}', '${prod.image_path}')" 
                                        style="background: #0284c7; color: white; border: none; padding: 6px 12px; border-radius: 4px; font-size: 12px; font-weight: 600; cursor: pointer;">
                                    Edit
                                </button>

                                <form action="${pageContext.request.contextPath}/admin/product" method="POST" style="margin: 0; display: inline;"
                                      onsubmit="return confirm('Are you completely sure you want to permanently delete \'${prod.product_name}\'? This action cannot be undone.');">
                                    <input type="hidden" name="operation" value="delete">
                                    <input type="hidden" name="id" value="${prod.id}">
                                    <button type="submit" style="background: #c62828; color: white; border: none; padding: 6px 12px; border-radius: 4px; font-size: 12px; font-weight: 600; cursor: pointer;">
                                        Remove
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <div id="members-view" class="admin-data-panel" style="display: none;">
            <h2 style="color: #334155; font-size: 22px; margin-bottom: 20px;">👥 Customer Base & Financial Activity</h2>
            <table style="width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.02); border: 1px solid #e2e8f0;">
                <thead>
                    <tr style="background: #f8fafc; text-align: left; color: #64748b; font-size: 13px; text-transform: uppercase; border-bottom: 1px solid #e2e8f0;">
                        <th style="padding: 15px 20px;">Member Name</th>
                        <th style="padding: 15px;">Email Address</th>
                        <th style="padding: 15px;">Phone Contact</th>
                        <th style="padding: 15px; text-align: center;">Permission Role</th>
                        <th style="padding: 15px; text-align: right;">Lifetime Revenue Spent</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="member" items="${not empty requestScope.adminMembers ? requestScope.adminMembers : sessionScope.adminMembers}">
                        <tr style="border-bottom: 1px solid #f1f5f9; background: white;">
                            <td style="padding: 15px 20px; font-weight: 600; color: #1e293b;">
                                <c:out value="${member.name}" />
                                <span style="font-size:11px; color:#94a3b8;">(ID: <c:out value="${member.id}" />)</span>
                            </td>
                            <td style="padding: 15px; color: #475569;"><c:out value="${member.email}" /></td>
                            <td style="padding: 15px; color: #475569;"><c:out value="${member.phone}" /></td>
                            <td style="padding: 15px; text-align: center;">
                                <span style="font-size: 11px; font-weight: bold; padding: 4px 10px; border-radius: 12px; background: #e0f2f1; color: #004d40;">
                                    <c:out value="${member.role}" />
                                </span>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

    </main>

    <jsp:include page="footer.jsp" />

    <script type="text/javascript">
        function switchAdminTab(targetPanelId) {
            var panels = document.getElementsByClassName('admin-data-panel');
            for (var i = 0; i < panels.length; i++) {
                panels[i].style.display = 'none';
            }
            document.getElementById(targetPanelId).style.display = 'block';
        }

        // AUTO-FILL FORM LOGIC FOR INLINE MODIFICATIONS
        function populateEditForm(id, name, brand, price, score, status, desc, image) {
            document.getElementById('form-title').innerText = "📝 Edit Product Details (ID: #" + id + ")";
            document.getElementById('form-operation').value = "update";
            document.getElementById('prod-id').value = id;
            
            document.getElementById('prod-name').value = name;
            document.getElementById('prod-brand').value = brand;
            document.getElementById('prod-price').value = price;
            document.getElementById('prod-score').value = score;
            document.getElementById('prod-status').value = status;
            document.getElementById('prod-desc').value = desc;
            document.getElementById('prod-image').value = image;
            
            document.getElementById('submit-btn').style.background = "#0284c7";
            document.getElementById('submit-btn').innerText = "Update Product";
            document.getElementById('reset-btn').style.display = "inline-block";
            
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        function clearForm() {
            document.getElementById('form-title').innerText = "➕ Add New Catalog Product";
            document.getElementById('form-operation').value = "create";
            document.getElementById('prod-id').value = "";
            document.getElementById('product-crud-form').reset();
            
            document.getElementById('submit-btn').style.background = "#2e7d32";
            document.getElementById('submit-btn').innerText = "Save Record";
            document.getElementById('reset-btn').style.display = "none";
        }
    </script>
</body>
</html>