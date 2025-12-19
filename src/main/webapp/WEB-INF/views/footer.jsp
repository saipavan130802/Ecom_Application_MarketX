<footer class="marketx-footer">
    <div class="footer-container">
        <div class="footer-section">
            <div class="footer-brand">
                <i class="fa-solid fa-rocket mr-2" style="color: #fbbf24;"></i>
                Market<span style="color: #fbbf24;">X</span>
            </div>
            <p class="copyright-text">
                &copy; 2025 MarketX Operations. All Rights Reserved.
            </p>
        </div>

        <div class="footer-section">
            <div class="system-status">
                <div class="status-pulse"></div>
                <span class="status-label">Gateway: <span style="color: #22d3ee;">Operational</span></span>
            </div>
        </div>

        <div class="footer-section">
            <div class="social-links">
                <a href="#" class="social-orb"><i class="fa-brands fa-x-twitter"></i></a>
                <a href="#" class="social-orb"><i class="fa-brands fa-github"></i></a>
                <a href="#" class="social-orb"><i class="fa-brands fa-discord"></i></a>
            </div>
        </div>
    </div>
</footer>

<style>
    .marketx-footer {
        background: rgba(15, 23, 42, 0.9);
        backdrop-filter: blur(10px);
        border-top: 1px solid rgba(255, 255, 255, 0.1);
        padding: 40px 0;
        margin-top: 80px;
        color: #94a3b8;
        font-family: 'Outfit', sans-serif;
    }

    .footer-container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 30px;
    }

    .footer-brand {
        font-weight: 800;
        font-size: 20px;
        color: white;
        margin-bottom: 5px;
    }

    .copyright-text {
        font-size: 13px;
        margin: 0;
        opacity: 0.7;
    }

    /* System Status Pulse */
    .system-status {
        background: rgba(255, 255, 255, 0.05);
        padding: 10px 20px;
        border-radius: 50px;
        display: flex;
        align-items: center;
        border: 1px solid rgba(255, 255, 255, 0.1);
    }

    .status-pulse {
        width: 8px;
        height: 8px;
        background: #22c55e;
        border-radius: 50%;
        margin-right: 12px;
        box-shadow: 0 0 10px #22c55e;
        animation: pulseEffect 2s infinite;
    }

    @keyframes pulseEffect {
        0% { transform: scale(0.95); opacity: 0.8; }
        50% { transform: scale(1.2); opacity: 1; }
        100% { transform: scale(0.95); opacity: 0.8; }
    }

    .status-label {
        font-size: 12px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    /* Social Icons */
    .social-links {
        display: flex;
        gap: 15px;
    }

    .social-orb {
        width: 40px;
        height: 40px;
        background: rgba(255, 255, 255, 0.05);
        border: 1px solid rgba(255, 255, 255, 0.1);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        transition: 0.3s;
        text-decoration: none !important;
    }

    .social-orb:hover {
        background: #6366f1;
        transform: translateY(-5px);
        color: white;
        box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
    }

    @media (max-width: 768px) {
        .footer-container {
            flex-direction: column;
            text-align: center;
        }
    }
</style>