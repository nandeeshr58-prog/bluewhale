<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    if (session.getAttribute("score") == null
            || session.getAttribute("total") == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    int score = (Integer)session.getAttribute("score");
    int total = (Integer)session.getAttribute("total");

    double percentage =
        total > 0 ? score * 100.0 / total : 0;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Your result — Quizzy</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<main class="result-main">
    <div class="result-confetti" aria-hidden="true">✦</div>
    <section class="result-card">
        <span class="result-medal"><%= percentage >= 50 ? "✦" : "↗" %></span>
        <p class="eyebrow">QUIZ COMPLETE</p>
        <h1><%= percentage >= 50 ? "Look at you go!" : "Good effort!" %></h1>
        <p class="muted">Showing up and giving it a try is already a win.</p>
        <div class="score-display"><strong><%= score %><span> / <%= total %></span></strong><span class="score-label">correct answers</span></div>
        <progress class="score-track" value="<%= score %>" max="<%= total > 0 ? total : 1 %>"><%= score %> / <%= total %></progress>
        <p class="score-percentage"><%= String.format(java.util.Locale.US, "%.0f", percentage) %>% <span>score</span></p>

        <% if(percentage >= 50) { %>

            <h2 class="success">Congratulations! You Passed!</h2>

        <% } else { %>

            <h2 class="error">Better Luck Next Time!</h2>

        <% } %>

        <div class="result-actions"><a href="QuizServlet" class="button">Try again <span aria-hidden="true">→</span></a><a href="dashboard.jsp" class="text-link">Back to dashboard</a></div>
    </section>
    <a class="result-signout" href="LogoutServlet">Sign out</a>
</main>

</body>
</html>