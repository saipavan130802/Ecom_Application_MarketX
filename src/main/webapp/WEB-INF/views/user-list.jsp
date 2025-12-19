<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Personnel Directory</title>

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

        /* ===== HUD NAVBAR (Consistent with Dashboard) ===== */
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

        /* ===== DIRECTORY CONTAINER ===== */
        .directory-glass {
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(25px);
            border-radius: 40px;
            padding: 40px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 40px 100px rgba(0,0,0,0.15);
            margin-top: 30px;
            margin-bottom: 50px;
        }

        /* ===== TABLE STYLING ===== */
        .market-table {
            border-collapse: separate;
            border-spacing: 0 12px;
        }

        .market-table thead th {
            background: transparent;
            border: none;
            color: #64748b;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            font-weight: 800;
            padding: 15px;
        }

        .market-table tbody tr {
            background: white;
            transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 4px 6px rgba(0,0,0,0.02);
        }

        .market-table tbody tr:hover {
            transform: scale(1.01) translateY(-2px);
            box-shadow: 0 15px 30px rgba(99, 102, 241, 0.1);
        }

        .market-table td {
            vertical-align: middle;
            border: none;
            padding: 18px 15px;
            font-weight: 500;
        }

        .market-table td:first-child { border-radius: 20px 0 0 20px; }
        .market-table td:last-child { border-radius: 0 20px 20px 0; }

        /* ===== ROLE BADGES ===== */
        .badge-role {
            padding: 8px 16px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .role-admin { background: #fef3c7; color: #92400e; border: 1px solid #fcd34d; }
        .role-user { background: #e0f2fe; color: #075985; border: 1px solid #bae6fd; }

        /* ===== ACTION BUTTONS ===== */
        .btn-action {
            width: 38px;
            height: 38px;
            border-radius: 12px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: 0.3s;
            border: none;
        }

        .btn-edit-orb { background: #6366f1; color: white; }
        .btn-edit-orb:hover { background: #4338ca; transform: rotate(15deg); }

        .btn-delete-orb { background: #fee2e2; color: #ef4444; }
        .btn-delete-orb:hover { background: #ef4444; color: white; transform: rotate(-15deg); }

        .btn-nav-custom {
            border-radius: 15px;
            font-weight: 700;
            padding: 12px 25px;
            transition: 0.3s;
        }

        .user-id-pill {
            background: #f1f5f9;
            color: #475569;
            padding: 4px 10px;
            border-radius: 8px;
            font-family: monospace;
            font-size: 13px;
        }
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

    <div class="container directory-glass">
        <div class="d-flex justify-content-between align-items-center mb-5 flex-wrap">
            <div>
                <h1 class="font-weight-800 m-0" style="letter-spacing: -1px;">Personnel Directory</h1>
                <p class="text-muted m-0">Manage system identities and clearance levels.</p>
            </div>
            <div class="mt-3 mt-md-0">
                <a href="/admin/dashboard" class="btn btn-light btn-nav-custom mr-2 shadow-sm">
                    <i class="fa-solid fa-gauge-high mr-2 text-primary"></i> Dashboard
                </a>
                <a href="/users/create" class="btn btn-primary btn-nav-custom shadow-sm" style="background: #6366f1; border: none;">
                    <i class="fa-solid fa-user-plus mr-2"></i> Enroll User
                </a>
            </div>
        </div>

        <div class="table-responsive">
            <table class="table market-table text-center">
                <thead>
                    <tr>
                        <th>Access ID</th>
                        <th>User Identity</th>
                        <th>Clearance</th>
                        <th>Comm Link</th>
                        <th>Digital Mail</th>
                        <th>Operations</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="user" items="${users}">
                        <tr>
                            <td><span class="user-id-pill">#${user.id}</span></td>
                            <td class="text-left">
                                <div class="d-flex align-items-center">
                                    <div class="mr-3" style="width: 35px; height: 35px; background: #f1f5f9; border-radius: 10px; display:flex; align-items:center; justify-content:center;">
                                        <i class="fa-solid fa-user-astronaut text-primary"></i>
                                    </div>
                                    <span class="font-weight-bold">${user.username}</span>
                                </div>
                            </td>
                            <td>
                                <span class="badge-role ${user.role == 'ADMIN' ? 'role-admin' : 'role-user'}">
                                    <i class="fa-solid ${user.role == 'ADMIN' ? 'fa-crown' : 'fa-user'} mr-1"></i> ${user.role}
                                </span>
                            </td>
                            <td class="text-muted">${user.phone_number}</td>
                            <td class="text-muted small">${user.email}</td>
                            <td>
                                <div class="d-flex justify-content-center">
                                    <a href="/users/edit/${user.id}" class="btn-action btn-edit-orb mr-2" title="Modify">
                                        <i class="fa-solid fa-pen-nib"></i>
                                    </a>
                                    <a href="/users/delete/${user.id}" class="btn-action btn-delete-orb" title="Decommission" onclick="return confirm('Initiate Decommission Protocol?')">
                                        <i class="fa-solid fa-trash-can"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <div class="text-center pb-5 text-white" style="opacity: 0.7;">
        <small>&copy; 2025 MarketX Core &bull; Secure Administrative Access</small>
    </div>

</body>
</html>