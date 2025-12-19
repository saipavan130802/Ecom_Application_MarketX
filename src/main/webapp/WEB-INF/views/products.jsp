<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    /* ===== FLOATING COMMAND DOCK ===== */
    .floating-nav-wrapper {
        position: sticky;
        top: 20px;
        z-index: 2000;
        padding: 0 20px;
        margin-bottom: 40px;
    }

    .command-dock {
        background: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(20px);
        -webkit-backdrop-filter: blur(20px);
        border: 1px solid rgba(255, 255, 255, 0.25);
        border-radius: 25px;
        padding: 12px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
        max-width: 1300px;
        margin: 0 auto;
        transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    }

    .command-dock:hover {
        background: rgba(255, 255, 255, 0.2);
        transform: translateY(2px);
    }

    /* Brand Identity */
    .dock-brand {
        font-family: 'Outfit', sans-serif;
        font-weight: 800;
        font-size: 24px;
        color: white !important;
        text-decoration: none !important;
        display: flex;
        align-items: center;
        letter-spacing: -1px;
    }

    .brand-glow {
        color: #fbbf24;
        text-shadow: 0 0 15px rgba(251, 191, 36, 0.4);
    }

    /* Navigation Links */
    .dock-links {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .dock-link-item {
        color: rgba(255, 255, 255, 0.9);
        text-decoration: none !important;
        font-weight: 600;
        font-size: 14px;
        padding: 10px 18px;
        border-radius: 15px;
        transition: 0.3s;
        display: flex;
        align-items: center;
    }

    .dock-link-item:hover {
        background: rgba(255, 255, 255, 0.15);
        color: white;
    }

    .dock-link-item i {
        margin-right: 8px;
        font-size: 1.1em;
    }

    /* User Module */
    .user-command-pill {
        display: flex;
        align-items: center;
        background: #0f172a;
        padding: 6px 6px 6px 18px;
        border-radius: 50px;
        border: 1px solid rgba(255, 255, 255, 0.1);
        margin-left: 15px;
    }

    .user-status-dot {
        width: 8px;
        height: 8px;
        background: #22d3ee;
        border-radius: 50%;
        margin-right: 10px;
        box-shadow: 0 0 8px #22d3ee;
    }

    .username-display {
        color: white;
        font-size: 13px;
        font-weight: 700;
        margin-right: 15px;
        max-width: 120px;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    .logout-orb {
        background: #f43f5e;
        color: white;
        width: 34px;
        height: 34px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        text-decoration: none !important;
        transition: 0.3s;
    }

    .logout-orb:hover {
        background: #e11d48;
        transform: rotate(90deg);
        color: white;
    }

    /* Responsive Handling */
    @media (max-width: 992px) {
        .username-display { display: none; }
        .command-dock { padding: 10px 20px; }
    }
</style>

<div class="floating-nav-wrapper">
    <nav class="command-dock">
        <a href="/products" class="dock-brand">
            <i class="fa-solid fa-rocket mr-2 brand-glow"></i>
            Market<span class="brand-glow">X</span>
        </a>

        <div class="dock-links">
            <c:choose>
                <c:when test="${loggedInUser != null}">
                    
                    <a href="/products" class="dock-link-item">
                        <i class="fa-solid fa-house-chimney"></i> Discovery
                    </a>

                    <c:if test="${loggedInUser.role == 'USER'}">
                        <a href="/orders" class="dock-link-item">
                            <i class="fa-solid fa-box-open"></i> Orders
                        </a>
                    </c:if>

                    <c:if test="${loggedInUser.role == 'ADMIN'}">
                        <a href="/users" class="dock-link-item">
                            <i class="fa-solid fa-users-gear"></i> Registry
                        </a>
                    </c:if>

                    <div class="user-command-pill">
                        <div class="user-status-dot"></div>
                        <span class="username-display">${loggedInUser.username}</span>
                        <a href="/logout" class="logout-orb" title="Sign Out">
                            <i class="fa-solid fa-power-off"></i>
                        </a>
                    </div>

                </c:when>
                <c:otherwise>
                    <a href="/login" class="dock-link-item">Sign In</a>
                    <a href="/users/create" class="btn btn-primary rounded-pill font-weight-bold px-4 ml-2">Join</a>
                </c:otherwise>
            </c:choose>
        </div>
    </nav>
</div>