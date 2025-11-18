<%@page import="com.mycompany.onlinequizapp.DBUtil"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Question</title>
        <link rel="stylesheet" href="../style.css">
        <style>
            .container { max-width: 800px; }
            .form-group { text-align: left; margin-bottom: 15px; }
            .form-group label { display: block; margin-bottom: 5px; }
            .form-group input[type="text"] { width: 100%; margin-bottom: 0; }
        </style>
    </head>
    <body>
        <%
            // Security check
            if (session.getAttribute("adminUser") == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            int questionId = Integer.parseInt(request.getParameter("id"));
            
            String questionText = "";
            String optA = "", optB = "", optC = "", optD = "";
            String correctAnswer = "";

            String sql = "SELECT * FROM questions WHERE id = ?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                
                ps.setInt(1, questionId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        // THIS IS THE FIX: We "escape" the characters to make them safe for HTML
                        questionText = rs.getString("question_text").replace("\"", "&quot;").replace("'", "&#39;");
                        optA = rs.getString("option_a").replace("\"", "&quot;").replace("'", "&#39;");
                        optB = rs.getString("option_b").replace("\"", "&quot;").replace("'", "&#39;");
                        optC = rs.getString("option_c").replace("\"", "&quot;").replace("'", "&#39;");
                        optD = rs.getString("option_d").replace("\"", "&quot;").replace("'", "&#39;");
                        correctAnswer = rs.getString("correct_answer").replace("\"", "&quot;").replace("'", "&#39;");
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>

        <div class="container">
            <h1>Edit Question</h1>
            <a href="manage_questions.jsp" style="text-decoration: underline;">Back to Manage Questions</a>
            <hr>

            <form action="../UpdateQuestionServlet" method="post">
                <input type="hidden" name="id" value="<%= questionId %>">
                
                <div class="form-group">
                    <label>Question Text:</label>
                    <input type="text" name="question_text" value="<%= questionText %>" required>
                </div>
                <div class="form-group">
                    <label>Option A:</label>
                    <input type="text" name="option_a" value="<%= optA %>" required>
                </div>
                <div class="form-group">
                    <label>Option B:</label>
                    <input type="text" name="option_b" value="<%= optB %>" required>
                </div>
                <div class="form-group">
                    <label>Option C:</label>
                    <input type="text" name="option_c" value="<%= optC %>" required>
                </div>
                <div class="form-group">
                    <label>Option D:</label>
                    <input type="text" name="option_d" value="<%= optD %>" required>
                </div>
                <div class="form-group">
                    <label>Correct Answer:</label>
                    <input type="text" name="correct_answer" value="<%= correctAnswer %>" required>
                </div>
                <input type="submit" value="Update Question">
            </form>
        </div>
    </body>
</html>

