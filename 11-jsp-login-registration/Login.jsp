<%@ page import="java.sql.*" %>
<%@ page import="org.mindrot.jbcrypt.BCrypt" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
String message = "";
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String storedHash = null;

    if (username != null && password != null) {
        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(
                 "SELECT password_hash FROM jsp_users WHERE username = ?")) {
            ps.setString(1, username.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) storedHash = rs.getString("password_hash");
            }
        } catch (Exception e) {
            application.log("Login database error", e);
        }
    }

    if (storedHash != null && BCrypt.checkpw(password, storedHash)) {
        session.setAttribute("loggedInUser", username.trim());
        response.sendRedirect("Welcome.jsp");
        return;
    } else {
        message = "Invalid username or password.";
    }
}
%>
<!DOCTYPE html>
<html lang="en"><head><meta charset="UTF-8"><title>Login</title></head>
<body>
<h2>Login</h2>
<p><%= message %></p>
<form method="post">
  Username: <input name="username" required><br>
  Password: <input name="password" type="password" required><br>
  <button type="submit">Login</button>
</form>
<p><a href="Register.jsp">Create account</a></p>
</body></html>
