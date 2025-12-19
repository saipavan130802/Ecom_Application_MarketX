<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Join the Fleet</title>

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

        @keyframes entrance {
            from { opacity: 0; transform: translateY(20px); }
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
            display: flex;
            flex-direction: column; /* Changed to allow navbar at top */
            padding-bottom: 40px;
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
            text-decoration: none !important;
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
        }

        /* ===== REGISTRATION GLASS CARD ===== */
        .form-wrapper {
            flex-grow: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .onboarding-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(20px);
            border-radius: 40px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 40px 100px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 850px;
            padding: 50px;
            animation: entrance 0.7s cubic-bezier(0.23, 1, 0.32, 1);
        }

        .brand-header h1 { font-weight: 800; color: #0f172a; margin-bottom: 5px; }
        .brand-header p { color: #64748b; font-weight: 500; margin-bottom: 40px; }

        /* ===== FORM UI ===== */
        .form-group label {
            font-weight: 700;
            font-size: 11px;
            color: #475569;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 8px;
            display: block;
        }

        .input-group-custom {
            position: relative;
            margin-bottom: 25px;
        }

        .input-group-custom i {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            transition: 0.3s;
            z-index: 5;
        }

        .form-control-custom {
            width: 100%;
            border-radius: 18px;
            padding: 14px 15px 14px 50px;
            border: 2px solid #f1f5f9;
            background: #f8fafc;
            font-weight: 500;
            transition: all 0.3s;
        }

        .form-control-custom:focus {
            outline: none;
            border-color: #6366f1;
            background: white;
            box-shadow: 0 10px 25px rgba(99, 102, 241, 0.1);
        }

        .form-control-custom:focus + i { color: #6366f1; }

        .btn-register {
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            color: white;
            border: none;
            padding: 16px 40px;
            border-radius: 20px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            transition: 0.4s;
            width: 100%;
            margin-top: 10px;
            box-shadow: 0 15px 30px rgba(99, 102, 241, 0.3);
        }

        .btn-register:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(34, 211, 238, 0.4);
            color: white;
        }

        .btn-login-alt {
            display: inline-block;
            margin-top: 25px;
            color: #64748b;
            font-weight: 700;
            font-size: 14px;
            text-decoration: none !important;
        }

        .alert-marketx {
            background: #fee2e2;
            color: #ef4444;
            border: none;
            border-radius: 15px;
            font-weight: 700;
            margin-bottom: 30px;
        }
    </style>
</head>
<body>

    <nav class="admin-nav">
        <a href="/admin/dashboard" class="nav-logo">
            <i class="fa-solid fa-rocket mr-3" style="color: #fbbf24;"></i> MarketX
        </a>
        <a href="/logout" class="btn-signout">
            <i class="fa-solid fa-power-off mr-2"></i> Exit
        </a>
    </nav>

    <div class="form-wrapper">
        <div class="onboarding-card">
            <div class="brand-header text-center">
                <i class="fa-solid fa-user-plus mb-3" style="font-size: 40px; color: #6366f1;"></i>
                <h1>Enroll Identity</h1>
                <p>Create a profile to access the secure marketplace.</p>
            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-marketx text-center p-3">
                    <i class="fa-solid fa-triangle-exclamation mr-2"></i> ${error}
                </div>
            </c:if>

            <form action="/users/create" method="post">
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label>Username</label>
                            <div class="input-group-custom">
                                <input type="text" name="username" class="form-control-custom" placeholder="SpaceCowboy88" required 
                                       value="${user.username != null ? user.username : ''}">
                                <i class="fa-solid fa-at"></i>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Access Password</label>
                            <div class="input-group-custom">
                                <input type="password" name="password" class="form-control-custom" placeholder="••••••••" required>
                                <i class="fa-solid fa-key"></i>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Personnel Role</label>
                            <div class="input-group-custom">
                                <select name="role" class="form-control-custom" required style="appearance: none;">
                                    <option value="USER" <c:if test="${user.role == 'USER'}">selected</c:if>>Standard User</option>
                                    <option value="ADMIN" <c:if test="${user.role == 'ADMIN'}">selected</c:if>>System Admin</option>
                                </select>
                                <i class="fa-solid fa-user-gear"></i>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="form-group">
                            <label>Contact (Phone)</label>
                            <div class="input-group-custom">
                                <input type="text" name="phone_number" class="form-control-custom" placeholder="+91 00000 00000" required
                                       value="${user.phone_number != null ? user.phone_number : ''}">
                                <i class="fa-solid fa-phone"></i>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Digital Mail (Email)</label>
                            <div class="input-group-custom">
                                <input type="email" name="email" class="form-control-custom" placeholder="name@domain.com" required
                                       value="${user.email != null ? user.email : ''}">
                                <i class="fa-solid fa-envelope"></i>
                            </div>
                        </div>

                        <div class="mt-4 pt-2">
                            <button type="submit" class="btn-register">
                                Create Identity <i class="fa-solid fa-id-card ml-2"></i>
                            </button>
                        </div>
                    </div>
                </div>
            </form>

            <div class="text-center">
                <a href="/login" class="btn-login-alt">
                    Already have an identity? <span style="color: #6366f1;">Return to Port</span>
                </a>
            </div>
        </div>
    </div>

</body>
</html>