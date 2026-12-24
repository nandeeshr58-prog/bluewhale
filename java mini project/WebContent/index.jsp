<%@ page contentType="text/html;charset=UTF-8" %>
<%
	if (session.getAttribute("userId") != null) {
		response.sendRedirect("dashboard.jsp");
		return;
	}
%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<meta name="description" content="A focused, friendly place to test your knowledge and track your quiz results.">
	<title>Quizzy — Learn something new</title>
	<link rel="stylesheet" href="css/style.css">
</head>
<body class="landing-page">
	<header class="site-header">
		<a class="brand" href="index.jsp"><span class="brand-mark">Q</span> quizzy</a>
		<nav class="header-actions" aria-label="Main navigation">
			<a class="nav-link" href="login.jsp">Sign in</a>
			<a class="button button-small" href="register.jsp">Get started <span aria-hidden="true">→</span></a>
		</nav>
	</header>
	<main class="hero">
		<div class="hero-copy">
			<p class="eyebrow"><span class="eyebrow-dot"></span> YOUR NEXT BRAIN BREAK</p>
			<h1>Make what you<br>know <span class="accent-text">count.</span></h1>
			<p class="hero-description">Quick, engaging quizzes that turn a few spare minutes into a little more knowledge.</p>
			<div class="hero-actions">
				<a class="button" href="register.jsp">Create your free account <span aria-hidden="true">→</span></a>
				<a class="text-link" href="login.jsp">I already have an account</a>
			</div>
			<div class="hero-proof"><span class="proof-stars" aria-hidden="true">★★★★★</span><span>Curiosity looks good on you.</span></div>
		</div>
		<div class="hero-art" aria-label="A preview of a quiz question">
			<div class="orbit orbit-one"></div><div class="orbit orbit-two"></div>
			<div class="float-chip chip-spark" aria-hidden="true">✦</div>
			<div class="float-chip chip-check" aria-hidden="true">✓</div>
			<div class="preview-card">
				<div class="preview-top"><span class="mini-label">QUICK QUIZ</span><span class="mini-progress">01 <span>/ 05</span></span></div>
				<div class="progress-track"><span></span></div>
				<p class="preview-question">Ready to put your<br>knowledge to the test?</p>
				<div class="preview-option selected"><span class="option-letter">A</span> Absolutely <span class="option-check">✓</span></div>
				<div class="preview-option"><span class="option-letter">B</span> Let’s do it</div>
				<div class="preview-option"><span class="option-letter">C</span> One more coffee</div>
				<div class="preview-button">You’ve got this <span>→</span></div>
			</div>
			<div class="art-caption"><span class="caption-icon">✦</span> A little challenge. A lot of fun.</div>
		</div>
	</main>
	<footer class="landing-footer"><span>Made for curious minds.</span><span>Learn a little. Every day.</span></footer>
</body>
</html>
