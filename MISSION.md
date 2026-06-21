# Mission: Haskell through Category Theory (and back)

## Why
To **write sharper everyday code** by wielding categorical structure — composition,
functors, monoids, monads, algebras — deliberately in the languages f actually ships
in (TypeScript/Effect, Rust), using Haskell as the lab bench where each abstraction
becomes literally runnable. Learning Haskell and deepening category theory are the
two means; better code is the end. Genuine fluency in both is a welcome bonus.

## Success looks like
- Read and write idiomatic Haskell for the core abstractions (Functor, Monoid,
  Applicative, Monad, F-algebras) without friction.
- Look at a piece of TS/Effect or Rust code and name the categorical structure in it
  ("this is a functor map", "this fold is an F-algebra", "this is a Kleisli arrow") —
  and use that to simplify it.
- Explain Yoneda, adjunctions, and monads-categorically well enough to teach them,
  grounded in code rather than only diagrams.

## Constraints
- Near-zero Haskell and FP execution experience — syntax must be taught carefully and
  incrementally. Working memory is the budget; lessons stay small.
- Comfortable with category-theory *basics* already — do not re-explain objects,
  morphisms, functors, natural transformations from scratch. Build on them.
- Primary text is local and readable: *Category Theory for Programmers* (Milewski),
  LaTeX source in `src/content/`. Secondary: *Category Theory Using Haskell* (Yukita)
  PDF, loadable via the notebooklm/pdf tooling when its perspective is wanted.
- Highest priority = everyday-code payoff. Every lesson cashes out in TS/Effect or Rust.

## Out of scope (for now)
- Heavy Haskell tooling/ecosystem (Cabal/Stack project setup, deployment) — defer until
  basic fluency exists.
- The most advanced CTFP chapters (enriched categories, topoi, Lawvere theories,
  Kan extensions) until the Part 1–2 foundation is runnable from memory.
