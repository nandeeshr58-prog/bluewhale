# Quizzy

A JSP/Servlet quiz application with registration, sign-in, quiz scoring, and JSON-backed user storage.

## Requirements

- JDK 8 or later
- Apache Tomcat 9 (this app uses the `javax.servlet` API)
- Maven 3.8 or later

## Build and run

1. From this project folder, build the deployable WAR with `mvn clean package`.
2. Copy `target/quizzy.war` into Tomcat 9's `webapps` folder and start Tomcat.
3. Open `http://localhost:8080/quizzy/` in a browser.
4. Create an account, sign in, and choose **Start the quiz**.

Tomcat's default port is 8080. If you use another port or context path, update the URL accordingly. User records are stored in `WEB-INF/data/users.json` when the app is expanded by Tomcat; for a packed deployment where the webapp has no writable real path, the application stores them under Tomcat's `quizzy-data` directory.

> This project stores quiz data in JSON as a lightweight demo, not as a production multi-user database. Passwords are salted and hashed with PBKDF2. Use HTTPS and a proper database for a public production deployment.
