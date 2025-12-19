<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Admin</title>

    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;800&display=swap" rel="stylesheet">

    <style>
        /* ===== ADVANCED GESTURE ANIMATIONS ===== */
        @keyframes meshGradient {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        @keyframes floating {
            0% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-10px) rotate(1deg); }
            100% { transform: translateY(0px) rotate(0deg); }
        }

        @keyframes revealOut {
            from { opacity: 0; clip-path: inset(10% 0 10% 0); transform: translateY(30px); }
            to { opacity: 1; clip-path: inset(0 0 0 0); transform: translateY(0); }
        }

        @keyframes statusPulse {
            0% { box-shadow: 0 0 0 0 rgba(255, 255, 255, 0.7); }
            70% { box-shadow: 0 0 0 10px rgba(255, 255, 255, 0); }
            100% { box-shadow: 0 0 0 0 rgba(255, 255, 255, 0); }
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
            overflow-x: hidden;
        }

        /* ===== HUD NAVBAR ===== */
        .admin-nav {
            background: rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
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
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .nav-logo {
            font-weight: 800;
            font-size: 24px;
            color: white;
            letter-spacing: -0.5px;
            display: flex;
            align-items: center;
        }

        .btn-signout {
            background: rgba(255, 255, 255, 0.95);
            color: #ef4444;
            border: none;
            padding: 10px 24px;
            border-radius: 14px;
            font-weight: 700;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            text-decoration: none !important;
        }

        .btn-signout:hover {
            background: #ef4444;
            color: white;
            transform: scale(1.1) rotate(2deg);
            box-shadow: 0 10px 20px rgba(239, 68, 68, 0.4);
        }

        /* ===== PREMIUM CARDS ===== */
        .container { padding: 40px 20px; }

        .main-title {
            font-weight: 800;
            color: white;
            margin-bottom: 50px;
            text-shadow: 0 10px 30px rgba(0,0,0,0.15);
            animation: floating 4s ease-in-out infinite;
        }

        .card {
            background: rgba(255, 255, 255, 0.9);
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 30px;
            position: relative;
            overflow: hidden;
            transition: all 0.5s cubic-bezier(0.23, 1, 0.32, 1);
            animation: revealOut 0.8s cubic-bezier(0.23, 1, 0.32, 1) backwards;
        }

        /* Light Shine Sweep */
        .card::after {
            content: '';
            position: absolute;
            top: -50%;
            left: -150%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.6) 0%, transparent 70%);
            transition: 0.8s;
            pointer-events: none;
        }

        .card:hover::after {
            left: 50%;
            top: -50%;
        }

        .card:hover {
            transform: translateY(-20px) scale(1.02);
            background: #ffffff;
            box-shadow: 0 40px 80px rgba(0,0,0,0.25);
        }

        .card-body { padding: 55px 35px; }

        .icon-box {
            width: 100px;
            height: 100px;
            background: #f1f5f9;
            border-radius: 25px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 42px;
            margin: 0 auto 30px;
            color: #6366f1;
            transition: all 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55);
        }

        .card:hover .icon-box {
            background: #6366f1;
            color: white;
            transform: rotateY(360deg) scale(1.1);
            box-shadow: 0 15px 30px rgba(99, 102, 241, 0.4);
        }

        .card-title { font-weight: 800; font-size: 24px; color: #0f172a; }

        /* ===== ACTION BUTTONS ===== */
        .btn-primary {
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            border: none;
            border-radius: 18px;
            padding: 16px;
            font-weight: 800;
            width: 100%;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            transition: all 0.3s ease;
            position: relative;
            z-index: 1;
        }

        .btn-primary::before {
            content: '';
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            background: linear-gradient(135deg, #22d3ee, #6366f1);
            border-radius: 18px;
            opacity: 0;
            transition: opacity 0.4s ease;
            z-index: -1;
        }

        .btn-primary:hover::before { opacity: 1; }

        .btn-primary:hover {
            transform: translateY(-4px);
            box-shadow: 0 15px 30px rgba(34, 211, 238, 0.5);
        }

        .btn-primary:active { transform: scale(0.92); }

        /* Status Indicator */
        .status-dot {
            height: 10px;
            width: 10px;
            background-color: #22c55e;
            border-radius: 50%;
            display: inline-block;
            margin-right: 5px;
            animation: statusPulse 2s infinite;
        }

        /* Staggered load delays */
        .col-md-4:nth-child(1) .card { animation-delay: 0.1s; }
        .col-md-4:nth-child(2) .card { animation-delay: 0.2s; }
        .col-md-4:nth-child(3) .card { animation-delay: 0.3s; }

    </style>
</head>

<body>

    <nav class="admin-nav">
        <div class="nav-logo">
            <i class="fa-solid fa-rocket mr-3" style="color: #fbbf24;"></i> MarketX
        </div>
        <a href="/logout" class="btn-signout">
            <i class="fa-solid fa-power-off mr-2"></i> Exit
        </a>
    </nav>

    <div class="container">

        <h1 class="text-center main-title">Admin Command Center 🕹️</h1>

        <div class="row">
            <div class="col-md-4 mb-5">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="icon-box">
                            <i class="fa-solid fa-id-badge"></i>
                        </div>
                        <h5 class="card-title">User Accounts</h5>
                        <p class="text-muted">Adjust privileges, view activity, and secure user data.</p>
                        <a href="/users" class="btn btn-primary">Open Users 👤</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 mb-5">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="icon-box">
                            <i class="fa-solid fa-gem"></i>
                        </div>
                        <h5 class="card-title">Inventory</h5>
                        <p class="text-muted">Launch new products, track stock, and update pricing.</p>
                        <a href="/products" class="btn btn-primary">Products 🛒</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 mb-5">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="icon-circle icon-box">
                            <i class="fa-solid fa-diagram-project"></i>
                        </div>
                        <h5 class="card-title">Categories</h5>
                        <p class="text-muted">Organize catalog structure and manage navigation tags.</p>
                        <a href="/categories" class="btn btn-primary">Categories 🏷️</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="text-center mt-5 text-white" style="opacity: 0.9;">
            <div class="mb-2">
                <span class="status-dot"></span> 
                <strong>MarketX Server:</strong> Operational 🟢
            </div>
            <small>Session encrypted &bull; Build 2025.12.19</small>
        </div>

    </div>

</body>
</html>