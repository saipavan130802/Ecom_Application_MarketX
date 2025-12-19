<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Order History</title>
    
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;800&display=swap" rel="stylesheet">

    <style>
        /* ===== THEME ANIMATIONS ===== */
        @keyframes meshGradient {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ===== BASE STYLES ===== */
        body {
            margin: 0;
            font-family: 'Outfit', sans-serif;
            background: linear-gradient(-45deg, #6366f1, #22d3ee, #a78bfa, #f43f5e);
            background-size: 400% 400%;
            animation: meshGradient 12s ease infinite;
            min-height: 100vh;
            color: #1e293b;
        }

        /* ===== HUD NAVBAR ===== */
        .admin-nav {
            background: rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            margin: 15px 25px;
            padding: 12px 30px;
            border-radius: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 15px;
            z-index: 1000;
        }

        .nav-logo { font-weight: 800; font-size: 24px; color: white; text-decoration: none !important; }

        /* ===== ORDER CARD DESIGN ===== */
        .container { max-width: 900px; padding-bottom: 50px; }

        .order-glass-card {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 30px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            margin-bottom: 35px;
            overflow: hidden;
            animation: slideUp 0.6s ease-out;
            transition: 0.3s;
        }

        .order-glass-card:hover { transform: translateY(-5px); box-shadow: 0 30px 60px rgba(0,0,0,0.15); }

        .order-header {
            background: rgba(15, 23, 42, 0.03);
            padding: 20px 30px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .order-id-label { font-weight: 800; color: #6366f1; font-size: 18px; }
        .order-status {
            background: #dcfce7;
            color: #166534;
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 4px 10px rgba(22, 101, 52, 0.1);
        }

        /* ===== ITEM DETAILS ===== */
        .product-row {
            padding: 20px 30px;
            transition: 0.3s;
            border-bottom: 1px solid #f1f5f9;
        }
        .product-row:last-child { border-bottom: none; }
        .product-row:hover { background: rgba(99, 102, 241, 0.02); }

        .product-image {
            width: 70px;
            height: 70px;
            object-fit: cover;
            border-radius: 15px;
            box-shadow: 0 8px 15px rgba(0,0,0,0.1);
        }

        .item-name { font-weight: 700; color: #1e293b; font-size: 16px; }
        .item-meta { font-size: 13px; color: #64748b; font-weight: 500; }

        /* ===== TOTAL SECTION ===== */
        .order-footer {
            padding: 15px 30px;
            background: #f8fafc;
            display: flex;
            justify-content: flex-end;
            gap: 40px;
            font-size: 14px;
        }

        .footer-val { font-weight: 800; color: #0f172a; font-size: 16px; }

        /* ===== BUTTONS ===== */
        .btn-shop {
            background: white;
            color: #6366f1;
            border: 2px solid #6366f1;
            padding: 12px 30px;
            border-radius: 18px;
            font-weight: 800;
            transition: 0.3s;
            text-decoration: none !important;
        }
        .btn-shop:hover { background: #6366f1; color: white; transform: scale(1.05); }

        .empty-state {
            text-align: center;
            padding: 100px 20px;
            color: white;
        }
        .empty-icon { font-size: 80px; opacity: 0.5; margin-bottom: 20px; }
    </style>
</head>
<body>

    <nav class="admin-nav">
        <a href="/" class="nav-logo">
            <i class="fa-solid fa-rocket mr-2" style="color: #fbbf24;"></i> MarketX
        </a>
        <div class="text-white small font-weight-bold">
            <i class="fa-solid fa-box-open mr-1"></i> Order Portal
        </div>
    </nav>

    <div class="container mt-5">
        <h1 class="text-center text-white mb-5" style="font-weight: 800;">Your Order History</h1>

        <c:if test="${not empty orders}">
            <c:forEach var="order" items="${orders}">
                <div class="order-glass-card">
                    <div class="order-header">
                        <div>
                            <span class="text-muted small d-block font-weight-bold">TRANS-ID</span>
                            <span class="order-id-label">#${order.id}</span>
                        </div>
                        <span class="order-status">
                            <i class="fa-solid fa-circle-check mr-1"></i> ${order.orderStatus}
                        </span>
                    </div>

                    <div class="card-body p-0">
                        <c:forEach var="item" items="${order.orderItems}">
                            <div class="product-row d-flex align-items-center">
                                <c:if test="${not empty item.product.imagePath}">
                                    <img src="${item.product.imagePath}" alt="${item.product.name}" class="product-image mr-4">
                                </c:if>
                                <div class="flex-grow-1">
                                    <div class="item-name">${item.product.name}</div>
                                    <div class="item-meta">
                                        <span class="mr-3">Price: <strong>₹${item.price}</strong></span>
                                        <span>Quantity: <strong>${item.quantity}</strong></span>
                                    </div>
                                </div>
                                <div class="text-right font-weight-bold text-primary">
                                    ₹${item.price * item.quantity}
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <div class="order-footer">
                        <div>
                            <span class="text-muted small d-block">ORDER DATE</span>
                            <span class="footer-val">${order.createdAt}</span>
                        </div>
                        <div class="text-right">
                            <span class="text-muted small d-block">TOTAL INVESTMENT</span>
                            <span class="footer-val" style="color: #6366f1;">₹${order.totalPrice}</span>
                        </div>
                    </div>
                </div>
            </c:forEach>
            
            <div class="text-center mt-5">
                <a href="/products" class="btn-shop">
                    <i class="fa-solid fa-arrow-left-long mr-2"></i> Shop More Gear
                </a>
            </div>
        </c:if>

        <c:if test="${empty orders}">
            <div class="empty-state">
                <i class="fa-solid fa-ghost empty-icon"></i>
                <h2>No Orders Found</h2>
                <p>You haven't initiated any transactions yet.</p>
                <a href="/products" class="btn btn-light mt-4 px-5 py-3 rounded-pill font-weight-bold">Explore Marketplace</a>
            </div>
        </c:if>
    </div>

</body>
</html>