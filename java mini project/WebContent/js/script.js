function validateRegistration(form) {
	var password = form.elements.password.value;
	if (password.length < 8) {
		form.elements.password.setCustomValidity("Use at least 8 characters for your password.");
		form.elements.password.reportValidity();
		return false;
	}
	form.elements.password.setCustomValidity("");
	return true;
}

function updateQuizProgress() {
	var questions = document.querySelectorAll(".question-card");
	var answered = document.querySelectorAll(".question-card input[type=radio]:checked").length;
	var fill = document.getElementById("quizProgress");
	var label = document.getElementById("progressLabel");
	if (!fill || !label) return;
	fill.style.width = (questions.length ? answered * 100 / questions.length : 0) + "%";
	label.textContent = answered + " of " + questions.length + " answered";
}

document.addEventListener("change", function (event) {
	if (event.target.matches(".question-card input[type=radio]")) updateQuizProgress();
});

function confirmSubmit() {
	var questions = document.querySelectorAll(".question-card");
	var answered = document.querySelectorAll(".question-card input[type=radio]:checked").length;
	if (answered < questions.length) {
		return window.confirm("You have answered " + answered + " of " + questions.length + " questions. Submit anyway?");
	}
	return true;
}
