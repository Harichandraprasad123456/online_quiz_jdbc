<%@page import="java.util.List"%>
<%@page import="com.mycompany.onlinequizapp.Score"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Leaderboard</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <div class="container">
            <h1>Top 10 Scores</h1>
            
            <% List<Score> scores = (List<Score>) request.getAttribute("scores"); %>

            <table>
                <thead>
                    <tr>
                        <th>Rank</th>
                        <th>Username</th>
                        <th>Score</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (scores != null && !scores.isEmpty()) { %>
                        <% int rank = 1; %>
                        <% for (Score score : scores) { %>
                            <tr>
                                <td><%= rank++ %></td>
                                <td><%= score.getUsername() %></td>
                                <td><%= score.getScore() %></td>
                            </tr>
                        <% } %>
                    <% } else { %>
                        <tr>
                            <td colspan="3">No scores available yet. Be the first to play!</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
            
            <br>
         
            <a href="index.jsp" class="button-link">Play Again</a>
            
            <a href="LogoutServlet" class="button-link" style="background: linear-gradient(135deg, #a0aec0 0%, #718096 100%); margin-left: 15px;">Logout</a>
        </div>
    </body>
</html>

