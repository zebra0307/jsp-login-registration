# Web Programming Assignments 7–12

This bundle contains six separate, runnable examples based on the six questions in the supplied image.

## Contents

| Assignment | Folder | Main technology |
|---|---|---|
| 7 | `07-node-cli` | Node.js command-line utility (uppercase, factorial, password) |
| 8 | `08-mongodb-aggregation` | MongoDB aggregation (average age by city) |
| 9 | `09-cookie-auth-servlet` | Jakarta Servlet + HTML login form |
| 10 | `10-registration-servlet-jsp` | Jakarta Servlet + JSP + MySQL |
| 11 | `11-jsp-login-registration` | JSP + JDBC + MySQL |
| 12 | `12-session-shopping-cart` | JSP + HttpSession |

## Java web examples

- Target: Java 17+, Jakarta Servlet 6.0, Tomcat 10.1.
- The examples use `jakarta.servlet.*`. For Tomcat 9 or older, change imports to `javax.servlet.*` and use the matching API dependency.
- Database examples use MySQL. Create the database and tables using each folder's `schema.sql`.
- Update database credentials in the Java/JSP files before running.
- Add the MySQL Connector/J driver to each web application's `WEB-INF/lib`, or add it through your IDE/build configuration.

## Important security note

Assignment 9 explicitly asks to place usernames and passwords in a cookie. This is implemented only as a classroom demonstration. **Never store passwords in cookies in a real application.** Cookies can be read or stolen. Real authentication should use hashed passwords in a database and a server-side session, with HTTPS and secure cookie flags.

The database examples store password hashes using BCrypt in assignments 10 and 11. Add the `jbcrypt` library (`org.mindrot:jbcrypt:0.4`) to those applications. This is safer than storing plaintext passwords.

## Run assignment 7

```bash
cd 07-node-cli
node cli.js uppercase "hello world"
node cli.js factorial 5
node cli.js password 16
```

## Run assignment 8

```bash
cd 08-mongodb-aggregation
npm install
# Set MONGODB_URI, then:
node average-age-by-city.js
```

The script expects a `users` collection with documents containing `name`, `city`, and numeric `age` fields.

## Database setup

For assignments 10 and 11, create the database and table using the supplied `schema.sql`. Example local MySQL settings used in the source are `localhost:3306`, database `web_assignments`, user `root`; change them to match your machine.
