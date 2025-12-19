<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Categories</title>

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

        @keyframes reveal {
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

        /* ===== GLASS CARD & TABLES ===== */
        .container { max-width: 1100px; padding: 40px 20px; }

        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            padding: 35px;
            border-radius: 30px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
            animation: reveal 0.6s ease-out;
            margin-bottom: 40px;
        }

        .access-denied {
            background: rgba(239, 68, 68, 0.1);
            border: 2px solid #ef4444;
            color: #ef4444;
            padding: 40px;
            border-radius: 20px;
            text-align: center;
        }

        /* ===== FORM GESTURES ===== */
        .form-control {
            border-radius: 12px;
            border: 2px solid #f1f5f9;
            padding: 12px;
            transition: all 0.3s;
        }

        .form-control:focus {
            border-color: #6366f1;
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.1);
        }

        /* ===== TABLE STYLING ===== */
        .table-responsive {
            border-radius: 20px;
            overflow: hidden;
            background: white;
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }

        .table thead { background: #0f172a; color: white; }
        .table thead th { border: none; padding: 18px; font-weight: 600; text-transform: uppercase; font-size: 13px; }
        
        tbody tr { transition: 0.3s; }
        tbody tr:hover { background: #f8fafc; transform: scale(1.005); }

        /* ===== BUTTONS ===== */
        .btn-marketx {
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            color: white; border: none; border-radius: 12px;
            padding: 10px 25px; font-weight: 700; transition: 0.3s;
        }

        .btn-marketx:hover { transform: translateY(-3px); box-shadow: 0 10px 20px rgba(34, 211, 238, 0.4); color: white; }

        .btn-delete {
            background: #fee2e2; color: #ef4444; border: none;
            padding: 6px 15px; border-radius: 8px; font-weight: 600; transition: 0.3s;
        }

        .btn-delete:hover { background: #ef4444; color: white; transform: rotate(-3deg); }

        .btn-dash {
            background: #0f172a; color: white; border-radius: 12px;
            padding: 10px 25px; font-weight: 700; transition: 0.3s;
        }

        .btn-dash:hover { background: #1e293b; color: white; transform: translateX(5px); }

    </style>
</head>
<body>

    <nav class="admin-nav">
        <a href="/" class="nav-logo">
            <i class="fa-solid fa-rocket mr-2" style="color: #fbbf24;"></i> MarketX
        </a>
        <span class="badge badge-pill badge-light p-2 px-3">
            <i class="fa-solid fa-user-shield mr-1"></i> Admin Portal
        </span>
    </nav>

    <div class="container">
        
        <c:if test="${sessionScope.loggedInUser.role != 'ADMIN'}">
            <div class="access-denied">
                <i class="fa-solid fa-triangle-exclamation mb-3" style="font-size: 50px;"></i>
                <h1>Access Denied!</h1>
                <p>Mission aborted. You do not have the clearance for this sector.</p>
                <a href="/" class="btn btn-dark mt-3">Return to Safety</a>
            </div>
        </c:if>

        <c:if test="${sessionScope.loggedInUser.role == 'ADMIN'}">
            
            <div class="text-center mb-5 text-white">
                <h1 style="font-weight: 800;">Category Inventory 🏷️</h1>
                <p style="opacity: 0.9;">Expand the MarketX reach by adding new product sectors.</p>
            </div>

            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger shadow-sm border-0" style="border-radius: 15px;">
                    <i class="fa-solid fa-circle-exclamation mr-2"></i> ${errorMessage}
                </div>
            </c:if>

            <div class="glass-card">
                <h4 class="mb-4" style="font-weight: 700;"><i class="fa-solid fa-plus-circle mr-2 text-primary"></i> Create New Category</h4>
                <form action="/categories/add" method="post">
                    <div class="row">
                        <div class="col-md-5">
                            <div class="form-group">
                                <label class="small font-weight-bold">Category Name</label>
                                <input type="text" id="categoryName" name="name" class="form-control" placeholder="e.g. Electronics" required>
                            </div>
                        </div>
                        <div class="col-md-7">
                            <div class="form-group">
                                <label class="small font-weight-bold">Description</label>
                                <textarea id="categoryDescription" name="description" class="form-control" rows="1" placeholder="Brief overview of items..." required></textarea>
                            </div>
                        </div>
                    </div>
                    <div class="mt-3">
                        <button type="submit" class="btn btn-marketx">Deploy Category <i class="fa-solid fa-paper-plane ml-2"></i></button>
                        <a href="/admin/dashboard" class="btn btn-dash ml-2">Back to Dashboard</a>
                    </div>
                </form>
            </div>

            <div class="glass-card">
                <h4 class="mb-4" style="font-weight: 700;"><i class="fa-solid fa-list-ul mr-2 text-primary"></i> Current Market Sectors</h4>
                <div class="table-responsive">
                    <table class="table mb-0">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Category Name</th>
                                <th>Description</th>
                                <th class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="category" items="${categories}">
                                <tr>
                                    <td class="align-middle"><strong>#${category.id}</strong></td>
                                    <td class="align-middle font-weight-bold">${category.name}</td>
                                    <td class="align-middle text-muted">${category.description}</td>
                                    <td class="text-center align-middle">
                                        <form action="/categories/delete" method="post" onsubmit="return confirm('Secure Delete: Are you sure?')">
                                            <input type="hidden" name="id" value="${category.id}">
                                            <button type="submit" class="btn-delete">
                                                <i class="fa-solid fa-trash mr-1"></i> Delete
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

        </c:if>
    </div>

</body>
</html>