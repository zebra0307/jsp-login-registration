Run `schema.sql`, update credentials in `DB.java`, and add MySQL Connector/J,
Jakarta Servlet API (provided by Tomcat 10.1), and jbcrypt 0.4.
Deploy as a web application. Open `Register.jsp`; registration inserts a row,
then `/users` displays name, email, and phone (never the password hash).

Place the Java source files under `src/app/` and compile them into `WEB-INF/classes/app/` (or configure this source folder in your IDE). The JSPs then import the `app` package.
