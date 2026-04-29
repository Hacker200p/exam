<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Examination System | JSP</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        /* ── Scrolling Ticker ── */
        .ticker-wrap {
            overflow: hidden;
            background: linear-gradient(135deg, rgba(99,102,241,0.15), rgba(236,72,153,0.12));
            border: 1px solid rgba(99,102,241,0.25);
            border-radius: 12px;
            margin: 0 18px 0;
            padding: 0;
            display: flex;
            align-items: center;
        }
        .ticker-label {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: #fff;
            font-weight: 800;
            font-size: 0.82rem;
            letter-spacing: 1px;
            text-transform: uppercase;
            padding: 10px 18px;
            white-space: nowrap;
            flex-shrink: 0;
            border-radius: 10px 0 0 10px;
        }
        .ticker-track {
            display: flex;
            overflow: hidden;
            flex: 1;
        }
        .ticker-items {
            display: flex;
            gap: 0;
            animation: tickerScroll 28s linear infinite;
            white-space: nowrap;
        }
        .ticker-item {
            padding: 10px 40px;
            font-size: 0.9rem;
            font-weight: 600;
            color: var(--text-main);
            border-right: 1px solid rgba(99,102,241,0.15);
        }
        .ticker-item span { color: var(--primary); margin-right: 8px; }
        @keyframes tickerScroll {
            0%   { transform: translateX(0); }
            100% { transform: translateX(-50%); }
        }
        .ticker-wrap:hover .ticker-items { animation-play-state: paused; }
    </style>
    <style>
        .hero-badge { display:flex; align-items:center; gap:8px; margin-bottom:20px; }
        .hero-badge span.pulse-dot {
            width:10px; height:10px; border-radius:50%;
            background:var(--success); display:inline-block;
            animation:pulseDot 2s ease-in-out infinite;
        }
        @keyframes pulseDot {
            0%,100% { box-shadow:0 0 0 0 rgba(16,185,129,0.5); }
            50%      { box-shadow:0 0 0 8px rgba(16,185,129,0); }
        }
        .stat-row { display:flex; gap:24px; margin:24px 0; flex-wrap:wrap; }
        .stat-box {
            flex:1; min-width:120px;
            background:var(--card-bg);
            border:1px solid var(--glass-border);
            border-radius:16px; padding:18px;
            text-align:center;
            transition:transform 0.3s ease;
            box-shadow:0 4px 10px rgba(0,0,0,0.03);
        }
        .stat-box:hover { transform:translateY(-5px); }
        .stat-num { font-family:'Outfit',sans-serif; font-size:1.8rem; font-weight:800; background:linear-gradient(135deg,var(--primary),var(--secondary)); -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text; }
        .stat-label { font-size:0.82rem; color:var(--text-muted); font-weight:600; margin-top:4px; }
        .login-card h2 { background:linear-gradient(135deg,var(--primary),var(--secondary)); -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text; }
        .floating-icon { font-size:2rem; margin-bottom:10px; display:block; }
    </style>
