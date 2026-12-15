package app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/users")
public class UsersServlet extends HttpServlet {
    public static class User {
        public String name, email, phone;
        User(String name, String email, String phone) {
            this.name = name; this.email = email; this.phone = phone;
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<User> users = new ArrayList<>();
        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "SELECT name,email,phone FROM registered_users ORDER BY id DESC");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) users.add(new User(
                    rs.getString("name"), rs.getString("email"), rs.getString("phone")));
        } catch (SQLException e) {
            throw new ServletException("Could not read users.", e);
        }
        request.setAttribute("users", users);
        request.getRequestDispatcher("/Users.jsp").forward(request, response);
    }
}
