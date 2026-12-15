package app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        if (name == null || password == null || email == null || phone == null
                || name.isBlank() || password.length() < 8 || email.isBlank() || phone.isBlank()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid registration details.");
            return;
        }

        String sql = "INSERT INTO registered_users(name,password_hash,email,phone) VALUES(?,?,?,?)";
        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name.trim());
            ps.setString(2, BCrypt.hashpw(password, BCrypt.gensalt()));
            ps.setString(3, email.trim().toLowerCase());
            ps.setString(4, phone.trim());
            ps.executeUpdate();
            response.sendRedirect(request.getContextPath() + "/users");
        } catch (java.sql.SQLIntegrityConstraintViolationException e) {
            response.sendError(HttpServletResponse.SC_CONFLICT, "Email is already registered.");
        } catch (Exception e) {
            throw new ServletException("Could not register user.", e);
        }
    }
}
