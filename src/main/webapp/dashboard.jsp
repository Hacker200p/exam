<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*" %>
<%@ include file="DBConnection.jsp" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    String userName  = (String) session.getAttribute("userName");
    if (userEmail == null) { response.sendRedirect("login.jsp"); return; }
    if (request.getParameter("retake") != null) {
        session.removeAttribute("examStartMillis");
        session.removeAttribute("examResult");
        response.sendRedirect("dashboard.jsp"); return;
    }
    Map<String, Object> examResult = (Map<String, Object>) session.getAttribute("examResult");
    String firstLetter = (userName != null && userName.length() > 0) ? String.valueOf(userName.charAt(0)).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | ExamPortal</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        .welcome-strip {
            display:flex; align-items:center; gap:16px; margin-bottom:28px;
            padding:20px 24px;
            background:linear-gradient(135deg,rgba(99,102,241,0.12),rgba(236,72,153,0.08));
            border:1px solid rgba(99,102,241,0.2); border-radius:18px;
        }
        .welcome-avatar {
            width:52px; height:52px; border-radius:14px; flex-shrink:0;
            background:linear-gradient(135deg,var(--primary),var(--secondary));
            color:#fff; font-family:'Outfit',sans-serif; font-weight:800; font-size:1.4rem;
            display:grid; place-items:center;
            box-shadow:0 6px 16px rgba(99,102,241,0.3);
        }
        .exam-panel-card {
            background:var(--glass-bg);
            backdrop-filter:blur(20px);
            border:1px solid var(--glass-border);
            border-radius:24px; padding:32px;
            box-shadow:0 20px 60px rgba(31,38,135,0.12);
            width:100%;
        }
        .exam-panel-card h2 {
            font-size:1.6rem; margin-bottom:4px;
            background:linear-gradient(135deg,var(--primary),var(--secondary));
            -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text;
        }
        .last-result-box {
            background:linear-gradient(135deg,rgba(16,185,129,0.1),rgba(20,184,166,0.08));
            border:1px solid rgba(16,185,129,0.25);
            border-radius:16px; padding:18px; margin:16px 0;
        }
        .last-result-box h4 { color:#047857; margin-bottom:6px; font-size:0.95rem; }
        .score-display { font-family:'Outfit',sans-serif; font-size:2rem; font-weight:800; color:#047857; }
        select { margin-top:6px; margin-bottom:14px; }
    </style>
</head>
<body>

    <div class="bg-orb orb-one"></div>
    <div class="bg-orb orb-two"></div>
    <div class="bg-orb orb-three"></div>

    <div class="particle" style="width:7px;height:7px;background:#6366f1;left:15%;animation-duration:14s;animation-delay:2s;"></div>
    <div class="particle" style="width:5px;height:5px;background:#ec4899;left:60%;animation-duration:18s;animation-delay:5s;"></div>
    <div class="particle" style="width:8px;height:8px;background:#14b8a6;left:80%;animation-duration:11s;animation-delay:0s;"></div>

    <nav class="navbar">
        <div class="logo">⚡ ExamPortal</div>
        <div class="nav-buttons">
            <a class="nav-btn" href="history.jsp">📊 History</a>
            <a class="nav-btn" href="profile.jsp">👤 Profile</a>
            <a class="nav-btn" href="logout.jsp">Logout</a>
        </div>
    </nav>

    <div class="container">

        <section class="left" aria-label="Portal information">

            <div class="welcome-strip">
                <div class="welcome-avatar"><%= firstLetter %></div>
                <div>
                    <p class="eyebrow" style="margin-bottom:4px;">Dashboard</p>
                    <h1 style="font-size:1.8rem;margin-bottom:0;">Hello, <%= userName %>! 👋</h1>
                    <p class="lead-small">Ready to test your knowledge today?</p>
                </div>
            </div>

            <div class="info-grid">
                <article class="info-card">
                    <span style="font-size:1.8rem;display:block;margin-bottom:10px;">⏱️</span>
                    <h3>Timed Examination</h3>
                    <ul>
                        <li>Timer starts automatically</li>
                        <li>Auto-submit on timeout</li>
                        <li>One click to begin</li>
                    </ul>
                </article>
                <article class="info-card">
                    <span style="font-size:1.8rem;display:block;margin-bottom:10px;">📊</span>
                    <h3>Result Evaluation</h3>
                    <ul>
                        <li>Instant score generation</li>
                        <li>Correct &amp; wrong review</li>
                        <li>History tracking</li>
                    </ul>
                </article>
            </div>

            <section class="feature-board" aria-label="System features">
                <h3>🛡️ Anti-Cheat Features Active</h3>
                <ul class="feature-list">
                    <li>Tab-switch detection with warnings</li>
                    <li>Refresh triggers auto-submission prompt</li>
                    <li>Auto-submit when timer hits zero</li>
                    <li>Session-based secure exam state</li>
                    <li>Randomized question order</li>
                </ul>
            </section>
        </section>

        <section class="right" aria-label="Exam control">
            <div class="exam-panel-card">
                <h2>Exam Dashboard</h2>
                <p class="lead-small">Duration: 2 minutes &nbsp;|&nbsp; Questions: 5</p>

                <% if (examResult != null) { %>
                <div class="last-result-box">
                    <h4>✅ Last Exam: <%= examResult.get("subjectName") != null ? examResult.get("subjectName") : "" %></h4>
                    <div class="score-display"><%= examResult.get("score") %>/<%= examResult.get("total") %></div>
                    <div style="display:flex;gap:10px;margin-top:14px;flex-direction:column;">
                        <a class="login-btn button-link" href="result.jsp" style="width:100%;">View Full Result →</a>
                        <%
                            Object sIdObj = examResult.get("subjectId");
                            int sId = sIdObj != null ? ((Integer)sIdObj).intValue() : 1;
                        %>
                        <a class="nav-btn button-link muted-link" href="exam.jsp?reset=1&subjectId=<%= sId %>" style="width:100%;">🔄 Retake This Exam</a>
                    </div>
                </div>
                <% } %>

                <h3 style="margin-top:8px;margin-bottom:12px;">🚀 Start New Exam</h3>
                <form action="exam.jsp" method="get">
                    <input type="hidden" name="newExam" value="1">
                    <label for="subjectId">Select Subject</label>
                    <select name="subjectId" id="subjectId" required>
                        <%
                            java.util.List<java.util.Map<String,String>> subjectsList = getSubjects();
                            for (java.util.Map<String,String> sub : subjectsList) {
                                String subId   = sub.get("id");
                                String subName = sub.get("name");
                        %>
                            <option value="<%= subId %>"><%= subName %></option>
                        <% } %>
                    </select>
                    <button class="login-btn" type="submit" style="width:100%;font-size:1.05rem;">Start Exam →</button>
                </form>

                <p style="text-align:center;margin-top:16px;">
                    <a href="history.jsp" style="color:var(--primary);font-weight:600;text-decoration:none;font-size:0.9rem;">View all past exams →</a>
                </p>
            </div>
        </section>

    </div>

</body>
</html>