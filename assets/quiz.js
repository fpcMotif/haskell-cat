/* quiz.js — reusable retrieval-practice quiz for every lesson.
 *
 * Markup contract (no per-lesson JS needed):
 *   <div class="quiz" data-answer="1">
 *     <div class="q-num">Recall · 1</div>
 *     <p class="q-text">question…</p>
 *     <ul class="quiz-options">
 *       <li><button class="quiz-option">option A</button></li>   // index 0
 *       <li><button class="quiz-option">option B</button></li>   // index 1  (correct here)
 *     </ul>
 *     <div class="quiz-feedback" data-correct="Right — because…"
 *                                data-wrong="Not quite — …"></div>
 *   </div>
 *
 * Immediate feedback: clicking marks correct/incorrect, locks the question,
 * and reveals the explanation. Retrieval practice builds storage strength —
 * the point is the effortful recall, so we lock after one honest attempt.
 */
(function () {
  function initQuiz(quiz) {
    var answer = parseInt(quiz.getAttribute("data-answer"), 10);
    var options = quiz.querySelectorAll(".quiz-option");
    var feedback = quiz.querySelector(".quiz-feedback");

    options.forEach(function (btn, i) {
      btn.addEventListener("click", function () {
        if (quiz.dataset.done === "1") return;
        quiz.dataset.done = "1";

        options.forEach(function (b) { b.disabled = true; });
        btn.classList.add(i === answer ? "correct" : "incorrect");
        if (i !== answer) options[answer].classList.add("correct");

        if (feedback) {
          var ok = i === answer;
          var key = ok ? "data-correct" : "data-wrong";
          var msg = feedback.getAttribute(key) || "";
          feedback.innerHTML =
            '<strong>' + (ok ? "Correct." : "Not quite.") + '</strong> ' +
            '<span class="why">' + msg + "</span>";
          feedback.classList.add("show");
        }
      });
    });
  }

  function boot() {
    document.querySelectorAll(".quiz").forEach(initQuiz);
  }
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", boot);
  } else {
    boot();
  }
})();
