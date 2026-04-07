<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Result - jaka Project</title>
  <style>
    body { font-family: Arial; margin: 50px; }
    .container { max-width: 600px; margin: auto; padding: 20px; border: 1px solid #ccc; border-radius: 10px; }
    .data { background: #d4edda; padding: 15px; margin: 15px 0; border-radius: 5px; border-left: 4px solid #28a745; }
    .info { background: #e9ecef; padding: 10px; margin: 10px 0; border-radius: 5px; }
  </style>
</head>
<body>
<div class="container">
  <h2>📄 Result Page</h2>

  <div class="info">
    <p><strong>Request URL:</strong> <%= request.getRequestURL() %></p>
    <p><strong>Method Used:</strong>
      <%
        String method = request.getParameter("method");
        if (method == null) {
          String data = (String) request.getAttribute("sharedData");
          if (data != null) {
            out.println("FORWARD (Server-side - URL unchanged)");
          } else {
            out.println("REDIRECT (Client-side - URL changed)");
          }
        } else {
          out.println(method.toUpperCase());
        }
      %>
    </p>
  </div>

  <div class="data">
    <h3>📦 Received Data:</h3>
    <%
      String data = request.getParameter("data");
      if (data == null) {
        data = (String) request.getAttribute("sharedData");
      }

      if (data != null) {
        out.println("<p><strong>Value:</strong> " + data + "</p>");
      } else {
        out.println("<p>No data received</p>");
      }

      String timestamp = (String) request.getAttribute("timestamp");
      if (timestamp != null) {
        out.println("<p><strong>Timestamp:</strong> " + timestamp + "</p>");
      }
    %>
  </div>

  <br>
  <a href="redirect-forward.jsp">← Back to Demo</a>
  &nbsp;|&nbsp;
  <a href="index.jsp">Home</a>
</div>
</body>
</html>