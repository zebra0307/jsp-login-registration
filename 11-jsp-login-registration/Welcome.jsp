<%@ page contentType="text/html;charset=UTF-8" %>
<%
String username = (String) session.getAttribute("loggedInUser");
if (username == null) {
    response.sendRedirect("Login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html lang="en"><head><meta charset="UTF-8"><title>Welcome</title></head>
<body>
<h2>Welcome, <%= username.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;") %>!</h2>
<p>You are authenticated.</p>
<form action="Logout.jsp" method="post"><button type="submit">Logout</button></form>
</body></html>
