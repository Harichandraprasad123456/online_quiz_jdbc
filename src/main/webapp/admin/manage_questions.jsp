<%@page import="com.mycompany.onlinequizapp.Question"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Manage Questions</title>
        <link rel="stylesheet" href="../style.css">
        <style>
            .container { max-width: 800px; }
            .form-group { text-align: left; margin-bottom: 15px; }
            .form-group label { display: block; margin-bottom: 5px; }
            .form-group input[type="text"] { width: 100%; margin-bottom: 0; }
            .action-link { text-decoration: none; font-weight: bold; }
            .edit-link { color: #007bff; } /* Blue */
            .delete-link { color: #dc3545; margin-left: 10px; } /* Red */
        </style>
    </head>
    <body>
        <%
            // Security check
            if (session.getAttribute("adminUser") == null) {
                response.sendRedirect("login.jsp");
                return;
            }
            List<Question> questions = (List<Question>) getServletContext().getAttribute("questions");
        %>

        <div class="container">
            <h1>Manage Quiz Questions</h1>
            <a href="dashboard.jsp" style="text-decoration: underline;">Back to Dashboard</a>
            <hr>

            <h3>Existing Questions</h3>
            <table>
                <thead>
                    <tr>
                        <th>Question Text</th>
                        <th>Correct Answer</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (questions != null && !questions.isEmpty()) { %>
                        <% for (Question q : questions) { %>
                            <tr>
                                <td><%= q.getQuestionText() %></td>
                                <td><%= q.getCorrectAnswer() %></td>
                                <td>
                                    <%-- This is the new, working Edit link --%>
                                    <a href="edit_question.jsp?id=<%= q.getId() %>" class="action-link edit-link">Edit</a>
                                    <a href="../DeleteQuestionServlet?id=<%= q.getId() %>" class="action-link delete-link" onclick="return confirm('Are you sure you want to delete this question?');">Delete</a>
                                </td>
                            </tr>
                        <% } %>
                    <% } else { %>
                        <tr><td colspan="3">No questions found in the database.</td></tr>
                    <% } %>
                </tbody>
            </table>

            <hr style="margin-top: 40px;">

            <h3>Add New Question</h3>
            <form action="../AddQuestionServlet" method="post">
                <div class="form-group"><label>Question Text:</label><input type="text" name="question_text" required></div>
                <div class="form-group"><label>Option A:</label><input type="text" name="option_a" required></div>
                <div class="form-group"><label>Option B:</label><input type="text" name="option_b" required></div>
                <div class="form-group"><label>Option C:</label><input type="text" name="option_c" required></div>
                <div class="form-group"><label>Option D:</label><input type="text" name="option_d" required></div>
                <div class="form-group"><label>Correct Answer:</label><input type="text" name="correct_answer" required></div>
                <input type="submit" value="Add Question">
            </form>
        </div>
    </body>
</html>

