import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;

@WebServlet("/login")
public class CookieLoginServlet extends HttpServlet {
    // Classroom-only demonstration. Never put real passwords in client-side cookies.
    private static final Map<String, String> DEMO_USERS = new LinkedHashMap<>();

    @Override
    public void init() {
        DEMO_USERS.put("user1", "pwd1");
        DEMO_USERS.put("user2", "pwd2");
        DEMO_USERS.put("user3", "pwd3");
        DEMO_USERS.put("user4", "pwd4");
    }

    // Step 1: create a cookie containing the four demo user IDs/passwords.
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        StringBuilder value = new StringBuilder();
        for (Map.Entry<String, String> entry : DEMO_USERS.entrySet()) {
            if (value.length() > 0) value.append(";");
            value.append(entry.getKey()).append(":").append(entry.getValue());
        }

        Cookie cookie = new Cookie("demoCredentials",
                java.net.URLEncoder.encode(value.toString(), StandardCharsets.UTF_8));
        cookie.setHttpOnly(true);
        cookie.setSecure(request.isSecure());
        cookie.setPath(request.getContextPath().isEmpty() ? "/" : request.getContextPath());
        cookie.setMaxAge(10 * 60);
        response.addCookie(cookie);

        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<h3>Demo credential cookie created.</h3>");
            out.println("<p><a href='" + request.getContextPath()
                    + "/Login.html'>Open login form</a></p>");
        }
    }

    // Step 2: compare submitted credentials with the cookie's values.
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String userId = request.getParameter("userId");
        String password = request.getParameter("password");
        String cookieValue = null;

        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("demoCredentials".equals(cookie.getName())) {
                    cookieValue = URLDecoder.decode(cookie.getValue(), StandardCharsets.UTF_8);
                    break;
                }
            }
        }

        boolean authenticated = false;
        if (cookieValue != null && userId != null && password != null) {
            for (String pair : cookieValue.split(";")) {
                String[] parts = pair.split(":", 2);
                if (parts.length == 2 && parts[0].equals(userId)
                        && parts[1].equals(password)) {
                    authenticated = true;
                    break;
                }
            }
        }

        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            if (authenticated) out.println("<h2>Login successful: " + escape(userId) + "</h2>");
            else out.println("<h2>Invalid credentials or cookie not created.</h2>");
            out.println("<p><a href='" + request.getContextPath()
                    + "/Login.html'>Back</a></p>");
        }
    }

    private String escape(String value) {
        return value.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;");
    }
}
