Run `schema.sql`, update DB credentials in `DB.java`, and add MySQL Connector/J,
Jakarta Servlet API (Tomcat 10.1), and jbcrypt 0.4. Deploy the JSPs and `DB.java`
in the same web application. Open `Register.jsp` to create 3–4 test accounts,
then authenticate through `Login.jsp`. Passwords are BCrypt hashes, not plaintext.

Place the Java source files under `src/app/` and compile them into `WEB-INF/classes/app/` (or configure this source folder in your IDE). The JSPs then import the `app` package.
