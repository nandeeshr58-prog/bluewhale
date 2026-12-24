package com.quiz;

import java.io.IOException;
import java.security.MessageDigest;
import java.nio.charset.StandardCharsets;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.json.JSONArray;
import org.json.JSONObject;

@WebServlet("/QuizServlet")
public class QuizServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        session.removeAttribute("score");
        session.removeAttribute("total");
        if (session.getAttribute("csrfToken") == null) {
            session.setAttribute("csrfToken",
                java.util.UUID.randomUUID().toString());
        }

        response.sendRedirect("quiz.jsp");
    }

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        String expectedToken = (String) session.getAttribute("csrfToken");
        String submittedToken = request.getParameter("csrfToken");
        if (expectedToken == null || submittedToken == null
            || !MessageDigest.isEqual(
                expectedToken.getBytes(StandardCharsets.UTF_8),
                submittedToken.getBytes(StandardCharsets.UTF_8))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        int score = 0;
        int total = 0;

        try {
            JSONArray questions = JsonUtil.getQuestions(
                getServletContext()
            );

            total = questions.length();

            String expectedTotal = request.getParameter("expectedTotal");
            if (expectedTotal == null
                    || !expectedTotal.equals(Integer.toString(total))) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            for (int i = 0; i < questions.length(); i++) {

                JSONObject question = questions.getJSONObject(i);

                int questionId = question.getInt("id");

                int correctAnswer =
                    question.getInt("correct_answer");

                String answer = request.getParameter(
                    "answer_" + questionId
                );

                if (answer != null) {
                    try {
                        if (Integer.parseInt(answer) == correctAnswer) {
                            score++;
                        }
                    } catch (NumberFormatException e) {
                        // Invalid answer is counted as incorrect.
                    }
                }
            }

            session.setAttribute("score", score);
            session.setAttribute("total", total);
            session.removeAttribute("csrfToken");

            response.sendRedirect("ResultServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=quiz");
        }
    }
}