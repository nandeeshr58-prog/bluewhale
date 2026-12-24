<%@ page contentType="text/html;charset=UTF-8" %>
<%
	if (session.getAttribute("userId") != null) {
		response.sendRedirect("dashboard.jsp");
		return;
	}
	String error = request.getParameter("error");
	String registered = request.getParameter("registered");
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Sign in — Quizzy</title>
	<link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-page">
	<a class="brand auth-brand" href="index.jsp"><span class="brand-mark">Q</span> quizzy</a>
	<main class="auth-layout">
		<section class="auth-aside">
			<p class="eyebrow"><span class="eyebrow-dot"></span> GOOD TO SEE YOU</p>
			<h1>Pick up<br>where you <span class="accent-text">left off.</span></h1>
			<p>Your next little win is just around the corner.</p>
			<div class="aside-note"><span>✦</span> Every question is a chance to grow.</div>
		</section>
		<section class="auth-card">
			<div class="card-heading"><span class="card-icon">↗</span><p class="eyebrow">WELCOME BACK</p><h2>Sign in to Quizzy</h2><p class="muted">Let’s get you back to the good stuff.</p></div>
			<% if ("success".equals(registered)) { %><div class="alert alert-success" role="status">Account created! Sign in to start your first quiz.</div><% } %>
			<% if ("invalid".equals(error)) { %><div class="alert alert-error" role="alert">Email or password doesn't match. Please try again.</div><% } %>
			<% if ("server".equals(error)) { %><div class="alert alert-error" role="alert">We couldn't sign you in right now. Please try again.</div><% } %>
			<form action="LoginServlet" method="post" class="form-stack">
				<label for="email">Email address</label>
				<input id="email" name="email" type="email" placeholder="you@example.com" autocomplete="email" maxlength="254" required>
				<label for="password">Password</label>
				<input id="password" name="password" type="password" placeholder="Your password" autocomplete="current-password" required>
				<button class="button button-full" type="submit">Sign in <span aria-hidden="true">→</span></button>
			</form>
			<p class="auth-switch">New around here? <a href="register.jsp">Create an account</a></p>
		</section>
	</main>
	<footer class="auth-footer"><a href="index.jsp">← Back to home</a><span>Made for curious minds.</span></footer>
</body>
</html>
