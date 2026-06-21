# Teaching Notes — preferences & working notes

## Learner profile (from intake 2026-06-21)
- **Goal priority:** all three of {sharper code, build in Haskell, deep CT}, but
  **sharper everyday code is #1**. Always land lessons in applied territory.
- **Haskell/FP:** self-reported near-zero. Teach syntax slowly, one construct per lesson.
  (Note: f uses Effect/TS, Rust, etc. in daily tooling, so picks up *concepts* fast —
  the gap is Haskell *execution/syntax*, not abstraction. Pitch concepts high, syntax low.)
- **Category theory:** comfortable with basics (objects, morphisms, functors, natural
  transformations). Do NOT belabor these. They want to push toward Yoneda, adjunctions.

## Teaching strategy (the spine)
For each idea: **(1) the categorical concept they already grasp → (2) its Haskell
incarnation, teaching the new syntax here → (3) the everyday-code bridge in TS/Effect or
Rust.** This exploits their asymmetry (strong CT, weak Haskell) and serves the #1 goal.

## Style preferences
- f writes in fast, abbreviated, typo-heavy shorthand. Low-friction structured choices
  (AskUserQuestion) work better than open-ended prompts. Don't nitpick typos.
- Lessons must be beautiful and printable (Tufte-ish). Reuse `assets/lesson.css`.
- Every lesson: a retrieval quiz (immediate feedback), one tiny hands-on task, a primary
  source link, and a reminder to ask me (the teacher) follow-ups.

## Resource handling
- CTFP is readable as `.tex` — quote/cite it directly, no PDF extraction needed.
- The Yukita PDF can be brought in via the `notebooklm` skill (audio overviews, quizzes)
  or the `pdf` skill (text/exercise extraction) when we want a second voice on a topic.
  Not yet set up; offer when a topic benefits. notebooklm-py / qmd are NOT installed.

## Curriculum progress (lesson files use sequential numbers; "Lesson N" labels are loose)
- 0001 — Composition & identity (the category, in Haskell notation). DELIVERED.
- 0002 — Functor / fmap (Yukita §1.4 + CTFP §1.7). DELIVERED.
- 0003 — Practice quiz: functors & natural transformations (7 Qs). DELIVERED.
- 0004 — Contravariant functors / contramap (Yukita §1.4 Moh + CTFP §1.8 Op). DELIVERED.
- 0005 — Natural transformations (Yukita §1.6 + CTFP §1.10). DELIVERED. **Closes Part 1.**
  Reviewed via `review-nt-lesson` workflow (2 pedagogy fixes applied: quiz-1 length parity,
  maybeToList forward-ref).
- 0006 — The Yoneda lemma (Yukita §7.3 + CTFP §2.5). DELIVERED — **opens Part 2.** Admitted
  fast-forward past representable functors (offered backfill). factory/unbox bijection + CPS.
  Reviewed via `review-yoneda-lesson` workflow.
- **Workflow review pattern:** each new lesson now gets a 3-agent adversarial pass
  (correctness via runghc / source-fidelity / pedagogy+quiz-parity). Quiz parity must be
  CHAR-equal, not just word-equal (caught in 0005 review).
- **Next candidates:** Co-Yoneda & Yoneda embedding; OR backfill representable functors
  (the skipped §2.4 / §7.2 prerequisite); OR Profunctors & dimap (still owed from 0004 teaser).
- **No mastery learning-record written yet** — coverage ≠ learning. Awaiting DEMONSTRATION
  (a returned quiz score, the Sink/contramap line, or the CPS `fromCPS` line) before recording a floor.

## Environment
- **Local Haskell toolchain present:** `runghc` at `/etc/profiles/per-user/martinfan/bin/runghc`
  (Nix). Verified Lesson 2's Tree functor runs locally → laws print `True`/`True`. Future
  lessons can offer `runghc file.hs` as the primary run path; play.haskell.org is the fallback.

## NotebookLM (wired up 2026-06-21)
- `notebooklm` CLI installed via **`uv tool install`** (NOT `uv pip --system`: that hit a
  perms wall + Python 3.9). Lives at `~/.local/bin/notebooklm`, v0.7.2, on a uv-managed 3.13.
- Yukita PDF → notebook `72491380-7566-4abd-b663-1847e1acf186`, indexed & queryable.
- **Auth gotchas (for next time):** the `[cookies]` extra is unusable — `rookiepy` fails to
  build on Py3.13/arm64. Headless Playwright capture of an existing Chrome session yields 0
  auth cookies (keychain can't unlock headless). f ultimately just did `notebooklm login`
  and signed in themselves — that's the reliable path; don't over-engineer cookie imports.
- Open offer: generate audio overview / hard quiz / flashcards / mind-map on request
  (one-liners in RESOURCES.md). Mind-map is useful for my own lesson sequencing.
