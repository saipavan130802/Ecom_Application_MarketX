<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Edit Product</title>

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

        @keyframes slideInRight {
            from { opacity: 0; transform: translateX(30px); }
            to { opacity: 1; transform: translateX(0); }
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

        /* ===== EDIT CARD DESIGN ===== */
        .container { max-width: 1000px; padding: 40px 20px; }

        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 35px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 25px 50px rgba(0,0,0,0.2);
            animation: slideInRight 0.7s cubic-bezier(0.23, 1, 0.32, 1);
        }

        h2 { font-weight: 800; color: #0f172a; }

        /* ===== IMAGE PREVIEW GESTURE ===== */
        .preview-box {
            background: #f1f5f9;
            border-radius: 20px;
            padding: 15px;
            text-align: center;
            border: 2px solid #e2e8f0;
            transition: 0.4s;
        }
        .preview-box:hover {
            transform: scale(1.05) rotate(2deg);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
            border-color: #6366f1;
        }
        .current-img {
            width: 100%;
            max-width: 200px;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }

        /* ===== FORM INPUTS ===== */
        .form-group label { font-weight: 700; color: #475569; font-size: 14px; }

        .form-control {
            border-radius: 14px;
            padding: 12px 18px;
            border: 2px solid #f1f5f9;
            background: #f8fafc;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #6366f1;
            background: white;
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.1);
            transform: translateY(-2px);
        }

        /* ===== BUTTONS ===== */
        .btn-update {
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            color: white; border: none; border-radius: 15px;
            padding: 14px 30px; font-weight: 800; text-transform: uppercase;
            letter-spacing: 1px; transition: 0.3s; width: 100%;
        }
        .btn-update:hover { transform: translateY(-4px); box-shadow: 0 12px 25px rgba(34, 211, 238, 0.4); filter: brightness(1.1); }
        .btn-update:active { transform: scale(0.96); }

        .btn-cancel {
            background: transparent; color: #94a3b8; border: 2px solid #e2e8f0;
            border-radius: 15px; padding: 12px 30px; font-weight: 700;
            transition: 0.3s; text-decoration: none !important; display: block; text-align: center;
        }
        .btn-cancel:hover { background: #fee2e2; color: #ef4444; border-color: #ef4444; }

    </style>
</head>
<body>

    <nav class="admin-nav">
        <a href="/" class="nav-logo">
            <i class="fa-solid fa-rocket mr-2" style="color: #fbbf24;"></i> MarketX
        </a>
        <span class="text-white small font-weight-bold">
            <i class="fa-solid fa-pen-to-square mr-1"></i> Editor Mode
        </span>
    </nav>

    <div class="container">
        <div class="glass-card">
            <div class="row align-items-center mb-4">
                <div class="col-md-8">
                    <h2>Edit Product Details</h2>
                    <p class="text-muted">Modify inventory parameters for <strong>${product.name}</strong></p>
                </div>
                <div class="col-md-4 text-right">
                    <span class="badge badge-primary p-2">ID: #${product.id}</span>
                </div>
            </div>

            <form action="/products/edit/${product.id}" method="post" enctype="multipart/form-data">
                <input type="hidden" name="id" value="${product.id}">

                <div class="row">
                    <div class="col-md-7">
                        <div class="form-group">
                            <label><i class="fa-solid fa-layer-group mr-2"></i> Category Sector</label>
                            <select id="category" name="categoryId" class="form-control" required>
                                <option value="" <c:if test="${product.category == null}">selected</c:if>>Unassigned</option>
                                <c:forEach var="category" items="${categories}">
                                    <option value="${category.id}" <c:if test="${category.id == product.category.id}">selected</c:if>>
                                        ${category.name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label><i class="fa-solid fa-tag mr-2"></i> Product Name</label>
                            <input type="text" name="name" class="form-control" value="${product.name}" required>
                        </div>

                        <div class="form-group">
                            <label><i class="fa-solid fa-align-left mr-2"></i> Description</label>
                            <textarea name="description" class="form-control" rows="4" required>${product.description}</textarea>
                        </div>

                        <div class="form-group">
                            <label><i class="fa-solid fa-coins mr-2"></i> Valuation (Price)</label>
                            <input type="number" name="price" class="form-control" value="${product.price}" step="0.01" required>
                        </div>
                    </div>

                    <div class="col-md-5">
                        <label><i class="fa-solid fa-image mr-2"></i> Asset Preview</label>
                        <div class="preview-box mb-4">
                            <img src="${product.imagePath}" alt="${product.name}" class="current-img">
                            <div class="mt-2 small text-muted">Current Visual Asset</div>
                        </div>

                        <div class="form-group">
                            <label>Swap Image Asset</label>
                            <input type="file" name="imageFile" class="form-control-file border p-2 w-100" style="border-radius:10px;">
                            <small class="text-info font-italic">System will retain current image if left empty.</small>
                        </div>

                        <div class="mt-5">
                            <button type="submit" class="btn-update mb-3">
                                Save Changes <i class="fa-solid fa-floppy-disk ml-2"></i>
                            </button>
                            <a href="/products" class="btn-cancel">Discard Changes</a>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </div>

</body>
</html>