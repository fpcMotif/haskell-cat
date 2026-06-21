# Pedagogical pivot: Yukita PDF is now the teaching spine (CTFP complements)

Established 2026-06-21 at f's request. Lessons are now **driven by the Yukita PDF**
(*Category Theory Using Haskell*), queried live through NotebookLM (notebook
`72491380…`), with the **CTFP TeX source** (`src/content/`) used to complement and
cross-check. Each new lesson begins by *asking the book* what comes next and for its own
grounded Haskell, then cross-referencing the matching CTFP chapter.

**Why it matters:** the WHY in [[MISSION.md]] is unchanged (sharper everyday code via
Haskell × CT). Only the *resourcing* flipped — Yukita leads, CTFP supports. Future sessions
should open with a `notebooklm ask` against the Yukita notebook to pick the next concept
and pull its exact code, rather than defaulting to CTFP's ordering.

**Concrete effect on sequencing:** the book's progression put **Functor (§1.4)** as the
next unit after composition/identity — confirmed by querying the notebook — so Lesson 2 is
the Functor / `fmap`, not CTFP's §1.2 "Types & Functions". See [[0001-intake-strong-ct-near-zero-haskell]].
