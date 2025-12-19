<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Discover</title>

    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;800&display=swap" rel="stylesheet">

    <style>
        /* ===== GLOBAL THEME ===== */
        @keyframes meshGradient {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        body {
            margin: 0;
            font-family: 'Outfit', sans-serif;
            background: linear-gradient(-45deg, #6366f1, #22d3ee, #a78bfa, #f43f5e);
            background-size: 400% 400%;
            animation: meshGradient 12s ease infinite;
            min-height: 100vh;
            color: #1e293b;
        }

        /* ===== HUD NAVBAR (Consistent) ===== */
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

        /* ===== SEARCH HUD ===== */
        .search-glass {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(15px);
            padding: 30px;
            border-radius: 30px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            margin-bottom: 50px;
        }

        .search-label {
            font-size: 11px;
            font-weight: 800;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 8px;
            display: block;
        }

        .form-control-custom {
            height: 52px !important;
            border-radius: 15px;
            border: 2px solid #f1f5f9;
            padding: 10px 18px;
            font-weight: 600;
            transition: 0.3s;
            width: 100%;
        }

        .form-control-custom:focus {
            border-color: #6366f1;
            box-shadow: 0 0 15px rgba(99, 102, 241, 0.1);
            outline: none;
        }

        /* ===== PRODUCT ARCHITECTURE ===== */
        .market-card {
            background: rgba(255, 255, 255, 0.98);
            border: none;
            border-radius: 28px;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            height: 100%;
        }

        .market-card:hover {
            transform: translateY(-12px);
            box-shadow: 0 30px 60px rgba(0,0,0,0.15);
        }

        .img-container {
            height: 220px;
            overflow: hidden;
            position: relative;
        }

        .card-img-top {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: 0.6s;
        }

        .market-card:hover .card-img-top { transform: scale(1.1); }

        .price-tag { font-size: 24px; font-weight: 800; color: #6366f1; }

        /* ===== BUTTONS ===== */
        .btn-marketx {
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            color: white !important;
            border: none;
            border-radius: 14px;
            height: 52px;
            padding: 0 25px;
            font-weight: 800;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: 0.3s;
        }

        .btn-reset {
            height: 52px;
            border-radius: 14px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            background: #f1f5f9;
            color: #475569;
            border: none;
            padding: 0 20px;
        }

        .cart-float {
            position: fixed;
            bottom: 30px;
            right: 30px;
            background: #0f172a;
            color: white !important;
            padding: 16px 32px;
            border-radius: 50px;
            font-weight: 800;
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
            z-index: 1000;
            transition: 0.3s;
            text-decoration: none !important;
        }

        /* ===== PAGINATION ===== */
        .page-link-custom {
            width: 48px;
            height: 48px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 15px;
            margin: 0 5px;
            font-weight: 800;
            background: white;
            color: #6366f1;
            text-decoration: none !important;
            transition: 0.3s;
        }

        .page-link-active { background: #6366f1; color: white; }
    </style>
</head>
<body>

    <nav class="admin-nav">
        <a href="/" class="nav-logo">
            <i class="fa-solid fa-rocket mr-3" style="color: #fbbf24;"></i> MarketX
        </a>
        <div class="d-flex align-items-center">
            <c:if test="${loggedInUser.role == 'ADMIN'}">
                <a href="/admin/dashboard" class="btn btn-outline-light mr-3 border-0 font-weight-bold">
                    <i class="fa-solid fa-gauge-high mr-2"></i> Dashboard
                </a>
            </c:if>
            <a href="/logout" class="btn-signout">
                <i class="fa-solid fa-power-off mr-2"></i> Exit
            </a>
        </div>
    </nav>

    <div class="container py-5">
        <h1 class="text-center text-white font-weight-800 mb-5" style="font-size: 3rem;">Marketplace Hub</h1>

        <div class="search-glass">
            <form action="/products" method="get" class="row align-items-end">
                <div class="col-lg-3 col-md-4 mb-3 mb-md-0">
                    <label class="search-label">Category Filter</label>
                    <select name="categoryId" class="form-control-custom">
                        <option value="">All Items</option>
                        <c:forEach var="category" items="${categories}">
                            <option value="${category.id}" ${param.categoryId == category.id ? 'selected' : ''}>
                                ${category.name}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-lg-6 col-md-5 mb-3 mb-md-0">
                    <label class="search-label">Product Search</label>
                    <input type="text" name="name" value="${param.name}" class="form-control-custom" placeholder="Search by name or keyword...">
                </div>
                <div class="col-lg-3 col-md-3 text-md-right text-center">
                    <button type="submit" class="btn btn-marketx">
                        <i class="fa-solid fa-magnifying-glass mr-2"></i>Search
                    </button>
                    <a href="/products" class="btn btn-reset ml-2">Reset</a>
                </div>
            </form>
        </div>

        <c:if test="${loggedInUser.role == 'ADMIN'}">
            <div class="mb-5 d-flex justify-content-between align-items-center bg-white p-3 rounded-pill shadow-sm border">
                <span class="ml-4 font-weight-bold text-primary"><i class="fa-solid fa-user-shield mr-2"></i> Administrative Access Only</span>
                <div class="mr-2">
                    <a href="/products/add" class="btn btn-success rounded-pill font-weight-bold px-4">Add New Asset</a>
                </div>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty productPage.content}">
                <div class="row">
                    <c:forEach var="product" items="${productPage.content}">
                        <div class="col-lg-4 col-md-6 mb-5">
                            <div class="card market-card">
                                <div class="img-container">
                                    <img src="${product.imagePath}" class="card-img-top" alt="${product.name}">
                                </div>
                                <div class="card-body p-4">
                                    <h5 class="font-weight-800 mb-2">${product.name}</h5>
                                    <p class="text-muted small" style="height: 40px; overflow: hidden;">${product.description}</p>
                                    
                                    <div class="d-flex justify-content-between align-items-center mt-4">
                                        <span class="price-tag">₹${product.price}</span>
                                        
                                        <c:if test="${loggedInUser.role != 'ADMIN'}">
                                            <form action="/cart/add" method="post" class="d-flex align-items-center">
                                                <input type="hidden" name="productId" value="${product.id}">
                                                <input type="number" name="quantity" value="1" min="1" 
                                                       class="form-control-sm mr-2 border-0 bg-light rounded-pill text-center font-weight-bold" 
                                                       style="width: 50px; height: 35px;">
                                                <button type="submit" class="btn btn-marketx btn-sm" style="height: 40px; width: 40px; border-radius: 50%; padding: 0;">
                                                    <i class="fa-solid fa-cart-plus"></i>
                                                </button>
                                            </form>
                                        </c:if>
                                    </div>

                                    <c:if test="${loggedInUser.role == 'ADMIN'}">
                                        <div class="mt-4 pt-3 border-top d-flex gap-2">
                                            <a href="/products/edit/${product.id}" class="btn btn-warning btn-sm flex-grow-1 font-weight-bold rounded-pill">Edit</a>
                                            <a href="/products/delete/${product.id}" class="btn btn-danger btn-sm flex-grow-1 font-weight-bold rounded-pill ml-2">Delete</a>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <c:if test="${totalPages > 1}">
                    <div class="d-flex justify-content-center mt-4 pb-5">
                        <c:if test="${currentPage > 0}">
                            <a href="/products?page=${currentPage - 1}" class="page-link-custom"><i class="fa-solid fa-chevron-left"></i></a>
                        </c:if>
                        
                        <c:forEach var="i" begin="0" end="${totalPages - 1}">
                            <a href="/products?page=${i}" class="page-link-custom ${currentPage == i ? 'page-link-active' : ''}">${i + 1}</a>
                        </c:forEach>
                        
                        <c:if test="${currentPage < totalPages - 1}">
                            <a href="/products?page=${currentPage + 1}" class="page-link-custom"><i class="fa-solid fa-chevron-right"></i></a>
                        </c:if>
                    </div>
                </c:if>
            </c:when>
            <c:otherwise>
                <div class="text-center py-5 text-white">
                    <i class="fa-solid fa-magnifying-glass-chart mb-4" style="font-size: 80px; opacity: 0.3;"></i>
                    <h2 class="font-weight-800">No Assets Found</h2>
                    <p class="opacity-75">Adjust your filters or search terms and try again.</p>
                    <a href="/products" class="btn btn-light mt-4 px-5 rounded-pill font-weight-bold">Refresh Feed</a>
                </div>
            </c:otherwise>
        </c:choose>

        <c:if test="${loggedInUser.role != 'ADMIN'}">
            <a href="/cart" class="cart-float">
                <i class="fa-solid fa-shopping-bag mr-2"></i> Secure Cart
            </a>
        </c:if>
    </div>

    <div class="text-center pb-5 text-white" style="opacity: 0.6;">
        <small>&copy; 2025 MarketX &bull; Discover the Future</small>
    </div>

</body>
</html>