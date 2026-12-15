<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
Map<String,Integer> cart = (Map<String,Integer>) session.getAttribute("cart");
if (cart == null) cart = new LinkedHashMap<>();
Map<String,Integer> prices = Map.of(
    "Notebook", 50, "Pen", 10, "USB Drive", 350, "Headphones", 800);
int total = 0;
%>
<!DOCTYPE html>
<html lang="en"><head><meta charset="UTF-8"><title>Shopping cart</title></head>
<body>
<h2>Your shopping cart</h2>
<table border="1" cellpadding="6">
<tr><th>Product</th><th>Unit price (₹)</th><th>Quantity</th><th>Subtotal (₹)</th><th>Action</th></tr>
<% for (Map.Entry<String,Integer> item : cart.entrySet()) {
   int price = prices.get(item.getKey());
   int subtotal = price * item.getValue();
   total += subtotal;
%>
<tr>
<td><%= item.getKey() %></td><td><%= price %></td>
<td><%= item.getValue() %></td><td><%= subtotal %></td>
<td><form action="CartAction.jsp" method="post">
<input type="hidden" name="action" value="remove">
<input type="hidden" name="product" value="<%= item.getKey() %>">
<button type="submit">Remove</button></form></td>
</tr>
<% } %>
<tr><th colspan="3">Total</th><th colspan="2">₹<%= total %></th></tr>
</table>
<form action="CartAction.jsp" method="post">
<input type="hidden" name="action" value="clear">
<button type="submit">Clear cart</button>
</form>
<p><a href="Products.jsp">Continue shopping</a></p>
</body></html>
