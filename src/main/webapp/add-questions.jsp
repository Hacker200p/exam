<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*" %>
<%@ include file="DBConnection.jsp" %>
<!DOCTYPE html>
<html>
<head><title>Add Questions</title></head>
<body>
    <h2>Adding More Web Development Questions</h2>
    <%
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement()) {
            
            String q = "INSERT INTO questions (subject_id, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES ";
            
            // 5 new Web Dev / IWT questions
            stmt.executeUpdate(q + "(3, 'Which attribute is used to provide an alternate text for an image, if the image cannot be displayed?', 'alt', 'title', 'src', 'href', 'A')");
            stmt.executeUpdate(q + "(3, 'How do you create a function in JavaScript?', 'function:myFunction()', 'function = myFunction()', 'function myFunction()', 'def myFunction()', 'C')");
            stmt.executeUpdate(q + "(3, 'Which property is used to change the background color?', 'bgcolor', 'color', 'background-color', 'bg-color', 'C')");
            stmt.executeUpdate(q + "(3, 'How do you add a comment in HTML?', '&lt;!-- This is a comment --&gt;', '// This is a comment', '/* This is a comment */', '&lt;comment&gt;This is a comment&lt;/comment&gt;', 'A')");
            stmt.executeUpdate(q + "(3, 'Which HTML tag is used to define an internal style sheet?', '&lt;css&gt;', '&lt;style&gt;', '&lt;script&gt;', '&lt;link&gt;', 'B')");
            
            out.println("<p style='color:green;'>Successfully added 5 more Web Development questions to the database!</p>");
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    %>
    <br>
    <a href="dashboard.jsp">Go back to Dashboard</a>
</body>
</html>
