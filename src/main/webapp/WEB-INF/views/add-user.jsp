<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Add User</title>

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

        @keyframes slideInUp {
            0% { opacity: 0; transform: translateY(30px); }
            100% { opacity: 1; transform: translateY(0); }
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

        .btn-nav-back {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 8px 20px;
            border-radius: 12px;
            font-weight: 600;
            transition: 0.3s;
            text-decoration: none !important;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .btn-nav-back:hover { background: white; color: #6366f1; }

        /* ===== GLASS FORM CARD ===== */
        .container { max-width: 550px; margin-top: 50px; }

        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            padding: 50px 40px;
            border-radius: 35px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 25px 50px rgba(0,0,0,0.2);
            animation: slideInUp 0.8s cubic-bezier(0.23, 1, 0.32, 1);
        }

        .icon-header {
            font-size: 45px;
            color: #6366f1;
            margin-bottom: 15px;
            display: block;
        }

        h2 { font-weight: 800; color: #0f172a; margin-bottom: 8px; }
        .subtitle { color: #64748b; margin-bottom: 35px; font-size: 15px; }

        /* ===== FORM INPUT GESTURES ===== */
        .form-group label {
            font-weight: 600;
            color: #475569;
            font-size: 14px;
            margin-left: 5px;
        }

        .input-group-custom {
            position: relative;
            margin-bottom: 25px;
        }

        .form-control {
            border-radius: 16px;
            padding: 14px 20px 14px 45px;
            height: auto;
            border: 2px solid #f1f5f9;
            background: #f8fafc;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .form-control:focus {
            border-color: #6366f1;
            background: #fff;
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.1);
            transform: translateY(-2px);
        }

        .input-icon {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            z-index: 10;
            transition: 0.3s;
        }

        .form-control:focus + .input-icon { color: #6366f1; }

        /* ===== BUTTONS ===== */
        .btn-submit {
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            color: white;
            border: none;
            padding: 16px;
            border-radius: 18px;
            font-weight: 800;
            width: 100%;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
            margin-top: 10px;
        }

        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(34, 211, 238, 0.4);
            filter: brightness(1.05);
        }

        .btn-submit:active { transform: scale(0.96); }

        .back-link {
            display: inline-block;
            margin-top: 25px;
            color: #64748b;
            font-weight: 600;
            text-decoration: none !important;
            transition: 0.3s;
        }

        .back-link:hover { color: #6366f1; transform: translateX(-3px); }

    </style>
</head>
<body>

    <nav class="admin-nav">
        <a href="/" class="nav-logo">
            <i class="fa-solid fa-rocket mr-2" style="color: #fbbf24;"></i> MarketX
        </a>
        <a href="/users" class="btn-nav-back">
            <i class="fa-solid fa-users mr-2"></i> User List
        </a>
    </nav>

    <div class="container text-center">
        <div class="glass-card text-left">
            <div class="text-center">
                <i class="fa-solid fa-user-plus icon-header"></i>
                <h2>Create Profile</h2>
                <p class="subtitle">Assign credentials and system roles</p>
            </div>

            <form action="/register" method="post">
                
                <div class="form-group">
                    <label for="username">User Identity</label>
                    <div class="input-group-custom">
                        <i class="fa-solid fa-at input-icon"></i>
                        <input type="text" id="username" name="username" class="form-control" placeholder="Choose a username" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="password">Security Key</label>
                    <div class="input-group-custom">
                        <i class="fa-solid fa-shield-halved input-icon"></i>
                        <input type="password" id="password" name="password" class="form-control" placeholder="••••••••" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="role">System Access Level</label>
                    <div class="input-group-custom">
                        <i class="fa-solid fa-user-shield input-icon"></i>
                        <select id="role" name="role" class="form-control" required>
                            <option value="USER">Standard User</option>
                            <option value="ADMIN">System Administrator</option>
                        </select>
                    </div>
                </div>

                <button type="submit" class="btn-submit">
                    Activate User <i class="fa-solid fa-circle-check ml-2"></i>
                </button>
            </form>

            <div class="text-center">
                <a href="/login" class="back-link">
                    <i class="fa-solid fa-arrow-left-long mr-2"></i> Return to Login
                </a>
            </div>
        </div>
    </div>

</body>
</html>