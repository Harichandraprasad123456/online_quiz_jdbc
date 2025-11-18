<%@page import="com.mycompany.onlinequizapp.Question"%>
<%@page import="java.util.List"%>
<%@page contentType="text-html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Quiz in Progress</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <%
            String username = (String) session.getAttribute("username");
            Integer questionNumber = (Integer) session.getAttribute("questionNumber");
            
            // REVERTED: Get the list of questions from the application-wide ServletContext
            List<Question> questions = (List<Question>) getServletContext().getAttribute("questions");
            
           
            Question currentQuestion = questions.get(questionNumber);
        %>

        <div class="container">
            <div class="timer">Time Left: <span id="countdown">30</span>s</div>
            
            <h1>Question <%= (questionNumber + 1) %> / <%= questions.size() %></h1>
            <h3>Hello, <%= username %>!</h3>
            <hr style="margin-bottom: 25px;">

            <form action="QuizServlet" method="post" class="quiz-form" id="quizForm">
                <h2><%= currentQuestion.getQuestionText() %></h2>
                <% for (String option : currentQuestion.getOptions()) { %>
                    <input type="radio" id="<%= option %>" name="answer" value="<%= option %>">
                    <label for="<%= option %>"><%= option %></label><br><br>
                <% } %>
                <div class="button-group">
                    <input type="submit" name="action" value="Skip Question" class="button-skip">
                    <input type="submit" name="action" value="Submit Answer" class="button-submit">
                </div>
            </form>
        </div>
        
        <script>
            let timeLeft = 30;
            const countdownElement = document.getElementById('countdown');
            const skipButton = document.querySelector('.button-skip');

            const timer = setInterval(() => {
                timeLeft--;
                countdownElement.textContent = timeLeft;

                if (timeLeft <= 0) {
                    clearInterval(timer);
                    if (skipButton) { skipButton.click(); }
                }
            }, 1000);
        </script>
    </body>
</html>

