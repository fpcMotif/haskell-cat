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
- **Gloss EVERY new infix operator inline, the first time it appears** (f is CT-strong but
  Haskell-syntax-weak, so a bare operator is a comprehension stall). Caught by the pedagogy
  reviewer twice: `<$>` in 0008, `>>=` in 0009. Pattern: a one-line `tok-c` comment under the
  code, e.g. `-- (>>=) is Maybe-monad bind: thread a Just forward, short-circuit on the first miss`.
  Pre-empt this when writing, don't wait for review.
- **NEVER ship code that doesn't run.** (f's explicit instruction, 2026-06-24, after the `???`
  placeholder in the 0009 task errored on play.haskell.org.) The old fill-in marker `???` is a
  TRAP: `?` is an operator char, so `Prism ??? Right` lexes as the infix expression `(???) Prism Right`
  → cryptic `Variable not in scope: (???)`. Fixed across 0004–0009: every task now contains the
  COMPLETE correct answer, framed "try it yourself first." If a blank is ever wanted again, use a
  **typed hole `_name`** (GHC prints `Found hole: _name :: <type>` — a helpful, self-documenting error),
  never `???`. And: when code is wrong/errors, STOP and explain it **line-by-line with the deep reason**,
  then drop to more basic Haskell at that point (grammar-teacher mode). See [[never-ship-broken-haskell]].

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
- 0007 — Lenses are natural transformations (CTFP §3.7 Store comonad + §2.6 Yoneda embedding;
  Yukita doesn't reach optics). DELIVERED. van Laarhoven `forall f. Functor f => (a->f a)->(s->f s)`;
  view via `Const`, over via `Identity`; `Lens s a ≅ (get,set)` via Yoneda; composes with `.`.
  Consolidates 0005 (NT) + 0006 (Yoneda); everyday bridge = optics (@effect/Optic, Redux, Immer, Rust).
  Reviewed via `review-lens-lesson` workflow. **Review caught a real CT error (fixed):** parametricity
  forces the get/set *bijection* + naturality, NOT the three lens *laws* — lawfulness is a separate
  condition on the get/set pair (constant getter inhabits the type but breaks get-set). Don't say "the
  type proves the laws for free." Requested focus was "all three [angles] but focus on Lenses=NTs".
- **Workflow review pattern:** each new lesson now gets a 3-agent adversarial pass
  (correctness via runghc / source-fidelity / pedagogy+quiz-parity). Quiz parity must be
  CHAR-equal, not just word-equal (caught in 0005 review).
- 0008 — Traversals = lenses with `Applicative` (Typeclassopedia + Control.Lens; local CTFP has NO
  Applicative/Traversable chapter — confirmed by grep). DELIVERED. Optic dial: `Functor`→Lens (1 target),
  `Applicative`→Traversal (0..n). `both`, `each=traverse`; `over` reused (Identity is Applicative);
  `view`→`toListOf` (`Const [a]`, the **list Monoid IS the many-ness**); composes with `.` (stronger
  constraint wins). Bridge = `iter_mut`/`@effect/Optic`/**validation applicative accumulates all errors**.
  Reviewed via `review-traversal-lesson` workflow (correctness clean; fixed: scoped "whole optics zoo"
  overclaim to the van-Laarhoven family since prisms/isos need profunctors, glossed `<$>` for the
  syntax-weak learner, added `preview`/`^?` note, dropped "byte-for-byte"). **Split decision:** delivered
  Traversals only (the Applicative half of the promised "Prisms & Traversals") to respect the lesson-size
  budget; Prisms deferred to 0009.
- 0009 — Prisms = the lens dualized (Control.Lens; dual of 0007; CTFP §1.8 Profunctors as the 0010 forward-ref).
  DELIVERED. Concrete `data Prism s a = Prism { match :: s -> Maybe a, build :: a -> s }` — reverse the lens's
  arrows (get→match adds Maybe; set→build drops the old s = a constructor). `preview`/`review`(run BACKWARDS,
  part→whole)/`over`; `_Just`/`_Left`/`_Right`; prisms compose via `composeP` (match in the Maybe monad, build by
  `.`) — but NOT with lenses via plain `.` (that needs the profunctor encoding → 0010). Prism laws = lens laws
  reversed. Bridge = safe downcast / `if let` / discriminated-union guard / parse-don't-validate. Reviewed via
  `review-prism-lesson` workflow: **correctness + fidelity both shipped clean**; one pedagogy fix (gloss `>>=`)
  + nits (Maybe-vs-Either aside, `case…of` gloss, feedback parity). Overclaim-regression guard PASSED this time.
- 0010 — Profunctor optics (CTFP §1.8 Profunctors, local; Pickering/Gibbons/Wu 2017 + Kmett lens). DELIVERED.
  **Closes the optics arc / a big chunk of Part 2.** Every optic = `forall p. C p => p a b -> p s t`; constraint
  picks the optic (Profunctor=Iso, Strong/`first'`=Lens/product, Choice/`right'`=Prism/sum); `dimap`=adapt both
  ends (pays the 0004 teaser); compose with plain `.`, constraints UNION → lens·prism works; `over o f = o f` at
  `p=(->)`. Runnable program defines its own classes + `(->)` instances (play.haskell.org has no profunctors pkg);
  compiles with ONLY `RankNTypes` (the Setter trick needs no ImpredicativeTypes). Reviewed via
  `review-profunctor-lesson`: **correctness + fidelity both shipped clean**; fixes = (1) rigor: `Traversing`
  EXTENDS Strong+Choice via `wander` (NOT their conjunction); **lens·prism = AFFINE traversal (≤1 focus), not a
  full Traversal** — had conflated them; (2) Q1 quiz length-tell rebalanced; (3) glossed `forall`/RankNTypes,
  noted the monomorphic `Lens s a` vs `s t a b` simplification.
- **Optics arc complete:** 0007 Lens · 0008 Traversal · 0009 Prism · 0010 Profunctor unification. f demonstrated
  0009 on play.haskell.org (the `_Right` fix) → **first optics mastery floor recorded** (build/run a prism,
  preview/review/over, composition). Still owed: returned task lines for 0007/0008/0010.
- 0011 — Monads, categorically (CTFP §3.6, local; §3.4/§3.5 background). DELIVERED. **Opens Part 3 / monads.**
  Monad = endofunctor `T` + two NTs: η=`return` (Id⇒T), μ=`join` (T∘T⇒T); `>>=` DERIVED (`m >>= f = join (fmap f m)`,
  `join m = m >>= id`); laws = monoid laws (assoc `join.join==join.fmap join`, unit `join.return==join.fmap return==id`);
  "monoid in [C,C]" = tensor is functor composition ∘ (strictly monoidal), unit is Id. Leans hard on 0005 (NTs).
  Bridge = Array.flat/Promise-collapse = join; flatMap = join∘fmap; Kleisli `>=>`. Reviewed via `review-monad-lesson`:
  **correctness + fidelity shipped clean**; pedagogy fixes = split `&&` line into two prints (the THIRD recurrence
  of the unglossed-operator defect after `<$>`/0008, `>>=`/0009 — the [[never-ship-broken-haskell]] / gloss-operators
  rule keeps biting; PRE-EMPT it), glossed `>=>` operationally, + nits (Kleisli has 3 laws not 1; "polymorphic⇒NT"
  leans on 0005; strict-monoidal note; Q1 length). f wanted all three CT topics "one by one," monads FIRST.
- 0012 — Adjunctions (CTFP §3.2, local; §3.3 free/forgetful). DELIVERED. `F ⊣ G` = natural hom-set bijection
  `Hom(F a,b) ≅ Hom(a,G b)`; **currying IS the adjunction** `(× b) ⊣ (b →)` (= §3.2's exponential adjunction
  `(× a) ⊣ (-)^a`, eval=counit); unit η:Id⇒G∘F (=return), counit ε:F∘G⇒Id (=extract/eval). **Payoff (ties 0011):**
  CTFP "every pair of adjoint functors defines a monad and a comonad" — `G∘F a = s -> (a,s)` = **State** (return =
  the unit), `F∘G` = **Store** comonad (the 0007 lens engine). Bridge: curry/uncurry, eval=counit, []=free monoid,
  every monad factors through an adjunction (Kleisli/EM). Reviewed via `review-adjunction-lesson`: **ALL THREE
  reviewers shipped clean** (cleanest yet) — only nits applied (flip≠the bijection; note §3.2's exponential framing;
  Q3 feedback pad). **Pre-glossing `⊣`/`≅` worked → pedagogy found NO unglossed-operator defect for the first time
  in several lessons.** Picked by f over representable functors.
- 0013 — **INTERLUDE · Haskell syntax clinic** (operators vs identifiers, prefix/infix, constructors-are-functions,
  typed holes; + brief precedence). NOT CT — f explicitly asked to "drill more of this syntax-level Haskell" after
  the `???` incident. Grounded in the Haskell 2010 Report §2 + GHC typed holes (no CTFP). Explains the `???` lexing
  story (symbol chars → operator → infix parse). Teaches typed holes (`_` → "Found hole: _ :: T") as the RIGHT way
  to leave a blank vs `???`/`undefined`. 5-question quiz (drill), 7-line runnable predict-the-output program +
  marked non-compiling hole drill. Reviewed via `review-syntax-clinic`: fidelity+pedagogy shipped; correctness
  caught **one real bug — `map (,0) xs` is a TupleSections section, not plain partial application** (a wrong syntax
  fact in a syntax lesson!) → fixed to `map ((,) 0) xs`. Lesson: even "simple" syntax content needs the review pass.
- **Resource:** complements [reference/haskell-notation.html](reference/haskell-notation.html) (the 0001 `::`/`.`/`id`
  card); 0013 is its sequel for application/operators/holes.
- **Next (last of f's three CT topics):** representable functors — `F a ≅ (r -> a)`; backfills §2.4/§7.2 skipped
  before Yoneda (0006); CTFP §3.2 noted the right adjoint must be Representable, so 0012 sets it up. Teased at end
  of 0012 and 0013. Await f's "next".
- **No mastery learning-record written yet** — coverage ≠ learning. Awaiting DEMONSTRATION
  (a returned quiz score, the Sink/contramap line, or the CPS `fromCPS` line) before recording a floor.

## Environment
- **⚠️ Machine-dependent — verify per session.** The Nix box (`martinfan`) had `runghc` at
  `/etc/profiles/per-user/martinfan/bin/runghc`; Lesson 2's Tree functor ran there (laws `True`/`True`).
  **BUT the current Windows box (`fenchem`, `C:\Users\fenchem`) has NO Haskell toolchain** — no
  `ghc`/`runghc`/`ghci`/`cabal`/`stack` on PATH or in any ghcup/Program Files/AppData location
  (confirmed 2026-06-24). So on this machine: lessons can't be `runghc`-verified locally, the per-lesson
  review workflow type-checks by **rigorous reasoning** instead, and the run path offered to f is
  **play.haskell.org** (not runghc). Re-`which runghc` at session start before promising a local run.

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
