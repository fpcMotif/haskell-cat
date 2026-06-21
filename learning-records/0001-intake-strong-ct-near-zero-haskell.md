# Intake: comfortable with CT basics, near-zero Haskell/FP

Established at intake (2026-06-21). f reports being **comfortable with category-theory
basics** — objects, morphisms, functors, natural transformations are familiar and they
want to push toward Yoneda and adjunctions — but **near-zero in Haskell and FP execution**.

**Why it steers teaching:** the usual CTFP on-ramp spends its energy motivating "what is a
functor / a category" conceptually. For f that's wasted; the scarce resource is Haskell
*syntax and runnable fluency*, not abstraction. So lessons invert the normal weighting:
pitch the categorical concept high and fast (it's review), spend the working-memory budget
on the Haskell incarnation, and always land on the everyday-code payoff (TS/Effect, Rust)
since that's the #1 mission goal.

**Implication for ZPD:** safe to move quickly through the *conceptual* arc of Part 1
(categories → types/functions → products/coproducts → functors) while treating each as a
fresh *syntax* lesson. Don't gate on CT understanding; gate on Haskell reading fluency
demonstrated via the hands-on tasks. Watch for the one genuine conceptual gap their
profile predicts: Haskell-specific wrinkles (laziness/bottom in *Hask*, typeclass
machinery, `IO`) that have no clean categorical analogue.

See [[MISSION.md]]. First lesson delivered: composition/identity as Haskell notation.
