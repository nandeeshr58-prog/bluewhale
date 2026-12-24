<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="org.json.JSONArray" %>
<%@ page import="org.json.JSONObject" %>
<%@ page import="com.quiz.JsonUtil" %>

<%
    if(session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    JSONArray questions = JsonUtil.getQuestions(application);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quick quiz — Quizzy</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/script.js"></script>
</head>

<body>

<main class="quiz-main">
    <header class="quiz-header"><a class="brand" href="dashboard.jsp"><span class="brand-mark">Q</span> quizzy</a><a class="nav-link" href="dashboard.jsp">Exit quiz</a></header>
    <section class="quiz-intro"><p class="eyebrow"><span class="eyebrow-dot"></span> YOUR QUICK QUIZ</p><h1>Let’s see what<br><span class="accent-text">you know.</span></h1><p class="muted">Choose one answer for each question. Take your time.</p><div class="quiz-progress"><div class="progress-track"><span id="quizProgress"></span></div><span id="progressLabel">0 of <%= questions.length() %> answered</span></div></section>
    <form action="QuizServlet" method="post" onsubmit="return confirmSubmit()">
        <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
        <input type="hidden" name="expectedTotal" value="<%= questions.length() %>">

        <%
            for(int i = 0; i < questions.length(); i++) {

                JSONObject q = questions.getJSONObject(i);
                int id = q.getInt("id");
        %>

        <fieldset class="question-card">
            <legend class="question-title"><span class="question-number"><%= String.format("%02d", i + 1) %></span><span><%= JsonUtil.escapeHtml(q.getString("question")) %></span></legend>
            <div class="answer-list">
            <% for (int option = 1; option <= 4; option++) { %>
                <label class="answer-option"><input type="radio" name="answer_<%= id %>" value="<%= option %>"><span class="answer-marker"><%= (char) ('A' + option - 1) %></span><span><%= JsonUtil.escapeHtml(q.getString("option" + option)) %></span></label>
            <% } %>
            </div>
        </fieldset>

        <%
            }
        %>

        <div class="quiz-submit-row"><p>Do your best — that’s all that counts.</p><button class="button" type="submit">See my result <span aria-hidden="true">→</span></button></div>

    </form>

</main>

</body>
</html>