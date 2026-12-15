<%@ page import="java.util.*" %>
<%
Map<String,Integer> cart = (Map<String,Integer>) session.getAttribute("cart");
if (cart == null) {
    cart = new LinkedHashMap<>();
    session.setAttribute("cart", cart);
}
String action = request.getParameter("action");
String product = request.getParameter("product");

if ("add".equals(action) && product != null) {
    // Use a server-side allow-list; do not trust a price submitted by the browser.
    Map<String,Integer> catalogue = Map.of(
        "Notebook", 50, "Pen", 10, "USB Drive", 350, "Headphones", 800);
    if (catalogue.containsKey(product)) {
        cart.merge(product, 1, Integer::sum);
    }
} else if ("remove".equals(action) && product != null) {
    cart.remove(product);
} else if ("clear".equals(action)) {
    cart.clear();
}
response.sendRedirect("Cart.jsp");
%>
