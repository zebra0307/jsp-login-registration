<%@ page import="java.sql.*" %>
<%@ page import="org.mindrot.jbcrypt.BCrypt" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
String message = "";
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String email = request.getParameter("email");
    if (username == null || password == null || email == null ||
        username.isBlank() || email.isBlank() || password.length() < 8) {
        message = "Enter all fields; password must contain at least 8 characters.";
    } else {
        String sql = "INSERT INTO jsp_users(username,password_hash,email) VALUES(?,?,?)";
        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username.trim());
            ps.setString(2, BCrypt.hashpw(password, BCrypt.gensalt()));
            ps.setString(3, email.trim().toLowerCase());
            ps.executeUpdate();
            message = "Registration successful.";
        } catch (SQLIntegrityConstraintViolationException e) {
            message = "Username or email already exists.";
        } catch (Exception e) {
            application.log("Registration failed", e);
            message = "Registration failed. Check server configuration.";
        }
    }
}
%>
<!DOCTYPE html>
<html lang="en"><head><meta charset="UTF-8"><title>Register</title></head>
<body>
<h2>User registration</h2>
<p><%= message.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;") %></p>
<form method="post">
  Username: <input name="username" required><br>
  Password: <input name="password" type="password" minlength="8" required><br>
  Email: <input name="email" type="email" required><br>
  <button type="submit">Register</button>
</form>
<p><a href="Login.jsp">Login</a></p>
</body></html>
