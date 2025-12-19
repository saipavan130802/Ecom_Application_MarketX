<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    /* ===== HUD NAVIGATION STYLES ===== */
    .marketx-navbar {
        background: rgba(255, 255, 255, 0.1);
        backdrop-filter: blur(15px);
        -webkit-backdrop-filter: blur(15px);
        border-bottom: 1px solid rgba(255, 255, 255, 0.2);
        padding: 15px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        position: sticky;
        top: 0;
        z-index: 2000;
        transition: 0.4s;
    }

    .nav-brand {
        font-family: 'Outfit', sans-serif;
        font-weight: 800;
        font-size: 26px;
        letter-spacing: -1px;
        color: white !important;
        text-decoration: none !important;
        display: flex;
        align-items: center;
    }

    .brand-accent {
        background: linear-gradient(135deg, #fbbf24, #f59e0b);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        margin-left: 2px;
    }

    .nav-actions {
        display: flex;
        align-items: center;
        gap: 20px;
    }

    /* Action Buttons */
    .nav-link-btn {
        color: rgba(255, 255, 255, 0.9);
        text-decoration: none !important;
        font-weight: 600;
        font-size: 14px;
        padding: 8px 18px;
        border-radius: 12px;
        transition: 0.3s;
        display: flex;
        align-items: center;
    }

    .nav-link-btn:hover {
        background: rgba(255, 255, 255, 0.15);
        color: white;
        transform: translateY(-2px);
    }

    .order-history-btn {
        border: 1px solid rgba(255, 255, 255, 0.3);
    }

    /* User Profile Module */
    .user-module {
        display: flex;
        align-items: center;
        background: rgba(0, 0, 0, 0.2);
        padding: 5px 5px 5px 15px;
        border-radius: 50px;
        border: 1px solid rgba(255, 255, 255, 0.1);
    }

    .welcome-text {
        color: white;
        font-size: 13px;
        margin: 0 15px 0 0;
        font-weight: 500;
    }

    .logout-btn {
        background: #f43f5e;
        color: white;
        text-decoration: none !important;
        padding: 8px 18px;
        border-radius: 50px;
        font-size: 13px;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        transition: 0.3s;
    }

    .logout-btn:hover {
        background: #e11d48;
        box-shadow: 0 5px 15px rgba(244, 63, 94, 0.4);
        color: white;
    }

    @media (max-width: 768px) {
        .marketx-navbar { padding: 15px 20px; }
        .welcome-text { display: none; }
    }
</style>

<nav class="marketx-navbar">
    <a href="/products" class="nav-brand">
        <i class="fa-solid fa-rocket mr-2" style="color: #fbbf24;"></i>
        Market<span class="brand-accent">X</span>
    </a>

    <div class="nav-actions">
        <c:if test="${loggedInUser != null}">
            
            <c:if test="${loggedInUser.role == 'USER'}">
                <a href="/orders" class="nav-link-btn order-history-btn">
                    <i class="fa-solid fa-clock-rotate-left mr-2"></i> My Orders
                </a>
            </c:if>

            <c:if test="${loggedInUser.role == 'ADMIN'}">
                <a href="/users" class="nav-link-btn">
                    <i class="fa-solid fa-user-shield mr-2"></i> Users
                </a>
            </c:if>

            <div class="user-module">
                <p class="welcome-text">
                    <i class="fa-solid fa-circle-user mr-1" style="color: #22d3ee;"></i> 
                    ${loggedInUser.username}
                </p>
                <a href="/logout" class="logout-btn">
                    <i class="fa-solid fa-power-off"></i>
                </a>
            </div>
            
        </c:if>
        
        <c:if test="${loggedInUser == null}">
            <a href="/login" class="logout-btn" style="background: #6366f1;">Sign In</a>
        </c:if>
    </div>
</nav>