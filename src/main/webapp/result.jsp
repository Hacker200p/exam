<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*" %>
<%@ include file="DBConnection.jsp" %>
<%!
    public static String answerToText(String option, String[] questionData) {
        if (option == null || questionData == null || questionData.length < 5) return "";
        if ("A".equals(option)) return questionData[1];
        if ("B".equals(option)) return questionData[2];
        if ("C".equals(option)) return questionData[3];
        if ("D".equals(option)) return questionData[4];
        return "";
    }
%>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    String userName  = (String) session.getAttribute("userName");
    if (userEmail == null) { response.sendRedirect("login.jsp"); return; }

    Map<String, Object> result = (Map<String, Object>) session.getAttribute("examResult");
    if (result == null) { response.sendRedirect("dashboard.jsp"); return; }

    Integer scoreObj = (Integer) result.get("score");
    Integer totalObj = (Integer) result.get("total");
    LinkedHashMap<String, String>   submittedAnswers = (LinkedHashMap<String, String>)   result.get("submittedAnswers");
    LinkedHashMap<String, String>   correctAnswers   = (LinkedHashMap<String, String>)   result.get("correctAnswers");
    LinkedHashMap<String, String[]> questions        = (LinkedHashMap<String, String[]>) result.get("questions");
    Boolean autoSubmitted = (Boolean) result.get("autoSubmitted");

    int score      = scoreObj != null ? scoreObj : 0;
    int total      = totalObj != null ? totalObj : 0;
    int percentage = total > 0 ? (score * 100) / total : 0;
    boolean passed = percentage >= 40;

    Integer subjectId   = (Integer) result.get("subjectId");
    String  subjectName = (String)  result.get("subjectName");

    Boolean saved = (Boolean) result.get("saved");
    if (saved == null || !saved) {
        try { saveExamResult(userEmail, score, total, subjectId != null ? subjectId : 1); result.put("saved", true); session.setAttribute("examResult", result); } catch (Exception e) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Result | ExamPortal</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        .score-ring {
            width:140px; height:140px; border-radius:50%; margin:20px auto;
            display:grid; place-items:center;
            background:conic-gradient(var(--primary) <%= percentage %>%, #e2e8f0 0%);
            position:relative;
        }
        .score-ring::after {
            content:''; position:absolute; inset:12px;
            background:var(--glass-bg); border-radius:50%;
            backdrop-filter:blur(8px);
        }
        .score-ring-text {
            position:relative; z-index:1; text-align:center;
            font-family:'Outfit',sans-serif;
        }
        .score-ring-text .pct { font-size:1.8rem; font-weight:800; color:var(--primary); display:block; }
        .score-ring-text .lbl { font-size:0.75rem; color:var(--text-muted); font-weight:600; }
        .result-hero {
            text-align:center; margin-bottom:24px;
        }
        .pass-banner {
            display:inline-block; padding:8px 24px;
            border-radius:999px; font-weight:800; font-size:1rem;
            margin-top:8px; letter-spacing:0.05em;
        }
        .pass-banner.pass { background:rgba(16,185,129,0.15); color:#047857; border:1px solid rgba(16,185,129,0.3); }
        .pass-banner.fail { background:rgba(239,68,68,0.15);  color:#b91c1c; border:1px solid rgba(239,68,68,0.3); }
    </style>
</head>
<body>

    <div class="bg-orb orb-one"></div>
    <div class="bg-orb orb-two"></div>
    <div class="bg-orb orb-three"></div>

    <nav class="navbar">
        <div class="logo">⚡ ExamPortal</div>
        <div class="nav-buttons">
            <a class="nav-btn" href="history.jsp">📊 History</a>
            <a class="nav-btn" href="dashboard.jsp">Dashboard</a>
            <a class="nav-btn" href="logout.jsp">Logout</a>
        </div>
    </nav>

    <main class="result-layout">

        <section class="result-summary">
            <div class="result-hero">
                <p class="eyebrow"><%= subjectName != null ? subjectName : "Online Test" %></p>
                <h1>Exam Result</h1>
                <p class="lead-small">Student: <strong><%= userName %></strong></p>

                <div class="score-ring">
                    <div class="score-ring-text">
                        <span class="pct"><%= percentage %>%</span>
                        <span class="lbl"><%= score %>/<%= total %></span>
                    </div>
                </div>

                <span class="pass-banner <%= passed ? "pass" : "fail" %>">
                    <%= passed ? "🎉 PASSED" : "❌ FAILED" %>
                </span>

                <% if (Boolean.TRUE.equals(autoSubmitted)) { %>
                    <p class="form-error" style="margin-top:14px;">⚠️ Auto-submitted — timer reached zero.</p>
                <% } else { %>
                    <p class="form-success" style="margin-top:14px;">✅ Submitted successfully within the allowed time.</p>
                <% } %>
            </div>
        </section>

        <section class="result-details">
            <h2 style="margin-bottom:20px;">📝 Answer Review</h2>
            <% int index = 1;
               for (Map.Entry<String, String[]> entry : questions.entrySet()) {
                   String   qKey     = entry.getKey();
                   String[] qData    = entry.getValue();
                   String   selected = submittedAnswers.get(qKey);
                   String   correct  = correctAnswers.get(qKey);
                   boolean  isCorrect = correct != null && correct.equals(selected);
            %>
                <article class="result-card <%= isCorrect ? "correct" : "wrong" %>" style="animation-delay:<%= (index-1)*0.08 %>s;">
                    <h3>Q<%= index %>. <%= qData[0].replace("<","&lt;").replace(">","&gt;") %></h3>
                    <p><strong>Your answer:</strong> <%= selected == null ? "Not Answered ⚠️" : (selected + ". " + answerToText(selected, qData).replace("<","&lt;").replace(">","&gt;")) %></p>
                    <p><strong>Correct answer:</strong> <%= correct + ". " + answerToText(correct, qData).replace("<","&lt;").replace(">","&gt;") %></p>
                    <span class="status-text"><%= isCorrect ? "✓ Correct" : "✗ Wrong" %></span>
                </article>
            <% index++; } %>

            <div class="result-actions">
                <a class="login-btn button-link" href="exam.jsp?reset=1&subjectId=<%= subjectId != null ? subjectId : 1 %>">🔄 Retake Exam</a>
                <a class="nav-btn button-link muted-link" href="dashboard.jsp">← Dashboard</a>
                <a class="nav-btn button-link muted-link" href="history.jsp">📊 History</a>
            </div>
        </section>

    </main>

</body>
</html>
