<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketX | Your Cart</title>

    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;800&display=swap" rel="stylesheet">
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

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

        /* ===== CART GLASS CARD ===== */
        .container { max-width: 1000px; padding: 40px 20px; }

        .glass-card {
            background: rgba(255, 255, 255, 0.9);
            padding: 40px;
            border-radius: 35px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 25px 50px rgba(0,0,0,0.2);
            animation: slideInUp 0.7s cubic-bezier(0.23, 1, 0.32, 1);
        }

        .table-responsive {
            border-radius: 20px;
            overflow: hidden;
            margin-top: 20px;
        }

        .table { background: white; margin-bottom: 0; }
        .thead-dark th { background: #0f172a; border: none; font-weight: 600; text-transform: uppercase; font-size: 13px; letter-spacing: 1px; }

        /* Row Hover Gesture */
        tbody tr { transition: 0.3s; }
        tbody tr:hover { background: #f8fafc; transform: scale(1.01); }

        /* ===== INPUTS & BUTTONS ===== */
        .qty-input {
            width: 70px;
            border-radius: 10px;
            border: 2px solid #e2e8f0;
            padding: 5px 10px;
            font-weight: 600;
            transition: 0.3s;
        }
        .qty-input:focus { border-color: #6366f1; outline: none; box-shadow: 0 0 10px rgba(99, 102, 241, 0.2); }

        .btn-update { background: #6366f1; color: white; border-radius: 10px; border: none; padding: 5px 15px; font-weight: 600; transition: 0.3s; }
        .btn-update:hover { background: #4f46e5; transform: translateY(-2px); }

        .btn-remove { background: #fee2e2; color: #ef4444; border-radius: 10px; border: none; padding: 5px 15px; font-weight: 600; transition: 0.3s; }
        .btn-remove:hover { background: #ef4444; color: white; transform: rotate(3deg); }

        /* Total Section */
        .total-box {
            background: #f1f5f9;
            padding: 20px 30px;
            border-radius: 20px;
            margin-top: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .total-amount { font-size: 28px; font-weight: 800; color: #0f172a; }

        .btn-checkout {
            background: linear-gradient(135deg, #6366f1, #22d3ee);
            color: white;
            border: none;
            padding: 18px 45px;
            border-radius: 20px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 10px 20px rgba(34, 211, 238, 0.3);
        }

        .btn-checkout:hover { transform: translateY(-5px) scale(1.05); box-shadow: 0 15px 30px rgba(34, 211, 238, 0.5); color: white; }
        .btn-checkout:active { transform: scale(0.95); }

        .empty-cart-state { padding: 60px 20px; }
        .empty-cart-state i { font-size: 80px; color: #cbd5e1; margin-bottom: 20px; }

    </style>
</head>
<body>

    <nav class="admin-nav">
        <a href="/" class="nav-logo">
            <i class="fa-solid fa-rocket mr-2" style="color: #fbbf24;"></i> MarketX
        </a>
        <a href="/products" class="btn-checkout" style="padding: 8px 20px; font-size: 14px; text-decoration: none;">
            Shop More 🛒
        </a>
    </nav>

    <div class="container">
        <div class="glass-card">
            <h1 class="text-center font-weight-800 mb-4" style="color: #0f172a;">Your Command Cart 📦</h1>

            <c:if test="${not empty cartItems}">
                <div class="table-responsive">
                    <table class="table">
                        <thead class="thead-dark">
                            <tr>
                                <th>Product</th>
                                <th>Price</th>
                                <th>Quantity</th>
                                <th>Subtotal</th>
                                <th class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="item" items="${cartItems}">
                                <tr>
                                    <td class="align-middle"><strong>${item.product.name}</strong></td>
                                    <td class="align-middle">$${item.price}</td>
                                    <td class="align-middle">
                                        <form action="/cart/update" method="post" class="d-flex align-items-center">
                                            <input type="hidden" name="productId" value="${item.product.id}">
                                            <input type="number" name="quantity" value="${item.quantity}" min="0" class="qty-input mr-2">
                                            <button type="submit" class="btn-update"><i class="fa-solid fa-arrows-rotate"></i></button>
                                        </form>
                                    </td>
                                    <td class="align-middle font-weight-bold" style="color: #6366f1;">
                                        $${item.price * item.quantity}
                                    </td>
                                    <td class="text-center align-middle">
                                        <form action="/cart/update" method="post">
                                            <input type="hidden" name="productId" value="${item.product.id}">
                                            <input type="hidden" name="quantity" value="0">
                                            <button type="submit" class="btn-remove">
                                                <i class="fa-solid fa-trash-can mr-1"></i> Remove
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

                <div class="total-box">
                    <div>
                        <span class="text-muted d-block text-uppercase small font-weight-bold">Grand Total</span>
                        <span class="total-amount">${totalPrice}</span>
                    </div>
                    <button id="checkoutButton" class="btn-checkout">
                        Proceed to Checkout <i class="fa-solid fa-credit-card ml-2"></i>
                    </button>
                </div>
            </c:if>

            <c:if test="${empty cartItems}">
                <div class="empty-cart-state text-center">
                    <i class="fa-solid fa-cart-shopping"></i>
                    <h3>Your cart is empty</h3>
                    <p class="text-muted">Looks like you haven't added anything to your mission yet.</p>
                    <a href="/products" class="btn-checkout mt-3" style="text-decoration: none;">Explore Products</a>
                </div>
            </c:if>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const checkoutBtn = document.getElementById("checkoutButton");
            if (checkoutBtn) {
                checkoutBtn.onclick = function (e) {
                    e.preventDefault();

                    fetch('/cart/razorpayOrder', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' }
                    })
                    .then(response => response.json())
                    .then(data => {
                        if (data && data.id) {
                            const options = {
                                key: "rzp_test_VxDXNU2LjZXDcy", 
                                amount: data.amount,
                                currency: data.currency,
                                name: "MarketX Premium",
                                description: "Checkout Secure Transaction",
                                order_id: data.id,
                                handler: function (response) {
                                    fetch('/cart/payment-success', { method: 'POST' })
                                        .then(() => { window.location.href = "/products"; })
                                        .catch(err => console.error(err));
                                },
                                theme: { color: "#6366f1" } // Matched to MarketX Theme
                            };
                            const rzp1 = new Razorpay(options);
                            rzp1.open();
                        } else {
                            alert("Payment Initialisation Failed.");
                        }
                    })
                    .catch(error => alert("Checkout Error: " + error));
                };
            }
        });
    </script>
</body>
</html>