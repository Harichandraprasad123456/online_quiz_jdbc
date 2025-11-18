<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Dashboard</title>
        <link rel="stylesheet" href="../style.css">
    </head>
    <body>
        <%
            // Security check: If no admin is logged in, redirect to the login page
            if (session.getAttribute("adminUser") == null) {
                response.sendRedirect("login.jsp");
                return; // Stop the page from loading further
            }
        %>

        <div class="container">
            <h1>Admin Dashboard</h1>
            <h3>Welcome, ${adminUser}!</h3>
            <hr>
            <p>From here you can manage the quiz content.</p>
            
            <a href="manage_questions.jsp" class="button-link">Manage Questions</a>
            <br><br>
            <a href="../LogoutServlet" class="button-link" style="background: linear-gradient(135deg, #a0aec0 0%, #718096 100%);">Logout</a>

        </div>
    </body>
</html>
