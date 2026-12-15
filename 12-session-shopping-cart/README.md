Deploy these JSP files in a Jakarta web application on Tomcat 10.1.
Open `Products.jsp`, add products, and view `Cart.jsp`. The cart is stored
in `HttpSession`, so it remains associated with the user's session across requests.
The server looks up prices from its own catalogue rather than trusting submitted prices.
