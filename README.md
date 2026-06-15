# Student Management System

CRUD web app for managing students, built with JSP, Servlets and JDBC (MySQL).

## Run

1. Create the database:

       mysql -u root -p < database/schema.sql

2. Set your MySQL username and password in
   `src/main/java/com/sms/util/DBConnection.java`.

3. Build:

       mvn clean package

4. Deploy `target/student-management.war` to Tomcat 10.1+ and open
   http://localhost:8080/student-management/

Uses the `jakarta.*` servlet API, so Tomcat 10 or newer is required.
