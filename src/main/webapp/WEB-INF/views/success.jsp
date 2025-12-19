<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Payment Verified</title>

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

        @keyframes checkRotate {
            0% { transform: scale(0) rotate(-45deg); opacity: 0; }
            100% { transform: scale(1) rotate(0deg); opacity: 1; }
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

        /* ===== SUCCESS TERMINAL ===== */
        .success-terminal {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(25px);
            max-width: 500px;
            width: 100%;
            border-radius: 40px;
            padding: 50px 40px;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 40px 80px rgba(0,0,0,0.2);
        }

        .success-icon-wrap {
            width: 90px;
            height: 90px;
            background: #dcfce7;
            color: #16a34a;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 45px;
            margin: 0 auto 30px;
            animation: checkRotate 0.6s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        h1 { font-weight: 800; color: #0f172a; font-size: 28px; }
        .sub-msg { color: #64748b; margin-bottom: 35px; }

        /* ===== PAYMENT ID BOX ===== */
        .payment-id-card {
            background: #0f172a;
            color: #38bdf8;
            padding: 20px;
            border-radius: 20px;
            font-family: 'Courier New', Courier, monospace;
            letter-spacing: 1px;
            margin-bottom: 40px;
            border: 1px solid rgba(56, 189, 248, 0.3);
            position: relative;
            overflow: hidden;
        }

        .payment-id-card::before {
            content: "SECURE LOG";
            position: absolute;
            top: 5px;
            right: 10px;
            font-size: 8px;
            font-family: 'Outfit';
            opacity: 0.5;
        }

        .payment-label {
            display: block;
            font-family: 'Outfit';
            font-size: 11px;
            color: #94a3b8;
            margin-bottom: 5px;
            text-transform: uppercase;
            font-weight: 700;
        }

        /* ===== BUTTONS ===== */
        .btn-marketx-outline {
            background: transparent;
            color: #6366f1;
            border: 2px solid #6366f1;
            padding: 15px 35px;
            border-radius: 18px;
            font-weight: 800;
            text-decoration: none !important;
            display: inline-block;
            transition: 0.3s;
        }

        .btn-marketx-outline:hover {
            background: #6366f1;
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.2);
        }

        .btn-marketx-outline:active { transform: scale(0.95); }

    </style>
</head>
<body>

    <div class="success-terminal">
        <div class="success-icon-wrap">
            <i class="fa-solid fa-check-double"></i>
        </div>

        <h1>Payment Successful!</h1>
        <p class="sub-msg">The transaction was authorized and the funds have been cleared.</p>

        <div class="payment-id-card">
            <span class="payment-label">Transaction Reference ID</span>
            <span id="pid"><%= request.getAttribute("paymentId") %></span>
        </div>

        <div class="mt-4">
            <a href="/cart" class="btn-marketx-outline">
                <i class="fa-solid fa-arrow-rotate-left mr-2"></i> Return to Cart
            </a>
        </div>

        <div class="mt-5 pt-3 border-top" style="opacity: 0.4; font-size: 11px; font-weight: 800;">
            <i class="fa-solid fa-shield-halved mr-1"></i> MARKETX ENCRYPTION ACTIVE
        </div>
    </div>

</body>
</html>