</head>
<body>

    <div class="bg-orb orb-one"></div>
    <div class="bg-orb orb-two"></div>
    <div class="bg-orb orb-three"></div>

    <!-- Floating particles -->
    <div class="particle" style="width:8px;height:8px;background:#6366f1;left:10%;animation-duration:12s;animation-delay:0s;"></div>
    <div class="particle" style="width:5px;height:5px;background:#ec4899;left:25%;animation-duration:16s;animation-delay:3s;"></div>
    <div class="particle" style="width:7px;height:7px;background:#14b8a6;left:55%;animation-duration:10s;animation-delay:6s;"></div>
    <div class="particle" style="width:6px;height:6px;background:#f59e0b;left:75%;animation-duration:14s;animation-delay:1s;"></div>
    <div class="particle" style="width:9px;height:9px;background:#6366f1;left:88%;animation-duration:18s;animation-delay:4s;"></div>

    <nav class="navbar">
        <div class="logo">⚡ ExamPortal</div>
        <div class="nav-buttons">
            <a class="nav-btn" href="register.jsp">Register</a>
        </div>
    </nav>

    <!-- Scrolling Announcement Ticker -->
    <div class="ticker-wrap">
        <div class="ticker-label">🔔 Notice</div>
        <div class="ticker-track">
            <div class="ticker-items">
                <div class="ticker-item"><span>📢</span>Hall Ticket Download Opens — 10 Apr 2026 | Undergraduate Entrance Test</div>
                <div class="ticker-item"><span>🗓️</span>Center Change Window Active — Last date: 15 Apr 2026</div>
                <div class="ticker-item"><span>🆕</span>Mock Test Portal Updated — New practice set now available</div>
                <div class="ticker-item"><span>⏰</span>Reporting Time Revised — Please arrive 45 minutes before the exam</div>
                <div class="ticker-item"><span>✅</span>Registration is now OPEN — Last date: 31 Jan 2026</div>
                <!-- Duplicate for seamless loop -->
                <div class="ticker-item"><span>📢</span>Hall Ticket Download Opens — 10 Apr 2026 | Undergraduate Entrance Test</div>
                <div class="ticker-item"><span>🗓️</span>Center Change Window Active — Last date: 15 Apr 2026</div>
                <div class="ticker-item"><span>🆕</span>Mock Test Portal Updated — New practice set now available</div>
                <div class="ticker-item"><span>⏰</span>Reporting Time Revised — Please arrive 45 minutes before the exam</div>
                <div class="ticker-item"><span>✅</span>Registration is now OPEN — Last date: 31 Jan 2026</div>
            </div>
        </div>
    </div>

    <div class="container">

        <section class="left" aria-label="Portal information">
            <div class="hero-badge">
                <span class="pulse-dot"></span>
                <span class="eyebrow" style="margin-bottom:0;">Online Examination System using JSP</span>
            </div>
            <h1>Welcome to the Student Exam Portal</h1>
            <p class="lead">Register, log in, attempt timed tests, and get instant score analysis with detailed correct/wrong answer feedback.</p>

            <div class="stat-row">
                <div class="stat-box">
                    <div class="stat-num">5+</div>
                    <div class="stat-label">Subjects</div>
                </div>
                <div class="stat-box">
                    <div class="stat-num">10</div>
                    <div class="stat-label">Questions</div>
                </div>
                <div class="stat-box">
                    <div class="stat-num">2m</div>
                    <div class="stat-label">Timer</div>
                </div>
                <div class="stat-box">
                    <div class="stat-num">100%</div>
                    <div class="stat-label">Online</div>
                </div>
            </div>

            <div class="info-grid">
                <article class="info-card">
                    <span class="floating-icon">📋</span>
                    <h3>Rules &amp; Guidelines</h3>
                    <ul>
                        <li>No tab switching allowed</li>
                        <li>Auto-submit on timeout</li>
                        <li>One attempt per session</li>
                    </ul>
                </article>
                <article class="info-card">
                    <span class="floating-icon">📅</span>
                    <h3>Important Dates</h3>
                    <ul>
                        <li>Registration Start: 1 Jan</li>
                        <li>Last Date: 31 Jan</li>
                    </ul>
                </article>
            </div>

            <section class="announcement-board" aria-label="Exam announcements">
                <h3>🔔 Exam Announcements</h3>
                <div class="announcement-list">
                    <article class="announcement-item">
                        <p class="announcement-title">Hall Ticket Download Opens</p>
                        <p class="announcement-meta">10 Apr 2026 · Undergraduate Entrance Test</p>
                    </article>
                    <article class="announcement-item">
                        <p class="announcement-title">Mock Test Portal Updated</p>
                        <p class="announcement-meta">13 Apr 2026 · New practice set uploaded</p>
                    </article>
                    <article class="announcement-item">
                        <p class="announcement-title">Reporting Time Revised</p>
                        <p class="announcement-meta">14 Apr 2026 · Reach 45 minutes before exam</p>
                    </article>
                </div>
            </section>

            <section class="feature-board" aria-label="System features" style="margin-top:20px;">
                <h3>Core Features</h3>
                <ul class="feature-list">
                    <li>User registration &amp; login system</li>
                    <li>Timed examination with auto-submit</li>
                    <li>Tab-switch detection &amp; warnings</li>
                    <li>Instant result evaluation</li>
                    <li>Exam history tracking</li>
                    <li>Detailed correct/wrong answer review</li>
                </ul>
            </section>
        </section>

        <section class="right" aria-label="Login form">
            <form class="login-card" action="login.jsp" method="post">
                <div style="text-align:center; margin-bottom:8px;">
                    <div style="width:60px;height:60px;background:linear-gradient(135deg,var(--primary),var(--secondary));border-radius:18px;display:inline-grid;place-items:center;font-size:1.8rem;box-shadow:0 8px 20px rgba(99,102,241,0.35);">🎓</div>
                </div>
                <h2 style="text-align:center;">Welcome Back</h2>
                <p class="demo-hint" style="text-align:center;">Sign in to access your exam portal</p>

                <label for="login-email">Email Address</label>
                <input id="login-email" name="email" type="email" placeholder="you@example.com" required>

                <label for="login-password">Password</label>
                <input id="login-password" name="password" type="password" placeholder="Enter your password" required>

                <button class="login-btn" type="submit" style="width:100%;">Sign In →</button>

                <div class="links">
                    <a href="#">Forgot Password?</a>
                    <a href="register.jsp">Create Account</a>
                </div>
            </form>
        </section>

    </div>

</body>
</html>
