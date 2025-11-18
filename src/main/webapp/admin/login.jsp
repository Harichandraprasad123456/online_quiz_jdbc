<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Login</title>
        <%-- UPDATED: This path is more reliable and will always find the stylesheet --%>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    </head>
    <body>
        <div class="container">
            <h1>Admin Panel Login</h1>
            
            <%-- Display an error message if login fails --%>
            <% 
                String error = (String) request.getAttribute("error");
                if (error != null) {
            %>
                <p style="color: red; font-weight: bold; margin-bottom: 15px;"><%= error %></p>
            <% } %>

            <form action="${pageContext.request.contextPath}/AdminLoginServlet" method="post">
                <input type="text" name="username" placeholder="Admin Username" required style="margin-bottom: 15px;">
                <input type="password" name="password" placeholder="Admin Password" required>
                <input type="submit" value="Login">
            </form>
        </div>
    </body>
</html>

