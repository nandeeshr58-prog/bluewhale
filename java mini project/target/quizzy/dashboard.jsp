<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.quiz.JsonUtil" %>
<%@ page import="org.json.JSONArray" %>
<%
	if (session.getAttribute("userId") == null) {
		response.sendRedirect("login.jsp");
		return;
	}
	String username = JsonUtil.escapeHtml(String.valueOf(session.getAttribute("username")));
	JSONArray questions = JsonUtil.getQuestions(application);
	Object scoreValue = session.getAttribute("score");
	Object totalValue = session.getAttribute("total");
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Your dashboard — Quizzy</title>
	<link rel="stylesheet" href="css/style.css">
</head>
<body class="app-page">
	<header class="app-header"><a class="brand" href="dashboard.jsp"><span class="brand-mark">Q</span> quizzy</a><div class="user-menu"><span class="avatar"><%= username.substring(0, 1).toUpperCase() %></span><span class="user-greeting">Hi, <strong><%= username %></strong></span><a class="nav-link" href="LogoutServlet">Sign out</a></div></header>
	<main class="dashboard-main">
		<section class="welcome-panel"><div><p class="eyebrow"><span class="eyebrow-dot"></span> YOUR QUIZ SPACE</p><h1>Ready for a little<br><span class="accent-text">brain boost?</span></h1><p class="welcome-copy">A few thoughtful questions. A satisfying little win. Let’s go.</p><a class="button" href="QuizServlet">Start the quiz <span aria-hidden="true">→</span></a></div><div class="welcome-illustration" aria-hidden="true"><div class="illustration-ring"></div><div class="illustration-bulb">✦</div><span class="bubble bubble-one">?</span><span class="bubble bubble-two">✓</span></div></section>
		<section class="dashboard-stats" aria-label="Quiz information"><article class="stat-card"><span class="stat-icon stat-purple">☷</span><span class="stat-number"><%= questions.length() %></span><span class="stat-label">questions to explore</span></article><article class="stat-card"><span class="stat-icon stat-yellow">◷</span><span class="stat-number">~3 min</span><span class="stat-label">to complete</span></article><article class="stat-card"><span class="stat-icon stat-green">✧</span><span class="stat-number">Just you</span><span class="stat-label">no leaderboard pressure</span></article></section>
		<% if (scoreValue != null && totalValue != null) { %><section class="last-result"><div><p class="eyebrow">YOUR LAST RESULT</p><h2><%= scoreValue %> out of <%= totalValue %> correct</h2><p class="muted">Every round is a fresh chance to learn something.</p></div><a class="text-link" href="ResultServlet">Review result <span aria-hidden="true">→</span></a></section><% } %>
		<p class="dashboard-footnote"><span>✦</span> Take your time. Trust what you know.</p>
	</main>
</body>
</html>
