<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Access Portal</title>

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

        @keyframes floating {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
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
            color: #1e293b;
        }

        /* ===== GLASS LOGIN TERMINAL ===== */
        .login-glass-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(15px);
            padding: 50px 40px;
            border-radius: 40px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 40px 80px rgba(0,0,0,0.25);
            width: 100%;
            max-width: 450px;
            animation: floating 6s ease-in-out infinite;
        }

        .brand-logo {
            font-size: 38px;
            font-weight: 800;
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            letter-spacing: -1.5px;
        }

        .subtitle {
            color: #64748b;
            font-size: 14px;
            letter-spacing: 1px;
            text-transform: uppercase;
            font-weight: 600;
            margin-bottom: 40px;
        }

        /* ===== NEON INPUTS ===== */
        .form-group label {
            font-weight: 700;
            font-size: 13px;
            color: #475569;
            margin-left: 5px;
        }

        .input-wrapper {
            position: relative;
            margin-bottom: 25px;
        }

        .input-wrapper i {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            transition: 0.3s;
        }

        .form-control {
            border-radius: 18px;
            padding: 15px 15px 15px 50px;
            height: auto;
            border: 2px solid #f1f5f9;
            background: #f8fafc;
            font-weight: 500;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .form-control:focus {
            border-color: #6366f1;
            background: #fff;
            box-shadow: 0 10px 25px rgba(99, 102, 241, 0.15);
            transform: translateY(-2px);
        }

        .form-control:focus + i {
            color: #6366f1;
        }

        /* ===== BUTTONS ===== */
        .btn-marketx {
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            color: white;
            border: none;
            padding: 16px;
            border-radius: 20px;
            font-weight: 800;
            width: 100%;
            text-transform: uppercase;
            letter-spacing: 2px;
            transition: 0.4s;
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
            margin-top: 10px;
        }

        .btn-marketx:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 35px rgba(34, 211, 238, 0.4);
            filter: brightness(1.05);
        }

        .btn-marketx:active {
            transform: scale(0.96);
        }

        .register-link {
            display: inline-block;
            margin-top: 25px;
            color: #64748b;
            font-weight: 700;
            font-size: 14px;
            text-decoration: none !important;
            transition: 0.3s;
        }

        .register-link:hover {
            color: #6366f1;
            transform: scale(1.05);
        }

        /* Error Alert Styling */
        .alert-marketx {
            background: rgba(239, 68, 68, 0.1);
            border: 1px solid rgba(239, 68, 68, 0.2);
            color: #ef4444;
            border-radius: 15px;
            font-weight: 600;
            font-size: 14px;
            padding: 12px;
        }
    </style>
</head>
<body>

    <div class="login-glass-card text-center">
        <div class="mb-2">
            <i class="fa-solid fa-rocket mb-3" style="font-size: 45px; color: #fbbf24;"></i>
            <div class="brand-logo">MarketX</div>
            <div class="subtitle">Secure Authentication</div>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-marketx mb-4">
                <i class="fa-solid fa-circle-exclamation mr-2"></i> ${error}
            </div>
        </c:if>

        <form action="/login" method="post" class="text-left">
            <div class="form-group">
                <label>User Identity</label>
                <div class="input-wrapper">
                    <input type="text" name="username" class="form-control" placeholder="Enter username" required>
                    <i class="fa-solid fa-user-astronaut"></i>
                </div>
            </div>

            <div class="form-group">
                <label>Access Key</label>
                <div class="input-wrapper">
                    <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                    <i class="fa-solid fa-shield-halved"></i>
                </div>
            </div>

            <button type="submit" class="btn-marketx">
                Initiate Login <i class="fa-solid fa-arrow-right-to-bracket ml-2"></i>
            </button>
        </form>

        <a href="/users/create" class="register-link">
            New here? <span style="color: #6366f1;">Request Credentials</span>
        </a>

        <div class="mt-4 pt-3 border-top" style="opacity: 0.5; font-size: 11px; letter-spacing: 1px; font-weight: 800;">
            &copy; 2025 MARKETX COMMAND CENTER
        </div>
    </div>

</body>
</html>