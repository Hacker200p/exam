<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*, java.util.*" %>
<%@ include file="DBConnection.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Setup</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        .setup-container {
            max-width: 800px;
            margin: 50px auto;
            background: rgba(255, 255, 255, 0.05);
            padding: 30px;
            border-radius: 12px;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .log { font-family: monospace; color: #a1a1aa; margin-top: 20px; }
        .log-success { color: #4ade80; }
        .log-error { color: #ef4444; }
    </style>
</head>
<body>
<div class="bg-orb orb-one"></div>
<div class="bg-orb orb-two"></div>
<div class="container setup-container">
    <h2>Database Setup Execution</h2>
    <div class="log">
<%
    Connection conn = null;
    Statement stmt = null;
    try {
        conn = getConnection();
        stmt = conn.createStatement();
        out.println("<div>Connected to database successfully.</div>");

        String createSubjects = "CREATE TABLE IF NOT EXISTS subjects (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) NOT NULL, description TEXT)";
        stmt.executeUpdate(createSubjects);
        out.println("<div class='log-success'>Table 'subjects' created or already exists.</div>");

        String createQuestions = "CREATE TABLE IF NOT EXISTS questions (id INT AUTO_INCREMENT PRIMARY KEY, subject_id INT NOT NULL, question_text TEXT NOT NULL, option_a VARCHAR(255) NOT NULL, option_b VARCHAR(255) NOT NULL, option_c VARCHAR(255) NOT NULL, option_d VARCHAR(255) NOT NULL, correct_option CHAR(1) NOT NULL, FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE)";
        stmt.executeUpdate(createQuestions);
        out.println("<div class='log-success'>Table 'questions' created or already exists.</div>");

        try {
            stmt.executeUpdate("ALTER TABLE exam_results ADD COLUMN subject_id INT DEFAULT 1");
            out.println("<div class='log-success'>Added 'subject_id' to 'exam_results'.</div>");
        } catch (SQLException e) {
            out.println("<div>Column 'subject_id' already exists in 'exam_results' or error: " + e.getMessage() + "</div>");
        }

        ResultSet rs = stmt.executeQuery("SELECT count(*) FROM subjects");
        rs.next();
        if (rs.getInt(1) == 0) {
            stmt.executeUpdate("INSERT INTO subjects (name, description) VALUES ('Java Programming', 'Test your core Java knowledge.')");
            stmt.executeUpdate("INSERT INTO subjects (name, description) VALUES ('Database Management', 'SQL and Database concepts.')");
            stmt.executeUpdate("INSERT INTO subjects (name, description) VALUES ('Web Development', 'HTML, CSS, JS and JSP basics.')");
            out.println("<div class='log-success'>Inserted 3 default subjects.</div>");

            String q1 = "INSERT INTO questions (subject_id, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES ";
            stmt.executeUpdate(q1 + "(1, 'What is the size of int variable in Java?', '8 bit', '16 bit', '32 bit', '64 bit', 'C')");
            stmt.executeUpdate(q1 + "(1, 'What is the default value of a boolean variable?', 'true', 'false', 'null', '0', 'B')");
            stmt.executeUpdate(q1 + "(1, 'Which keyword is used to inherit a class?', 'implements', 'extends', 'inherit', 'super', 'B')");
            stmt.executeUpdate(q1 + "(1, 'Is Java a purely object-oriented programming language?', 'Yes', 'No', 'Depends on JVM', 'Only in Java 8', 'B')");
            stmt.executeUpdate(q1 + "(1, 'What is JVM?', 'Java Virtual Machine', 'Java Variable Method', 'Java Visual Mode', 'None of these', 'A')");

            String q2 = "INSERT INTO questions (subject_id, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES ";
            stmt.executeUpdate(q2 + "(2, 'What does SQL stand for?', 'Structured Question Language', 'Structured Query Language', 'Strong Question Language', 'Simple Query Language', 'B')");
            stmt.executeUpdate(q2 + "(2, 'Which statement is used to extract data from a database?', 'GET', 'EXTRACT', 'SELECT', 'OPEN', 'C')");
            stmt.executeUpdate(q2 + "(2, 'Which statement is used to update data in a database?', 'SAVE', 'MODIFY', 'UPDATE', 'SAVE AS', 'C')");
            stmt.executeUpdate(q2 + "(2, 'What does DML stand for?', 'Data Manipulation Language', 'Data Modification Language', 'Data Markup Language', 'None of the above', 'A')");
            stmt.executeUpdate(q2 + "(2, 'Which command is used to remove a table from the database?', 'DELETE', 'DROP', 'REMOVE', 'TRUNCATE', 'B')");

            String q3 = "INSERT INTO questions (subject_id, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES ";
            stmt.executeUpdate(q3 + "(3, 'What does HTML stand for?', 'Hyper Text Markup Language', 'Hyperlinks and Text Markup Language', 'Home Tool Markup Language', 'Hyper Tool Markup Language', 'A')");
            stmt.executeUpdate(q3 + "(3, 'What is the correct HTML element for the largest heading?', '<h6>', '<heading>', '<head>', '<h1>', 'D')");
            stmt.executeUpdate(q3 + "(3, 'Which CSS property controls the text size?', 'font-size', 'text-style', 'text-size', 'font-style', 'A')");
            stmt.executeUpdate(q3 + "(3, 'Inside which HTML element do we put the JavaScript?', '<js>', '<script>', '<javascript>', '<scripting>', 'B')");
            stmt.executeUpdate(q3 + "(3, 'Which JSP implicit object is used to store data across multiple requests?', 'request', 'session', 'application', 'out', 'B')");

            out.println("<div class='log-success'>Inserted 15 default questions.</div>");
        } else {
            out.println("<div>Subjects already exist. Skipping dummy data insertion.</div>");
        }

    } catch (Exception e) {
        out.println("<div class='log-error'>Error: " + e.getMessage() + "</div>");
    } finally {
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
%>
    </div>
    <div style="margin-top: 30px;">
        <a href="dashboard.jsp" class="login-btn button-link" style="display: inline-block;">Go to Dashboard</a>
    </div>
</div>
</body>
</html>