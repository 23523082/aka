<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>jaka Project - Tomcat EE Demo</title>
    <style>
        body { font-family: Arial; margin: 50px; text-align: center; }
        .container { max-width: 800px; margin: auto; }
        .card { display: inline-block; width: 250px; margin: 20px; padding: 20px;
            border: 1px solid #ddd; border-radius: 10px; background: #f9f9f9; }
        a { text-decoration: none; color: #007bff; font-size: 18px; }
        h2 { color: #333; }
    </style>
</head>
<body>
<div class="container">
    <h1>🏠 jaka Tomcat EE Project</h1>
    <h2>Servlet & JSP Demos</h2>

    <div class="card">
        <h3>🍪 Cookie Demo</h3>
        <p>Create, read, and delete cookies</p>
        <a href="cookie-demo.jsp">View Demo →</a>
    </div>

    <div class="card">
        <h3>↪️ Redirect vs Forward</h3>
        <p>Understand the difference</p>
        <a href="redirect-forward.jsp">View Demo →</a>
    </div>

    <div class="card">
        <h3>📝 Hello Servlet</h3>
        <p>Your existing servlet</p>
        <a href="hello-servlet">View Demo →</a>
    </div>
</div>

<div class="card" style="background: #e3f2fd;">
    <h3>🍪 Current Cookies (from any page)</h3>
    <%
        Cookie[] cookies = request.getCookies();
        if (cookies != null && cookies.length > 0) {
            for (Cookie cookie : cookies) {
                out.println("<p><strong>" + cookie.getName() + "</strong>: " + cookie.getValue() + "</p>");
            }
        } else {
            out.println("<p>No cookies set yet. Go to Cookie Demo first!</p>");
        }
    %>
    <br>
    <a href="cookie-demo.jsp">Manage Cookies →</a>
</div>
</body>
</html>