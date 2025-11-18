<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Welcome to QuizApp</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>

   
        <nav class="navbar">
            <div class="logo">QuizApp</div>
            <div class="nav-links">
               
                <% if (session.getAttribute("username") != null) { %>
                    <%-- Links to show if the user IS logged in --%>
                    <a href="categories.jsp">Choose Category</a>
                    <a href="leaderboard">Leaderboard</a>
                    <a href="LogoutServlet">Logout</a>
                <% } else { %>
                    <%-- Links to show if the user is NOT logged in --%>
                    <a href="login.html">Player Login</a>
                    <a href="admin/login.jsp">Admin Login</a>
                <% } %>
            </div>
        </nav>

       
        <div class="container">
            <h1>The Ultimate Online Quiz Platform</h1>
            <p>Test your knowledge on a variety of topics. Log in to play and compete for a spot on the leaderboard!</p>
            
            <% if (session.getAttribute("username") == null) { %>
                 <a href="login.html" class="button-link">Get Started</a>
            <% } else { %>
                 <a href="categories.jsp" class="button-link">Choose a Quiz</a>
            <% } %>
        </div>

    </body>
</html>

