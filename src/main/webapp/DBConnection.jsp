<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%!
    // Database connection configuration
    private static final String DB_DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String DB_URL = "jdbc:mysql://localhost:3306/exam_system?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USERNAME = "root";
    private static final String DB_PASSWORD = "password@123";

    // Get database connection
    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName(DB_DRIVER);
        return DriverManager.getConnection(DB_URL, DB_USERNAME, DB_PASSWORD);
    }

    // Execute SELECT query
    public static ResultSet executeQuery(String query) throws ClassNotFoundException, SQLException {
        Connection conn = getConnection();
        Statement stmt = conn.createStatement();
        return stmt.executeQuery(query);
    }

    // Execute INSERT, UPDATE, DELETE query
    public static int executeUpdate(String query) throws ClassNotFoundException, SQLException {
        Connection conn = null;
        Statement stmt = null;
        try {
            conn = getConnection();
            stmt = conn.createStatement();
            return stmt.executeUpdate(query);
        } finally {
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        }
    }

    // Check if user exists
    public static boolean userExists(String email) throws ClassNotFoundException, SQLException {
        String query = "SELECT id FROM users WHERE email = ?";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next();
            }
        }
    }

    // Get user by email and password
    public static java.util.Map<String, String> getUser(String email, String password) throws ClassNotFoundException, SQLException {
        String query = "SELECT id, full_name, email, phone FROM users WHERE email = ? AND password = ?";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            stmt.setString(2, password);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    java.util.Map<String, String> user = new java.util.HashMap<String, String>();
                    user.put("id", rs.getString("id"));
                    user.put("fullName", rs.getString("full_name"));
                    user.put("email", rs.getString("email"));
                    user.put("phone", rs.getString("phone"));
                    return user;
                }
                return null;
            }
        }
    }

    // Add new user
    public static boolean addUser(String fullName, String email, String phone, String password) throws ClassNotFoundException, SQLException {
        String query = "INSERT INTO users (full_name, email, phone, password) VALUES (?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, fullName);
            stmt.setString(2, email);
            stmt.setString(3, phone);
            stmt.setString(4, password);
            return stmt.executeUpdate() > 0;
        }
    }

    // Save exam result
    public static boolean saveExamResult(String userEmail, int score, int totalQuestions, int subjectId) throws ClassNotFoundException, SQLException {
        if (totalQuestions <= 0) {
            return false;
        }

        double percentage = (double) score / totalQuestions * 100;
        String query = "INSERT INTO exam_results (user_email, score, total_questions, percentage, subject_id) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, userEmail);
            stmt.setInt(2, score);
            stmt.setInt(3, totalQuestions);
            stmt.setDouble(4, percentage);
            stmt.setInt(5, subjectId);
            return stmt.executeUpdate() > 0;
        }
    }

    // Get all subjects
    public static java.util.List<java.util.Map<String, String>> getSubjects() throws ClassNotFoundException, SQLException {
        String query = "SELECT id, name, description FROM subjects";
        java.util.List<java.util.Map<String, String>> subjects = new java.util.ArrayList<java.util.Map<String, String>>();
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                java.util.Map<String, String> subject = new java.util.HashMap<String, String>();
                subject.put("id", rs.getString("id"));
                subject.put("name", rs.getString("name"));
                subject.put("description", rs.getString("description"));
                subjects.add(subject);
            }
        }
        return subjects;
    }

    // Get subject name by id
    public static String getSubjectName(int subjectId) throws ClassNotFoundException, SQLException {
        String query = "SELECT name FROM subjects WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, subjectId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("name");
                }
            }
        }
        return "Unknown Subject";
    }

    // Get questions by subject (randomly 5)
    public static java.util.List<java.util.Map<String, String>> getQuestionsBySubject(int subjectId) throws ClassNotFoundException, SQLException {
        String query = "SELECT id, question_text, option_a, option_b, option_c, option_d, correct_option FROM questions WHERE subject_id = ? ORDER BY RAND() LIMIT 5";
        java.util.List<java.util.Map<String, String>> questions = new java.util.ArrayList<java.util.Map<String, String>>();
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, subjectId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    java.util.Map<String, String> q = new java.util.HashMap<String, String>();
                    q.put("id", rs.getString("id"));
                    q.put("question_text", rs.getString("question_text"));
                    q.put("option_a", rs.getString("option_a"));
                    q.put("option_b", rs.getString("option_b"));
                    q.put("option_c", rs.getString("option_c"));
                    q.put("option_d", rs.getString("option_d"));
                    q.put("correct_option", rs.getString("correct_option"));
                    questions.add(q);
                }
            }
        }
        return questions;
    }

    // Get user exam history
    public static java.util.List<java.util.Map<String, String>> getUserHistory(String email) throws ClassNotFoundException, SQLException {
        String query = "SELECT r.score, r.total_questions, r.percentage, r.exam_date, s.name as subject_name FROM exam_results r LEFT JOIN subjects s ON r.subject_id = s.id WHERE r.user_email = ? ORDER BY r.exam_date DESC";
        java.util.List<java.util.Map<String, String>> history = new java.util.ArrayList<java.util.Map<String, String>>();
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    java.util.Map<String, String> record = new java.util.HashMap<String, String>();
                    record.put("subjectName", rs.getString("subject_name") != null ? rs.getString("subject_name") : "General");
                    record.put("score", rs.getString("score"));
                    record.put("totalQuestions", rs.getString("total_questions"));
                    record.put("percentage", rs.getString("percentage"));
                    
                    Timestamp ts = rs.getTimestamp("exam_date");
                    record.put("examDate", ts != null ? ts.toString() : "Unknown");
                    history.add(record);
                }
            }
        }
        return history;
    }
%>
