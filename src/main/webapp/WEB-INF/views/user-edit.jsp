<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Modify Identity</title>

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

        @keyframes scanline {
            0% { top: 0%; }
            100% { top: 100%; }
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
            padding: 40px 20px;
        }

        /* ===== EDIT PROFILE CARD ===== */
        .edit-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 40px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 40px 100px rgba(0,0,0,0.25);
            width: 100%;
            max-width: 600px;
            padding: 50px;
            position: relative;
            overflow: hidden;
        }

        /* Profile Header Design */
        .profile-badge {
            width: 100px;
            height: 100px;
            background: #f1f5f9;
            border-radius: 30px;
            margin: 0 auto 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            color: #6366f1;
            border: 2px solid #e2e8f0;
            position: relative;
        }

        .role-indicator {
            position: absolute;
            bottom: -5px;
            right: -5px;
            width: 25px;
            height: 25px;
            border-radius: 50%;
            background: ${user.role == 'ADMIN' ? '#f59e0b' : '#10b981'};
            border: 4px solid white;
        }

        .header-text h2 { font-weight: 800; color: #0f172a; margin-bottom: 5px; }
        .header-text p { color: #64748b; font-size: 14px; margin-bottom: 35px; }

        /* ===== INPUT STYLING ===== */
        .form-group label {
            font-weight: 800;
            font-size: 11px;
            color: #94a3b8;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            margin-left: 5px;
        }

        .input-group-custom {
            position: relative;
            margin-bottom: 20px;
        }

        .input-group-custom i {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #cbd5e1;
            transition: 0.3s;
        }

        .form-control-custom {
            width: 100%;
            border-radius: 18px;
            padding: 14px 15px 14px 50px;
            border: 2px solid #f1f5f9;
            background: #f8fafc;
            font-weight: 600;
            color: #1e293b;
            transition: all 0.3s;
        }

        .form-control-custom:focus {
            outline: none;
            border-color: #6366f1;
            background: white;
            box-shadow: 0 10px 25px rgba(99, 102, 241, 0.1);
        }

        .form-control-custom:focus + i { color: #6366f1; }

        /* ===== BUTTONS ===== */
        .btn-update {
            background: linear-gradient(135deg, #0f172a, #334155);
            color: white;
            border: none;
            padding: 18px;
            border-radius: 20px;
            font-weight: 800;
            width: 100%;
            text-transform: uppercase;
            letter-spacing: 2px;
            transition: 0.4s;
            margin-top: 15px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }

        .btn-update:hover {
            transform: translateY(-4px);
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            box-shadow: 0 15px 30px rgba(99, 102, 241, 0.3);
            color: white;
        }

        .btn-back {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: #94a3b8;
            font-weight: 700;
            font-size: 13px;
            text-decoration: none !important;
            transition: 0.3s;
        }

        .btn-back:hover { color: #ef4444; }

    </style>
</head>
<body>

<div class="edit-card">
    <div class="text-center header-text">
        <div class="profile-badge">
            <i class="fa-solid fa-user-gear"></i>
            <div class="role-indicator"></div>
        </div>
        <h2>Modify Identity</h2>
        <p>Updating Personnel File for <strong>${user.username}</strong></p>
    </div>

    <form action="/users/update/${user.id}" method="post">
        <div class="form-group">
            <label>System Alias</label>
            <div class="input-group-custom">
                <input type="text" name="username" class="form-control-custom" value="${user.username}" required>
                <i class="fa-solid fa-id-badge"></i>
            </div>
        </div>

        <div class="form-group">
            <label>Access Key (Password)</label>
            <div class="input-group-custom">
                <input type="password" name="password" class="form-control-custom" value="${user.password}" required>
                <i class="fa-solid fa-lock-open"></i>
            </div>
        </div>

        <div class="form-group">
            <label>Clearance Level</label>
            <div class="input-group-custom">
                <select name="role" class="form-control-custom" required>
                    <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>Standard User</option>
                    <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>System Admin</option>
                </select>
                <i class="fa-solid fa-shield-halved"></i>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6">
                <div class="form-group">
                    <label>Mobile Comms</label>
                    <div class="input-group-custom">
                        <input type="text" name="phone_number" class="form-control-custom" value="${user.phone_number}" required>
                        <i class="fa-solid fa-mobile-screen"></i>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label>Digital Mail</label>
                    <div class="input-group-custom">
                        <input type="email" name="email" class="form-control-custom" value="${user.email}" required>
                        <i class="fa-solid fa-envelope-open"></i>
                    </div>
                </div>
            </div>
        </div>

        <button type="submit" class="btn-update">
            Synchronize Data <i class="fa-solid fa-rotate ml-2"></i>
        </button>
    </form>

    <a href="/users" class="btn-back">
        <i class="fa-solid fa-chevron-left mr-2"></i> Return to Registry
    </a>
</div>

</body>
</html>