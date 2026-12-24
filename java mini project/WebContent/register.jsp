<%@ page contentType="text/html;charset=UTF-8" %>
<%
	if (session.getAttribute("userId") != null) {
		response.sendRedirect("dashboard.jsp");
		return;
	}
	String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Create account — Quizzy</title>
	<link rel="stylesheet" href="css/style.css">
	<script src="js/script.js" defer></script>
</head>
<body class="auth-page">
	<a class="brand auth-brand" href="index.jsp"><span class="brand-mark">Q</span> quizzy</a>
	<main class="auth-layout">
		<section class="auth-aside">
			<p class="eyebrow"><span class="eyebrow-dot"></span> YOUR NEXT CHAPTER</p>
			<h1>Curiosity<br>starts <span class="accent-text">here.</span></h1>
			<p>Join in, take a quiz, and celebrate everything you already know.</p>
			<div class="aside-note"><span>✦</span> No pressure. Just a little progress.</div>
		</section>
		<section class="auth-card">
			<div class="card-heading"><span class="card-icon">✦</span><p class="eyebrow">LET’S GET YOU STARTED</p><h2>Create your account</h2><p class="muted">It takes less than a minute.</p></div>
			<% if ("exists".equals(error)) { %><div class="alert alert-error" role="alert">That email is already registered. Try signing in instead.</div><% } %>
			<% if ("failed".equals(error)) { %><div class="alert alert-error" role="alert">We couldn't create your account. Please try again.</div><% } %>
			<% if ("invalid".equals(error)) { %><div class="alert alert-error" role="alert">Please check your details and try again.</div><% } %>
			<form action="RegisterServlet" method="post" class="form-stack" onsubmit="return validateRegistration(this)">
				<label for="username">Your name</label>
				<input id="username" name="username" type="text" placeholder="e.g. Alex Morgan" autocomplete="name" minlength="2" maxlength="50" required>
				<label for="email">Email address</label>
				<input id="email" name="email" type="email" placeholder="you@example.com" autocomplete="email" maxlength="254" required>
				<label for="password">Password</label>
				<input id="password" name="password" type="password" placeholder="At least 8 characters" autocomplete="new-password" minlength="8" maxlength="72" required>
				<p class="field-hint">Use at least 8 characters.</p>
				<button class="button button-full" type="submit">Create my account <span aria-hidden="true">→</span></button>
			</form>
			<p class="auth-switch">Already have an account? <a href="login.jsp">Sign in</a></p>
		</section>
	</main>
	<footer class="auth-footer"><a href="index.jsp">← Back to home</a><span>Made for curious minds.</span></footer>
</body>
</html>
