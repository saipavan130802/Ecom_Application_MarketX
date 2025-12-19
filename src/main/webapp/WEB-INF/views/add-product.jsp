<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Add Product</title>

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

        @keyframes popIn {
            0% { opacity: 0; transform: scale(0.95) translateY(20px); }
            100% { opacity: 1; transform: scale(1) translateY(0); }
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
            padding-bottom: 50px;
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
        
        .btn-back {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 8px 20px;
            border-radius: 12px;
            font-weight: 600;
            transition: 0.3s;
            text-decoration: none !important;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .btn-back:hover { background: white; color: #6366f1; transform: translateX(-5px); }

        /* ===== FORM CARD ===== */
        .container { max-width: 700px; margin-top: 40px; }

        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            padding: 45px;
            border-radius: 35px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 25px 50px rgba(0,0,0,0.2);
            animation: popIn 0.7s cubic-bezier(0.23, 1, 0.32, 1);
        }

        h2 { font-weight: 800; color: #0f172a; margin-bottom: 30px; }

        /* ===== INPUT GESTURES ===== */
        .form-group label {
            font-weight: 600;
            color: #475569;
            margin-left: 5px;
            font-size: 14px;
        }

        .form-control {
            border-radius: 15px;
            padding: 12px 20px;
            height: auto;
            border: 2px solid #e2e8f0;
            transition: all 0.3s ease;
            background: #f8fafc;
        }

        .form-control:focus {
            border-color: #6366f1;
            box-shadow: 0 0 15px rgba(99, 102, 241, 0.2);
            transform: translateY(-2px);
            background: white;
        }

        /* File Input Styling */
        .custom-file-upload {
            border: 2px dashed #cbd5e1;
            padding: 20px;
            border-radius: 15px;
            text-align: center;
            cursor: pointer;
            transition: 0.3s;
            display: block;
            background: #f1f5f9;
        }

        .custom-file-upload:hover { border-color: #22d3ee; background: #ecfeff; }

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
            margin-top: 20px;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
        }

        .btn-submit:hover {
            transform: translateY(-4px);
            box-shadow: 0 15px 30px rgba(34, 211, 238, 0.5);
            filter: brightness(1.1);
        }

        .btn-submit:active { transform: scale(0.95); }

        .icon-header {
            font-size: 40px;
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

    <nav class="admin-nav">
        <a href="/" class="nav-logo">
            <i class="fa-solid fa-rocket mr-2" style="color: #fbbf24;"></i> MarketX
        </a>
        <a href="/products" class="btn-back">
            <i class="fa-solid fa-arrow-left mr-2"></i> Back to Products
        </a>
    </nav>

    <div class="container text-center">
        <div class="glass-card text-left">
            <div class="text-center">
                <i class="fa-solid fa-circle-plus icon-header"></i>
                <h2>Add New Product</h2>
            </div>

            <form action="/products/add" method="post" enctype="multipart/form-data">
                
                <div class="form-group">
                    <label for="category"><i class="fa-solid fa-layer-group mr-1"></i> Category</label>
                    <select id="category" name="categoryId" class="form-control" required>
                        <option value="" disabled selected>Select a category</option>
                        <c:forEach var="category" items="${categories}">
                            <option value="${category.id}">${category.name}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label for="name"><i class="fa-solid fa-tag mr-1"></i> Product Name</label>
                    <input type="text" id="name" name="name" class="form-control" placeholder="Enter product name" required>
                </div>

                <div class="form-group">
                    <label for="description"><i class="fa-solid fa-align-left mr-1"></i> Description</label>
                    <textarea id="description" name="description" class="form-control" rows="3" placeholder="Tell us about the product..." required></textarea>
                </div>

                <div class="form-group">
                    <label for="price"><i class="fa-solid fa-dollar-sign mr-1"></i> Price</label>
                    <input type="number" id="price" name="price" class="form-control" step="0.01" placeholder="0.00" required>
                </div>

                <div class="form-group">
                    <label><i class="fa-solid fa-image mr-1"></i> Product Image</label>
                    <label for="imageFile" class="custom-file-upload">
                        <i class="fa-solid fa-cloud-arrow-up mb-2" style="font-size: 24px; color: #6366f1;"></i>
                        <p class="mb-0 text-muted" id="fileName">Click to upload or drag image</p>
                    </label>
                    <input type="file" name="imageFile" id="imageFile" class="form-control-file" style="display:none;" onchange="displayFileName()">
                </div>

                <button type="submit" class="btn-submit">
                    Create Product <i class="fa-solid fa-paper-plane ml-2"></i>
                </button>
            </form>
        </div>
    </div>

    <script>
        // Smooth gesture to show filename when selected
        function displayFileName() {
            const input = document.getElementById('imageFile');
            const label = document.getElementById('fileName');
            if (input.files.length > 0) {
                label.innerHTML = "Selected: <strong>" + input.files[0].name + "</strong>";
                label.style.color = "#22d3ee";
            }
        }
    </script>

</body>
</html>