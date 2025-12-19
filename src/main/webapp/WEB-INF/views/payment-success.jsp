<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Secure Payment Success</title>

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

        @keyframes pulseSuccess {
            0% { box-shadow: 0 0 0 0 rgba(34, 211, 238, 0.4); }
            70% { box-shadow: 0 0 0 30px rgba(34, 211, 238, 0); }
            100% { box-shadow: 0 0 0 0 rgba(34, 211, 238, 0); }
        }

        @keyframes floatCard {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-15px); }
            100% { transform: translateY(0px); }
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

        /* ===== SUCCESS GLASS CARD ===== */
        .success-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            max-width: 550px;
            width: 100%;
            padding: 60px 40px;
            border-radius: 40px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 40px 100px rgba(0,0,0,0.2);
            text-align: center;
            animation: floatCard 6s ease-in-out infinite;
        }

        .icon-vault {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #22c55e, #10b981);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 50px;
            margin: 0 auto 30px;
            animation: pulseSuccess 2s infinite;
        }

        h1 { font-weight: 800; color: #0f172a; font-size: 32px; margin-bottom: 15px; }
        .description { color: #64748b; font-size: 16px; margin-bottom: 30px; line-height: 1.6; }

        /* ===== DYNAMIC MESSAGE BOX ===== */
        .message-box {
            background: #f1f5f9;
            padding: 15px 25px;
            border-radius: 20px;
            border-left: 5px solid #6366f1;
            display: inline-block;
            margin-bottom: 40px;
            font-weight: 600;
            color: #334155;
            font-size: 14px;
        }

        /* ===== NAVIGATION BUTTON ===== */
        .btn-marketx {
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            color: white;
            border: none;
            padding: 18px 45px;
            border-radius: 20px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 2px;
            transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
            text-decoration: none !important;
            display: inline-block;
        }

        .btn-marketx:hover {
            transform: translateY(-5px) scale(1.05);
            box-shadow: 0 20px 40px rgba(34, 211, 238, 0.4);
            color: white;
        }

        .btn-marketx:active { transform: scale(0.95); }

        .footer-logo {
            margin-top: 40px;
            opacity: 0.5;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 1.5px;
        }
    </style>
</head>
<body>

    <div class="success-card">
        <div class="icon-vault">
            <i class="fa-solid fa-shield-check"></i>
        </div>

        <h1>Payment Verified</h1>
        <p class="description">
            Your transaction has been securely processed by the MarketX gateway. 
            Thank you for choosing our premium inventory.
        </p>

        <c:if test="${not empty message}">
            <div class="message-box">
                <i class="fa-solid fa-comment-dots mr-2" style="color: #6366f1;"></i>
                ${message}
            </div>
        </c:if>

        <div class="d-block">
            <a href="/products" class="btn-marketx">
                Return to Hub <i class="fa-solid fa-house-chimney ml-2"></i>
            </a>
        </div>

        <div class="footer-logo">
            <i class="fa-solid fa-rocket mr-2"></i> MARKETX SECURE
        </div>
    </div>

</body>
</html>