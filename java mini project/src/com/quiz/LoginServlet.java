package com.quiz;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.json.JSONArray;
import org.json.JSONObject;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null
                || email.trim().isEmpty() || password.isEmpty()) {
            response.sendRedirect("login.jsp?error=invalid");
            return;
        }

        email = email.trim();

        try {
            synchronized (JsonUtil.class) {
                JSONArray users = JsonUtil.readJSON(
                    getServletContext(), "users.json"
                );

                for (int i = 0; i < users.length(); i++) {

                    JSONObject user = users.getJSONObject(i);
                    if (!user.getString("email").equalsIgnoreCase(email)) {
                        continue;
                    }

                    String storedPassword = user.getString("password");
                    if (!PasswordUtil.verify(password, storedPassword)) {
                        break;
                    }

                    if (!PasswordUtil.isHashed(storedPassword)) {
                        user.put("password", PasswordUtil.hash(password));
                        JsonUtil.writeJSON(
                            getServletContext(), "users.json", users
                        );
                    }

                    HttpSession existing = request.getSession(false);
                    if (existing != null) {
                        existing.invalidate();
                    }

                    HttpSession session = request.getSession();

                    session.setAttribute("userId", user.getInt("id"));
                    session.setAttribute(
                        "username", user.getString("username")
                    );
                    session.setAttribute("csrfToken",
                        java.util.UUID.randomUUID().toString());

                    response.sendRedirect("dashboard.jsp");
                    return;
                }
            }

            response.sendRedirect("login.jsp?error=invalid");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=server");
        }
    }
}