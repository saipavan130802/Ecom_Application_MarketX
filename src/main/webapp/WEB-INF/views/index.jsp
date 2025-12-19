<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="refresh" content="1; URL=/login" />
    <title>MarketX | Redirecting</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* ===== THEME ANIMATIONS ===== */
        @keyframes meshGradient {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; transform: scale(1); }
            50% { opacity: 0.7; transform: scale(0.95); }
        }

        /* ===== BASE STYLES ===== */
        body {
            margin: 0;
            padding: 0;
            font-family: 'Outfit', sans-serif;
            background: linear-gradient(-45deg, #6366f1, #22d3ee, #a78bfa, #f43f5e);
            background-size: 400% 400%;
            animation: meshGradient 12s ease infinite;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            color: white;
        }

        .redirect-container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            padding: 40px 60px;
            border-radius: 30px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            text-align: center;
            box-shadow: 0 25px 50px rgba(0,0,0,0.15);
        }

        .loader-icon {
            font-size: 50px;
            margin-bottom: 20px;
            display: inline-block;
            animation: spin 2s linear infinite;
            background: linear-gradient(135deg, #ffffff, #22d3ee);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .logo-text {
            font-weight: 800;
            font-size: 28px;
            letter-spacing: -1px;
            margin-bottom: 10px;
            display: block;
        }

        .status-text {
            font-size: 14px;
            opacity: 0.8;
            letter-spacing: 1px;
            text-transform: uppercase;
            animation: pulse 1.5s ease-in-out infinite;
        }

        .fallback-link {
            display: block;
            margin-top: 25px;
            color: white;
            font-size: 12px;
            text-decoration: underline;
            opacity: 0.5;
            transition: 0.3s;
        }

        .fallback-link:hover { opacity: 1; }
    </style>
</head>
<body>

    <div class="redirect-container">
        <div class="loader-icon">
            <i class="fa-solid fa-circle-notch"></i>
        </div>
        
        <span class="logo-text">MarketX</span>
        <div class="status-text">Establishing Secure Connection...</div>

        <a href="/login" class="fallback-link">Click here if not redirected automatically</a>
    </div>

</body>
</html>