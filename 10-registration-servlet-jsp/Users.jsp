<%@ page import="java.util.List" %>
<%@ page import="app.UsersServlet.User" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>Registered users</title></head>
<body>
<h2>Registered users</h2>
<table border="1" cellpadding="6">
<tr><th>Name</th><th>Email</th><th>Phone</th></tr>
<%
  List<User> users = (List<User>) request.getAttribute("users");
  if (users != null) {
    for (User user : users) {
%>
<tr>
  <td><%= esc(user.name) %></td>
  <td><%= esc(user.email) %></td>
  <td><%= esc(user.phone) %></td>
</tr>
<%  } } %>
</table>
<p><a href="Register.jsp">Register another user</a></p>
<%!
  private String esc(String s) {
    if (s == null) return "";
    return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;")
            .replace("\"","&quot;").replace("'","&#39;");
  }
%>
</body>
</html>
