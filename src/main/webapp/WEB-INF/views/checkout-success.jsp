<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Success</title>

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

        @keyframes successBounce {
            0% { transform: scale(0); opacity: 0; }
            60% { transform: scale(1.2); }
            100% { transform: scale(1); opacity: 1; }
        }

        @keyframes receiptSlide {
            from { transform: translateY(50px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        /* ===== BASE STYLES ===== */
        body {
            margin: 0;
            font-family: 'Outfit', sans-serif;
            background: linear-gradient(-45deg, #6366f1, #22d3ee, #a78bfa, #f43f5e);
            background-size: 400% 400%;
            animation: meshGradient 12s ease infinite;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        /* ===== SUCCESS CARD ===== */
        .success-card {
            background: rgba(255, 255, 255, 0.95);
            max-width: 800px;
            width: 100%;
            padding: 50px;
            border-radius: 40px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 30px 60px rgba(0,0,0,0.2);
            text-align: center;
            animation: receiptSlide 0.8s cubic-bezier(0.23, 1, 0.32, 1);
        }

        .success-icon {
            font-size: 80px;
            color: #22c55e;
            margin-bottom: 25px;
            animation: successBounce 1s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            display: inline-block;
        }

        h1 { font-weight: 800; color: #0f172a; margin-bottom: 10px; }
        .subtitle { color: #64748b; font-size: 16px; margin-bottom: 40px; }

        /* ===== DIGITAL RECEIPT TABLE ===== */
        .receipt-container {
            background: #f8fafc;
            border-radius: 25px;
            padding: 10px;
            margin-bottom: 30px;
            border: 1px solid #e2e8f0;
        }

        .table { margin-bottom: 0; }
        .table thead th { 
            border: none; 
            color: #94a3b8; 
            text-transform: uppercase; 
            font-size: 12px; 
            letter-spacing: 1px;
            padding: 15px;
        }
        
        .table td { 
            padding: 15px; 
            border-top: 1px solid #f1f5f9; 
            color: #1e293b; 
            font-weight: 500;
        }

        /* ===== TOTAL SECTION ===== */
        .order-summary {
            border-top: 2px dashed #cbd5e1;
            margin-top: 20px;
            padding-top: 20px;
            text-align: right;
        }

        .total-price {
            font-size: 32px;
            font-weight: 800;
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* ===== ACTION BUTTONS ===== */
        .btn-continue {
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            color: white;
            border: none;
            padding: 18px 40px;
            border-radius: 20px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
            text-decoration: none !important;
            display: inline-block;
        }

        .btn-continue:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(34, 211, 238, 0.5);
            color: white;
        }

        .btn-continue:active { transform: scale(0.95); }

    </style>
</head>
<body>

    <div class="success-card">
        <div class="success-icon">
            <i class="fa-solid fa-circle-check"></i>
        </div>
        <h1>Order Confirmed!</h1>
        <p class="subtitle">Mission successful. Your gear is being prepared for transport.</p>

        <div class="receipt-container">
            <div class="table-responsive">
                <table class="table">
                    <thead>
                        <tr>
                            <th class="text-left">Product</th>
                            <th>Qty</th>
                            <th>Unit Price</th>
                            <th class="text-right">Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${order.orderItems}">
                            <tr>
                                <td class="text-left"><strong>${item.product.name}</strong></td>
                                <td>${item.quantity}</td>
                                <td>₹${item.price}</td>
                                <td class="text-right font-weight-bold">₹${item.price * item.quantity}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="order-summary mb-4">
            <span class="text-muted small font-weight-bold text-uppercase">Final Amount Paid</span>
            <div class="total-price">₹<c:out value="${order.totalPrice}"/></div>
            <p class="text-muted mt-2 small">
                <i class="fa-solid fa-envelope-open-text mr-1"></i> A digital invoice has been sent to your email.
            </p>
        </div>

        <div class="text-center mt-5">
            <a href="/products" class="btn-continue">
                Return to Shop <i class="fa-solid fa-bag-shopping ml-2"></i>
            </a>
        </div>
    </div>

</body>
</html>