<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*" %>
<%@ include file="DBConnection.jsp" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    boolean resetRequested = request.getParameter("reset") != null || request.getParameter("retake") != null || request.getParameter("newExam") != null;
    if (resetRequested) {
        session.removeAttribute("examStartMillis");
        session.removeAttribute("examResult");
        session.removeAttribute("examQuestions");
        session.removeAttribute("examCorrectAnswers");
        
        String sId = request.getParameter("subjectId");
        if (sId != null && !sId.trim().isEmpty()) {
            response.sendRedirect("exam.jsp?subjectId=" + sId);
        } else {
            response.sendRedirect("dashboard.jsp");
        }
        return;
    }

    Map<String, Object> existingResult = (Map<String, Object>) session.getAttribute("examResult");
    if (existingResult != null) {
        response.sendRedirect("result.jsp");
        return;
    }

    String subjectIdStr = request.getParameter("subjectId");
    Integer sessionSubjectId = (Integer) session.getAttribute("examSubjectId");

    int subjectId = 1;
    if (subjectIdStr != null) {
        subjectId = Integer.parseInt(subjectIdStr);
        session.setAttribute("examSubjectId", subjectId);
    } else if (sessionSubjectId != null) {
        subjectId = sessionSubjectId;
    } else {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    LinkedHashMap<String, String[]> questions = (LinkedHashMap<String, String[]>) session.getAttribute("examQuestions");
    LinkedHashMap<String, String> correctAnswers = (LinkedHashMap<String, String>) session.getAttribute("examCorrectAnswers");

    if (questions == null) {
        List<Map<String, String>> dbQuestions = getQuestionsBySubject(subjectId);
        questions = new LinkedHashMap<String, String[]>();
        correctAnswers = new LinkedHashMap<String, String>();
        int idx = 1;
        for (Map<String, String> q : dbQuestions) {
            String qKey = "q" + idx;
            questions.put(qKey, new String[]{
                q.get("question_text"),
                q.get("option_a"),
                q.get("option_b"),
                q.get("option_c"),
                q.get("option_d")
            });
            correctAnswers.put(qKey, q.get("correct_option"));
            idx++;
        }
        session.setAttribute("examQuestions", questions);
        session.setAttribute("examCorrectAnswers", correctAnswers);
    }

    int totalSeconds = 120;
    Long examStartMillis = (Long) session.getAttribute("examStartMillis");
    if (examStartMillis == null) {
        examStartMillis = System.currentTimeMillis();
        session.setAttribute("examStartMillis", examStartMillis);
    }

    long now = System.currentTimeMillis();
    long elapsedSeconds = (now - examStartMillis) / 1000;
    int remainingSeconds = totalSeconds - (int) elapsedSeconds;

    boolean submitNow = "POST".equalsIgnoreCase(request.getMethod()) || remainingSeconds <= 0;

    if (submitNow) {
        LinkedHashMap<String, String> submittedAnswers = new LinkedHashMap<String, String>();
        int score = 0;

        for (String key : correctAnswers.keySet()) {
            String selected = request.getParameter(key);
            if (selected != null && !selected.trim().isEmpty()) {
                selected = selected.trim();
                submittedAnswers.put(key, selected);
                if (selected.equals(correctAnswers.get(key))) {
                    score++;
                }
            } else {
                submittedAnswers.put(key, null);
            }
        }

        Map<String, Object> result = new HashMap<String, Object>();
        result.put("score", Integer.valueOf(score));
        result.put("total", Integer.valueOf(correctAnswers.size()));
        result.put("submittedAnswers", submittedAnswers);
        result.put("correctAnswers", correctAnswers);
        result.put("questions", questions);
        result.put("autoSubmitted", Boolean.valueOf(remainingSeconds <= 0));
        result.put("submittedAt", new java.util.Date());
        result.put("subjectId", subjectId);
        result.put("subjectName", getSubjectName(subjectId));

        session.setAttribute("examResult", result);
        session.removeAttribute("examStartMillis");
        session.removeAttribute("examQuestions");
        session.removeAttribute("examCorrectAnswers");
        session.removeAttribute("examSubjectId");

        response.sendRedirect("result.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exam | Online Examination System using JSP</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

    <div class="bg-orb orb-one"></div>
    <div class="bg-orb orb-two"></div>

    <nav class="navbar">
        <div class="logo">Online Examination System</div>
        <div class="nav-buttons">
            <a class="nav-btn" href="profile.jsp">My Profile</a>
            <a class="nav-btn" href="logout.jsp">Logout</a>
        </div>
    </nav>

    <main class="exam-layout">
        <section class="exam-header-card">
            <h1>Online Test: <%= getSubjectName(subjectId) %></h1>
            <p>Answer all questions before timer ends.</p>
            <div class="timer-box">Time Left: <span id="timer"><%= remainingSeconds %></span> sec</div>
        </section>

        <form id="examForm" class="exam-form" action="exam.jsp" method="post">
            <% int i = 1; %>
            <% for (Map.Entry<String, String[]> entry : questions.entrySet()) {
                String qKey = entry.getKey();
                String[] qData = entry.getValue();
            %>
                <article class="question-card">
                    <h3>Q<%= i %>. <%= qData[0].replace("<", "&lt;").replace(">", "&gt;") %></h3>
                    <label><input type="radio" name="<%= qKey %>" value="A"> A. <%= qData[1].replace("<", "&lt;").replace(">", "&gt;") %></label>
                    <label><input type="radio" name="<%= qKey %>" value="B"> B. <%= qData[2].replace("<", "&lt;").replace(">", "&gt;") %></label>
                    <label><input type="radio" name="<%= qKey %>" value="C"> C. <%= qData[3].replace("<", "&lt;").replace(">", "&gt;") %></label>
                    <label><input type="radio" name="<%= qKey %>" value="D"> D. <%= qData[4].replace("<", "&lt;").replace(">", "&gt;") %></label>
                </article>
            <% i++; } %>

            <button class="login-btn" type="submit">Submit Exam</button>
        </form>
    </main>

    <script>
        (function () {
            const form = document.getElementById('examForm');
            const timer = document.getElementById('timer');
            const endTime = <%= examStartMillis + (totalSeconds * 1000L) %>;
            let submitted = false;

            form.addEventListener('submit', function() {
                submitted = true;
            });

            function submitExam() {
                if (!submitted) {
                    submitted = true;
                    form.submit();
                }
            }

            function updateTimer() {
                const diff = Math.max(0, Math.floor((endTime - Date.now()) / 1000));
                timer.textContent = diff;
                if (diff <= 0) {
                    submitExam();
                }
            }

            updateTimer();
            setInterval(updateTimer, 1000);

            // Tab change warning
            document.addEventListener("visibilitychange", () => {
                if (document.visibilityState === 'hidden' && !submitted) {
                    alert("Warning: You are not allowed to change tabs during the exam!");
                }
            });

            // Prevent accidental refresh/leave
            window.addEventListener("beforeunload", (event) => {
                if (!submitted) {
                    event.preventDefault();
                    event.returnValue = "Are you sure you want to leave? Your exam will be automatically submitted.";
                    return event.returnValue;
                }
            });

            // Auto-submit on actual leave
            window.addEventListener("unload", () => {
                if (!submitted) {
                    navigator.sendBeacon("exam.jsp", new FormData(form));
                }
            });
        })();
    </script>

</body>
</html>
