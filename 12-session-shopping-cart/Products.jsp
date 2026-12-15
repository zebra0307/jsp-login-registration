<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
Map<String,Integer> products = new LinkedHashMap<>();
products.put("Notebook", 50);
products.put("Pen", 10);
products.put("USB Drive", 350);
products.put("Headphones", 800);
%>
<!DOCTYPE html>
<html lang="en"><head><meta charset="UTF-8"><title>Products</title></head>
<body>
<h2>Products</h2>
<table border="1" cellpadding="6">
<tr><th>Product</th><th>Price (₹)</th><th>Action</th></tr>
<% for (Map.Entry<String,Integer> p : products.entrySet()) { %>
<tr>
<td><%= p.getKey() %></td><td><%= p.getValue() %></td>
<td>
<form action="CartAction.jsp" method="post">
<input type="hidden" name="action" value="add">
<input type="hidden" name="product" value="<%= p.getKey() %>">
<input type="hidden" name="price" value="<%= p.getValue() %>">
<button type="submit">Add to cart</button>
</form>
</td>
</tr>
<% } %>
</table>
<p><a href="Cart.jsp">View cart</a></p>
</body></html>
