package com.quiz;

import java.io.IOException;
import java.util.regex.Pattern;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.json.JSONArray;
import org.json.JSONObject;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final Pattern EMAIL_PATTERN = Pattern.compile(
        "^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$"
    );

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        username = username == null ? "" : username.trim();
        email = email == null ? "" : email.trim();

        if (username.length() < 2 || username.length() > 50
                || email.length() > 254
                || !EMAIL_PATTERN.matcher(email).matches()
                || password == null || password.length() < 8
                || password.length() > 72) {
            response.sendRedirect("register.jsp?error=invalid");
            return;
        }

        try {
            synchronized (JsonUtil.class) {

                JSONArray users = JsonUtil.readJSON(
                    getServletContext(), "users.json"
                );

                for (int i = 0; i < users.length(); i++) {

                    JSONObject user = users.getJSONObject(i);

                    if (user.getString("email")
                            .equalsIgnoreCase(email)) {

                        response.sendRedirect(
                            "register.jsp?error=exists"
                        );
                        return;
                    }
                }

                int id = 1;

                for (int i = 0; i < users.length(); i++) {
                    id = Math.max(id,
                        users.getJSONObject(i).getInt("id") + 1);
                }

                JSONObject newUser = new JSONObject();

                newUser.put("id", id);
                newUser.put("username", username);
                newUser.put("email", email);
                newUser.put("password", PasswordUtil.hash(password));

                users.put(newUser);

                JsonUtil.writeJSON(
                    getServletContext(), "users.json", users
                );
            }

            response.sendRedirect("login.jsp?registered=success");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=failed");
        }
    }
}