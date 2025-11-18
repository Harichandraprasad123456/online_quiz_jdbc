<%@page import="com.mycompany.onlinequizapp.Question"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Quiz Result</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <%
            Object questionsObj = getServletContext().getAttribute("questions");
            int totalQuestions = 10;
            if (questionsObj instanceof List) {
                totalQuestions = ((List<Question>) questionsObj).size();
            }
        %>
        <div class="container">
            <h1 style="font-size: 60px; margin-bottom: 10px;">🏆</h1>
            <h1>Quiz Complete!</h1>
            <h2>Congratulations, ${username}!</h2>
            <h3>Your final score is: ${score} / <%= totalQuestions %></h3>
            <br>
            <a href="review.jsp" class="button-link">Review Your Answers</a>
            <a href="leaderboard" class="button-link" style="margin-left: 15px;">View Leaderboard</a>
            <br><br>
            <%-- CORRECTED LINK --%>
            <a href="index.jsp" class="button-link">Play Again</a>
            <a href="LogoutServlet" class="button-link" style="background: linear-gradient(135deg, #a0aec0 0%, #718096 100%); margin-left: 15px;">Logout</a>
        </div>
    </body>
</html>

