<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Cookie Demo - jaka Project</title>
    <style>
        body { font-family: Arial; margin: 50px; }
        .container { max-width: 600px; margin: auto; padding: 20px; border: 1px solid #ccc; border-radius: 10px; }
        input { padding: 8px; margin: 5px; width: 200px; }
        button { padding: 10px 20px; background: #007bff; color: white; border: none; cursor: pointer; }
        .info { background: #e9ecef; padding: 10px; margin: 10px 0; border-radius: 5px; }
    </style>
</head>
<body>
<div class="container">
    <h2>🍪 Cookie Management Demo</h2>

    <h3>Set Cookie</h3>
    <form action="cookie-demo.jsp" method="post">
        <input type="text" name="cookieName" placeholder="Cookie Name" required>
        <input type="text" name="cookieValue" placeholder="Cookie Value" required>
        <input type="number" name="cookieAge" placeholder="Max Age (seconds)" value="3600">
        <button type="submit" name="action" value="set">Set Cookie</button>
    </form>

    <h3>Delete Cookie</h3>
    <form action="cookie-demo.jsp" method="post">
        <input type="text" name="deleteCookie" placeholder="Cookie Name to Delete">
        <button type="submit" name="action" value="delete">Delete Cookie</button>
    </form>

    <h3>📋 All Cookies</h3>
    <div class="info">
        <%
            Cookie[] cookies = request.getCookies();
            if (cookies != null && cookies.length > 0) {
                for (Cookie cookie : cookies) {
                    out.println("<p><strong>" + cookie.getName() + "</strong>: " + cookie.getValue() +
                            " (Max Age: " + cookie.getMaxAge() + "s)</p>");
                }
            } else {
                out.println("<p>No cookies found</p>");
            }
        %>
    </div>

    <%
        String action = request.getParameter("action");

        if ("set".equals(action)) {
            String name = request.getParameter("cookieName");
            String value = request.getParameter("cookieValue");
            int maxAge = Integer.parseInt(request.getParameter("cookieAge"));

            Cookie cookie = new Cookie(name, value);
            cookie.setMaxAge(maxAge);
            cookie.setPath("/");
            response.addCookie(cookie);

            out.println("<div class='info' style='background: #d4edda;'>✅ Cookie '" + name + "' set successfully!</div>");
        }

        if ("delete".equals(action)) {
            String deleteName = request.getParameter("deleteCookie");
            Cookie[] existingCookies = request.getCookies();
            if (existingCookies != null) {
                for (Cookie cookie : existingCookies) {
                    if (cookie.getName().equals(deleteName)) {
                        cookie.setMaxAge(0);
                        cookie.setPath("/");
                        response.addCookie(cookie);
                        out.println("<div class='info' style='background: #f8d7da;'>🗑️ Cookie '" + deleteName + "' deleted!</div>");
                    }
                }
            }
        }
    %>

    <br>
    <a href="index.jsp">← Back to Navigation</a>
</div>
</body>
</html>