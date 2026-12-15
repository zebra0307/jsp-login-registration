<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>Registration</title></head>
<body>
  <h2>Register user</h2>
  <form action="register" method="post">
    Name: <input name="name" required><br>
    Password: <input name="password" type="password" required minlength="8"><br>
    Email: <input name="email" type="email" required><br>
    Phone: <input name="phone" required><br>
    <button type="submit">Submit</button>
  </form>
  <p><a href="users">Display registered users</a></p>
</body>
</html>
