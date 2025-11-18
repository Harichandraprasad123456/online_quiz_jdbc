<%@page import="com.mycompany.onlinequizapp.Question"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Quiz Review</title>
        <link rel="stylesheet" href="style.css">
        <style>
            .review-item { text-align: left; margin-bottom: 25px; padding-bottom: 15px; border-bottom: 1px solid #eee; }
            .review-item h3 { margin-bottom: 10px; }
            .correct { color: #28a745; font-weight: bold; }
            .incorrect { color: #dc3545; font-weight: bold; }
        </style>
    </head>
    <body>
        <%
            // REVERTED: Get the list of questions from the application-wide ServletContext
            List<Question> questions = (List<Question>) getServletContext().getAttribute("questions");
            String[] userAnswers = (String[]) session.getAttribute("userAnswers");
            
            if (questions == null || userAnswers == null) {
                response.sendRedirect("index.jsp");
                return;
            }
        %>
        
        <div class="container">
            <h1>Your Quiz Review</h1>
            
            <% for (int i = 0; i < questions.size(); i++) { 
                Question currentQuestion = questions.get(i);
                String userAnswer = userAnswers[i];
                String correctAnswer = currentQuestion.getCorrectAnswer();
                boolean isCorrect = userAnswer != null && userAnswer.equals(correctAnswer);
            %>
                <div class="review-item">
                    <h3>Q<%= (i + 1) %>: <%= currentQuestion.getQuestionText() %></h3>
                    
                    <p><strong>Your Answer:</strong>
                        <% if ("Skipped".equals(userAnswer)) { %>
                            <span class="incorrect">You skipped this question.</span>
                        <% } else if (isCorrect) { %>
                            <span class="correct"><%= userAnswer %> (Correct)</span>
                        <% } else { %>
                            <span class="incorrect"><%= userAnswer == null ? "No answer submitted" : userAnswer %> (Incorrect)</span>
                        <% } %>
                    </p>
                    
                    <% if (!isCorrect) { %>
                        <p class="correct"><strong>Correct Answer:</strong> <%= correctAnswer %></p>
                    <% } %>
                </div>
            <% } %>
            
            <a href="leaderboard" class="button-link">View Leaderboard</a>
            <a href="index.jsp" class="button-link" style="margin-left: 15px;">Play Again</a>
        </div>
    </body>
</html>

