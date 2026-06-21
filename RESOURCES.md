# Haskell × Category Theory Resources

## Knowledge

> **Teaching spine (since 2026-06-21):** lessons are now driven by the **Yukita PDF via
> NotebookLM** — ask the notebook what's next, pull its grounded Haskell — with **CTFP (TeX)
> as the complement**. See [[learning-records/0002-pivot-to-yukita-primary]].

- **[Book: _Category Theory for Programmers_ — Bartosz Milewski](https://bartoszmilewski.com/2014/10/28/category-theory-for-programmers-the-preface/)**
  *Local copy:* full LaTeX source in [`src/content/`](src/content/) (chapters 1.1–3.15),
  with Haskell/Scala/OCaml/Reason code for every snippet. **This is the primary text.**
  Directly readable — quote and cite it by chapter. Use for: everything in Parts 1–3.
- **[Video: Milewski's Category Theory lecture series (YouTube)](https://www.youtube.com/playlist?list=PLbgaMIhjbmEnaH_LTkxLI7FMa2HsnawM_)**
  The author teaching the book live. Use for: a second pass on a chapter you found hard;
  great for adjunctions, Yoneda, monads-categorically.
- **[Book: _Category Theory Using Haskell_ — Shuichi Yukita](Category%20Theory%20Using%20Haskell%20(Shuichi%20Yukita).pdf)**
  *Local PDF in repo root (85 pp).* A more textbook-style, exercise-heavy treatment tying
  CT to Haskell. Use for: extra worked exercises and a second voice when a CTFP chapter is
  terse.
  **✅ Now wired into NotebookLM** — notebook `72491380-7566-4abd-b663-1847e1acf186`
  ("Category Theory Using Haskell (Yukita)"), source indexed & queryable. Auth is saved at
  `~/.notebooklm/profiles/default/`. Quick commands (CLI on PATH at `~/.local/bin`):
  ```bash
  notebooklm use 72491380                       # activate this notebook
  notebooklm ask "how does the book define fmap for Tree?"
  notebooklm generate audio "deep dive on functors" --wait   # podcast for commutes
  notebooklm generate quiz --difficulty hard --wait
  notebooklm generate flashcards --wait
  notebooklm generate mind-map --wait           # book structure → lesson planning
  ```
  Generated so far: [study guide](notebooklm/yukita-study-guide.md) (CT concept → Haskell
  incarnation → chapter ref), tuned to the mission.
- **[Reference: Typeclassopedia (HaskellWiki)](https://wiki.haskell.org/Typeclassopedia)**
  The canonical map of Haskell's Functor→Applicative→Monad→Traversable hierarchy.
  Use for: precise laws and method signatures when writing the Haskell incarnation.
- **[Tool: Haskell Playground (play.haskell.org)](https://play.haskell.org/)**
  Browser GHC — no install needed. Use for: running every lesson's code immediately.

## Wisdom (Communities)

- **[r/haskell](https://reddit.com/r/haskell)** — high-signal, friendly to beginners
  asking "why does this typecheck?". Use for: stuck-on-syntax and idiom questions.
- **[Functional Programming Discord / Haskell channel](https://discord.gg/haskell)** —
  real-time help. Use for: quick "is this the categorical way to write it?" checks.
- **[r/CategoryTheory](https://reddit.com/r/CategoryTheory)** — for the math side when a
  concept (adjunction, Yoneda) needs a non-programming framing.

## Gaps
- No vetted resource yet specifically bridging **CT structure ⇄ TS/Effect** (the #1-goal
  bridge). For now I synthesize these bridges in-lesson from the Effect docs + CTFP.
  Flag if a high-quality source surfaces (e.g. an Effect-internals write-up on its
  Functor/Monad instances).
