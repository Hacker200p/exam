<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*" %>
<%@ include file="DBConnection.jsp" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    String userName  = (String) session.getAttribute("userName");
    if (userEmail == null) { response.sendRedirect("login.jsp"); return; }

    List<Map<String, String>> history = new ArrayList<Map<String, String>>();
    try { history = getUserHistory(userEmail); } catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exam History | ExamPortal</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        .history-container { max-width:900px; margin:0 auto; padding:20px; }
        .history-header {
            background:var(--glass-bg);
            backdrop-filter:blur(16px);
            border:1px solid var(--glass-border);
            border-radius:24px; padding:32px;
            box-shadow:var(--glass-shadow);
            margin-bottom:24px;
            animation:fadeUp 0.6s ease both;
        }
        .history-card {
            background:var(--glass-bg);
            backdrop-filter:blur(16px);
            border:1px solid var(--glass-border);
            border-radius:24px; padding:28px;
            box-shadow:var(--glass-shadow);
            animation:fadeUp 0.7s ease 0.1s both;
        }
        .history-table th { color:var(--text-muted); }
        .history-table td { color:var(--text-main); font-weight:500; }
        .history-table tr:last-child td { border-bottom:none; }
        .empty-state { text-align:center; padding:48px; color:var(--text-muted); }
        .empty-state .empty-icon { font-size:3.5rem; display:block; margin-bottom:16px; }
    </style>
</head>
<body>

    <div class="bg-orb orb-one"></div>
    <div class="bg-orb orb-two"></div>
    <div class="bg-orb orb-three"></div>

    <nav class="navbar">
        <div class="logo">⚡ ExamPortal</div>
        <div class="nav-buttons">
            <a class="nav-btn" href="dashboard.jsp">Dashboard</a>
            <a class="nav-btn" href="profile.jsp">👤 Profile</a>
            <a class="nav-btn" href="logout.jsp">Logout</a>
        </div>
    </nav>

    <div class="history-container">
        <div class="history-header">
            <p class="eyebrow">Your Performance</p>
            <h1>📊 Exam History</h1>
            <p class="lead">Review all your past exam attempts and scores.</p>
        </div>

        <div class="history-card">
            <% if (history.isEmpty()) { %>
                <div class="empty-state">
                    <span class="empty-icon">📭</span>
                    <h3 style="margin-bottom:8px;">No exams taken yet</h3>
                    <p style="margin-bottom:20px;">Go to the dashboard and start your first exam!</p>
                    <a class="login-btn button-link" href="dashboard.jsp" style="display:inline-flex;width:auto;padding:12px 28px;">Start an Exam →</a>
                </div>
            <% } else { %>
                <div style="overflow-x:auto;">
                    <table class="history-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Date &amp; Time</th>
                                <th>Subject</th>
                                <th>Score</th>
                                <th>Percentage</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% int idx = 1; for (Map<String, String> record : history) {
                                double pct = Double.parseDouble(record.get("percentage"));
                                boolean passed = pct >= 40.0;
                                String dateStr = record.get("examDate");
                                if (dateStr.length() > 16) dateStr = dateStr.substring(0, 16).replace("T"," ");
                            %>
                            <tr style="animation:fadeUp 0.4s ease <%= (idx-1)*0.06 %>s both;">
                                <td style="color:var(--text-muted);">#<%= idx %></td>
                                <td style="font-size:0.88rem;color:var(--text-muted);"><%= dateStr %></td>
                                <td style="font-weight:700;"><%= record.get("subjectName") %></td>
                                <td><strong><%= record.get("score") %></strong>/<%= record.get("totalQuestions") %></td>
                                <td><strong><%= String.format("%.1f", pct) %>%</strong></td>
                                <td><span class="badge <%= passed ? "pass" : "fail" %>"><%= passed ? "✓ PASS" : "✗ FAIL" %></span></td>
                            </tr>
                            <% idx++; } %>
                        </tbody>
                    </table>
                </div>
                <div style="margin-top:24px;text-align:center;">
                    <a class="login-btn button-link" href="dashboard.jsp" style="display:inline-flex;width:auto;padding:12px 28px;">← Back to Dashboard</a>
                </div>
            <% } %>
        </div>
    </div>

</body>
</html>
