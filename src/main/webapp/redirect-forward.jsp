<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Redirect vs Forward - jaka Project</title>
  <style>
    body { font-family: Arial; margin: 50px; }
    .container { max-width: 600px; margin: auto; padding: 20px; border: 1px solid #ccc; border-radius: 10px; }
    .card { border: 1px solid #ddd; padding: 15px; margin: 15px 0; border-radius: 5px; }
    button { padding: 10px 20px; margin: 5px; background: #28a745; color: white; border: none; cursor: pointer; }
    .info { background: #e9ecef; padding: 10px; margin: 10px 0; border-radius: 5px; }
  </style>
</head>
<body>
<div class="container">
  <h2>↪️ Redirect vs Forward Demo</h2>

  <div class="card">
    <h3>📤 Send Data to Next Page</h3>
    <form action="redirect-forward.jsp" method="post">
      <input type="text" name="userData" placeholder="Enter some data" required style="width: 80%; padding: 8px;">
      <br><br>
      <button type="submit" name="action" value="redirect">🚀 Redirect (URL changes)</button>
      <button type="submit" name="action" value="forward">➡️ Forward (URL stays same)</button>
    </form>
  </div>

  <div class="info">
    <h3>📖 Key Differences:</h3>
    <p><strong>Redirect:</strong> URL changes, new request, loses attributes, can go to external sites</p>
    <p><strong>Forward:</strong> URL stays same, same request, preserves attributes, server-side only</p>
  </div>

  <%
    String action = request.getParameter("action");
    String userData = request.getParameter("userData");

    if (userData != null && !userData.isEmpty()) {
      request.setAttribute("sharedData", userData);
      request.setAttribute("timestamp", new java.util.Date().toString());

      if ("redirect".equals(action)) {
        String encodedData = java.net.URLEncoder.encode(userData, "UTF-8");
        response.sendRedirect("result.jsp?data=" + encodedData + "&method=redirect");
        return;
      } else if ("forward".equals(action)) {
        request.getRequestDispatcher("result.jsp").forward(request, response);
        return;
      }
    }
  %>

  <br>
  <a href="index.jsp">← Back to Navigation</a>
</div>
</body>
</html>