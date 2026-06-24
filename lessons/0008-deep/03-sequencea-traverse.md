# `sequenceA` / `traverse` — the categorical Fubini

> **One sentence.** `sequenceA :: t (f a) → f (t a)` is a *layer swap*: it commutes a **shape** functor `t` past an **effect** functor `f`, in a way that is natural in the payload `a` (parametricity), lax‑monoidal in the effect `f` (the `Applicative` structure), and — read correctly — *one* coherent natural transformation `t ∘ (−) ⇒ (−) ∘ t` indexed by applicative functors. It is the type‑level avatar of Fubini's theorem.

You have met natural transformations as `forall a. F a -> G a` (Lesson 0005), Yoneda as the collapse of `forall b. (a->b) -> f b ≅ f a` (0006), lenses as a natural transformation *one level up*, natural in a functor `f` (0007), and the `Functor → Applicative` dial that turns a lens into a traversal (0008). `sequenceA` sits at the same altitude as the lens but points the other way: it is a transformation between two *composite* functors, and — like Fubini's theorem for integrals or linearity of expectation for sums — its entire content is **commuting the order of two layers**.

This lesson does *not* settle for the element‑chase you'd write for `[Maybe a]`. We lift that chase to the general statement, in Arnold's spirit: never accept the swap as a slogan — point at the concrete arrow, name the two categories it lives between, chase one element, give one *general* proof, and find the exact place where the convenient iso degrades to a one‑way ⇒.

---

### (i) The picture

```haskell
sequenceA :: (Traversable t, Applicative f) => t (f a) -> f (t a)
traverse  :: (Traversable t, Applicative f) => (a -> f b) -> t a -> f (t b)
-- sequenceA = traverse id ;  traverse g = sequenceA . fmap g
```

A `t`‑shaped container of `f`‑effects — `[IO a]`, `Tree (Maybe a)`, `Vector (Validation e a)` — becomes one `f`‑effect producing a `t`‑shaped container — `IO [a]`, `Maybe (Tree a)`, `Validation e (Vector a)`. Run all the effects in the order the container fixes; collect the results back into the same shape. *A box of effects becomes one effect returning a box.*

Hold the central caution before any diagram. `sequenceA` is in general a natural transformation, a one‑way `⇒`, **not** a natural isomorphism. The two layers do not commute as objects (`t ∘ f ≇ f ∘ t`); there is only a canonical, choice‑free *arrow* one way, and the existence of an inverse is a separate and usually false claim. The whole discipline of this lesson lives in that gap.

The same motif — *swap two independent layers, accumulating along the way* — is one theorem in many costumes: Fubini's `∫∫ = ∫∫`, linearity of expectation `E[∑Xᵢ] = ∑E[Xᵢ]`, matrix transpose, the valid quantifier exchange `∃∀ ⊢ ∀∃`. We will earn each of these as an instance, not assert them as analogies.

---

### (ii) The precise mathematics

#### II.0 The two players, and the variance of everything

Work in **Hask** (objects: Haskell types; morphisms: total functions; we reason up to parametricity, ignoring ⊥). Two functors:

- a **traversable shape** `t : Hask → Hask`, a *covariant* endofunctor that is moreover `Traversable` (laws in II.4);
- an **applicative effect** `f : Hask → Hask`, a *covariant* endofunctor equipped with lax monoidal structure `(pure, (<*>))`, i.e. a lax monoidal functor `(Hask, ×, ()) → (Hask, ×, ())`.

Set `P a = t (f a)` and `Q a = f (t a)`. Both `P` and `Q` are **covariant endofunctors** `Hask → Hask`:
`fmap_P = fmap_t . fmap (fmap_f)`, `fmap_Q = fmap_f . fmap_t` (composites of covariant functors are covariant). **No contravariant leg, no pullback, no dual appears anywhere in this room** — a deliberate contrast to the contravariant neighbours of Lesson 0004 (`Op`, `Predicate`) and a contrast to the curvature/spectral‑sequence neighbours below, where the obstruction *is* a named invariant. Watch this carefully: the asymmetry that breaks the iso is **not** a variance flip; it is purely that effects can *multiply or annihilate shape*.

There are **two genuinely different naturality statements**, and the House Rules demand we keep them apart, because they live in different categories and are bought by different theorems.

#### II.1 Naturality #1 — in the payload `a` (free, from `forall a`)

Fix `t` and `f`. Then `sequenceA_{t,f} : P ⇒ Q` is a natural transformation between two *covariant* endofunctors of `a` in the functor category `[Hask, Hask]`:

$$ \mathsf{seq} : (t \circ f) \;\Rightarrow\; (f \circ t). $$

The naturality square, for any `h :: a → b`:

$$
\begin{array}{ccc}
t(f\,a) & \xrightarrow{\ \mathsf{seq}\ } & f(t\,a)\\
{\scriptstyle t(f\,h)}\big\downarrow & & \big\downarrow{\scriptstyle f(t\,h)}\\
t(f\,b) & \xrightarrow{\ \mathsf{seq}\ } & f(t\,b)
\end{array}
\qquad\Longleftrightarrow\qquad
\mathsf{fmap}_f(\mathsf{fmap}_t\,h)\circ\mathsf{seq} \;=\; \mathsf{seq}\circ \mathsf{fmap}_t(\mathsf{fmap}_f\,h).
$$

**This square is handed to you for free by parametricity over `a`** (Reynolds / Wadler, *Theorems for Free!*; Yukita §1.6, Def 1.9, the naturality square Fig 1.15): the polymorphic type `forall a. t (f a) -> f (t a)` *is* the data of a natural transformation, no proof of the square needed. The slogan from Lesson 0008 holds — *parametricity is naturality* — **but only this one square.**

> **House‑rule boundary (do not over‑claim).** The free theorem gives you *only* this square. It does **not** give you that `seq` respects the `Traversable`/`Applicative` laws; does **not** give uniqueness; does **not** give the iso; does **not** give a monad‑morphism property. Those are separate obligations, discharged in II.3–II.5 by induction, not by the `forall`.

#### II.2 Naturality #2 — in the effect `f` (constrained, over applicative morphisms only)

This is the deeper and more‑often‑missed naturality, and it is *constrained* polymorphism. `Traversable`'s real type quantifies the effect:

```haskell
traverse :: forall f. Applicative f => (a -> f b) -> t a -> f (t b)
```

The `forall f. Applicative f =>` is polymorphism over the **category of applicative functors and applicative morphisms**, *not* over all natural transformations. An **applicative morphism** `φ : f ⇒ g` is a natural transformation that preserves the lax monoidal structure:

$$ \varphi(\mathsf{pure}\,x) = \mathsf{pure}\,x, \qquad \varphi(u \mathbin{\langle*\rangle} v) = \varphi\,u \mathbin{\langle*\rangle} \varphi\,v. $$

The Traversable **naturality law** demands that `traverse` commute with every such `φ`:

$$ \varphi \circ \mathsf{traverse}\;g \;=\; \mathsf{traverse}\,(\varphi\circ g), \qquad\text{equivalently}\qquad \varphi \circ \mathsf{seq}_f \;=\; \mathsf{seq}_g \circ \mathsf{fmap}_t\,\varphi. \tag{$\star$}$$

$$
\begin{array}{ccc}
t(f\,a) & \xrightarrow{\ \mathsf{seq}_f\ } & f(t\,a)\\
{\scriptstyle \mathsf{fmap}_t\,\varphi}\big\downarrow & & \big\downarrow{\scriptstyle \varphi}\\
t(g\,a) & \xrightarrow{\ \mathsf{seq}_g\ } & g(t\,a)
\end{array}
$$

> **House‑rule boundary (constrained polymorphism).** `forall f. Applicative f => …` hands you a free theorem **quantified over applicative homomorphisms only**. `(⋆)` is *false* for a general natural transformation `f ⇒ g` that fails to preserve `pure`/`<*>` (counterexample in II.7). And — sharper still — the *shape* of `(⋆)` is what parametricity gives; the *hypothesis* "`φ` is an applicative morphism" is an assumption you supply, and the law's holding for a **user‑written** `Traversable` instance is *not* free either — it is the Traversable axiom, proved by induction (II.3).

So `sequenceA` is best read not as one arrow but as a **single transformation natural in two arguments**: a family indexed by `(a, f)`, natural in `a` over all of `Hask`, and natural in `f` over the *sub*category of applicatives and their morphisms.

#### II.3 A general proof of `(⋆)` (not one element) — the representation theorem

We prove the substantive naturality, *uniformly in `t`*, via the **representation theorem for traversables** (Jaskelioff–Rypáček, *An Investigation of the Laws of Traversals*, MSFP 2012; Gibbons–Oliveira, *The Essence of the Iterator Pattern*, 2009).

> **Traversable ≅ finitary container.** A lawful `Traversable t` is naturally isomorphic to a dependent sum of "shape with `n` numbered holes":
> $$ t\,a \;\cong\; \textstyle\sum_{s : S}\; (\,\mathsf{Pos}(s) \to a\,) \;=\; \int^{n}\; t_n \times a^{n}, $$
> where `S` is a set of shapes, `Pos(s)` the (finite) position set of shape `s` — equivalently a coproduct of representables `(Fin n →)` weighted by the shapes of size `n`. Concretely: every `t a` is **a shape plus an ordered list of its elements**; `toList :: t a -> [a]` *plus the shape* is a complete invariant.

Given this, every lawful traversal **is** the canonical one: `traverse g` decomposes `t a` into `(shape, [a₁,…,aₙ])`, applies `g` pointwise to get `[f b]`, folds them with the applicative into `f [b]`, then re‑glues the shape:

$$ \mathsf{traverse}\,g \;=\; \mathsf{fmap}\,(\text{reassemble shape})\;\circ\; \underbrace{(\,g\,a_1 \mathbin{\langle*\rangle}\!\cdots\!\mathbin{\langle*\rangle} g\,a_n\,)}_{\text{a fixed finite }\langle*\rangle\text{-product}}. $$

Now `(⋆)` follows by **structural induction on the position list** — *this is the separate proof the House Rules insist on; parametricity does not hand it to you.*

- **Base `n = 0`:** `traverse g shape₀ = pure (reassemble shape₀)`, and `φ (pure x) = pure x` (applicative‑morphism law) — both legs equal `pure (reassemble shape₀)`.
- **Step:** a product `g a₁ <*> rest`. Then
$$
\varphi(\,g\,a_1 \mathbin{\langle*\rangle} \mathrm{rest}\,)
\overset{\text{morphism}}{=} \varphi(g\,a_1) \mathbin{\langle*\rangle} \varphi(\mathrm{rest})
\overset{\text{IH}}{=} (\varphi\circ g)\,a_1 \mathbin{\langle*\rangle} \mathsf{traverse}'(\varphi\circ g),
$$
and `fmap (reassemble)` commutes through `φ` by ordinary naturality of `φ` in `a`. ∎

What powered it: only **two** facts about `f` — `φ` preserves `pure` (base) and `<*>` (step). That is the *whole* content of "applicative morphism," and that is exactly why `(⋆)` is quantified over those maps and no others. The container representation reduced *any* lawful traversal to a finite `<*>`‑fold, which is where the proof lives — hence the proof is general over **all** lawful `t`, not just lists or `Maybe`.

#### II.4 The three Traversable laws (the coherence of the middle row)

1. **Naturality (in `f`)** — law `(⋆)` of II.2/II.3: `φ . traverse g = traverse (φ . g)` for applicative morphisms `φ`.
2. **Identity** — `traverse Identity = Identity` (traversing with the identity applicative does nothing; pins down that `t` neither drops nor duplicates elements). This is the `f = Identity` corner where the swap is the *identity*.
3. **Composition** — `traverse (Compose . fmap g . h) = Compose . fmap (traverse g) . traverse h`, i.e. traversal respects the **composition of applicatives** (`Data.Functor.Compose`). This is the *associativity/Fubini* coherence: nesting two effects and swapping them in either order agrees.

Laws 2–3 say "`traverse` is a monoidal‑functor homomorphism from the applicative `f` into the endofunctor category." Together with II.3's representation theorem they force `t`'s element‑order to be a genuine invariant.

#### II.5 Why this is the *applicative*‑distributive shape, NOT a monad‑over‑monad law

The layer‑swap `t (f a) → f (t a)` is morally a **distributive law** of `t` over `f`. But there is a precise hierarchy, and conflating the levels is the classic error:

| Shape | Data | Coherence required | Example |
|---|---|---|---|
| **Functor–functor distributive law** | `λ : t∘f ⇒ f∘t` (a nat. transf. in `a`) | none beyond naturality | any `sequenceA` instance, as in II.1 |
| **Applicative‑distributive (traversal)** | `λ` natural in `a`, **+** law `(⋆)` in `f`, **+** `t`‑identity & `t`‑composition laws | lax‑monoidal coherence on the `f` side; container shape on the `t` side | the *actual* `Traversable` class |
| **Beck monad‑over‑monad distributive law** | `λ : T∘S ⇒ S∘T` with **four** pentagon/unit axioms relating *both* `μ,η` of `T` and `S` | full monad coherence on **both** sides | composing monads into a monad (`StateT`, etc.) |

`Traversable` sits in the **middle row**. It demands monoidal (`Applicative`) structure on `f` but **only functorial** structure on `t` — `t` is *not* required to be a monad, or even pointed. That asymmetry is exactly why traversal is weaker than a Beck law: a Beck law `T∘S ⇒ S∘T` must intertwine *both* multiplications `μ_T, μ_S` and *both* units; traversal intertwines only `f`'s lax monoid (`pure`,`<*>`) against `t`'s *shape*, with no `t`‑multiplication in sight. Consequences:

- **You cannot in general get a monad from `traverse`.** `sequenceA` for two *monads* `t, f` is not a Beck law and does not equip `f ∘ t` with a lawful `join` honouring both. `[Maybe a] → Maybe [a]` does **not** make `Maybe ∘ []` a monad.
- **What you *do* get** is that `f ∘ t` is again `Applicative` whenever `f` is and `t` is traversable+applicative — the lax‑monoidal layer composes. That is the honest, weaker closure property.

Why `Applicative` and not `Monad` is the *exact* strength: traversal must visit each position **exactly once, in a fixed order, recombining independent results** — precisely lax‑monoidal power, and no more. Bind power would let a later effect *choose whether to run* an earlier one, peeking at shape, which would break `(⋆)` (a monad morphism is strictly stronger than an applicative morphism). This is why `sequenceA :: [f a] -> f [a]` works for *accumulating* applicatives like `Validation e` (your 0008 bridge: gather **all** errors) and not only for short‑circuiting monads. Fubini needs the two integrals to be *independent*; it does not need one to abort the other.

#### II.6 The sharpest correct statement: arrow vs. iso

> `sequenceA` is **always** a natural transformation `t∘f ⇒ f∘t` (natural in `a`, and natural in `f` over applicative morphisms). It is a **natural iso** iff the effect does not deform the shape — equivalently iff swapping back recovers the original `t`‑shape. **Annihilating / branching applicatives (`Maybe`, `[]`, `Either e`, `Const m`) obstruct the iso by collapsing or multiplying shape.**

**Where it *is* an iso** — the precise boundary:

- `f = Identity`: `sequenceA : t (Identity a) ≅ Identity (t a)`, trivially (Traversable law 2).
- `t = Identity`: trivially.
- `t` a **representable / `Distributive` functor** with a *fixed* position set — `t a ≅ (r -> a)` for some fixed `r` (e.g. `data Pair a = Pair a a`, any `Vec n`, the Reader `(e ->)`). Then the dual `distribute :: f (t a) -> t (f a)` exists and inverts `sequenceA`, because the shape `r` is known *in advance* and never depends on the effect. `Distributive` functors are **exactly** the representable ones — this is the sharp criterion. (Backfill note: representable functors were the §2.4/§7.2 skip flagged in NOTES; this is where they pay off.)

**Where it is only `⇒`** — the obstruction, made of values:

```
[Just 1, Nothing, Just 3]  --sequenceA-->  Nothing       -- f = Maybe, t = []
```

`sequenceA` collapses the list the instant one `Nothing` appears. `sequenceA [Just 1, Nothing] = Nothing = sequenceA [Nothing]`: **two distinct inputs, one output ⇒ not injective ⇒ no left inverse ⇒ not iso.** The output `Nothing :: Maybe [a]` has *thrown away the length* — there is no `distribute :: Maybe [a] -> [Maybe a]` that can decide *how many* slots to emit, because the cardinality lived inside the discarded list. The list functor is **not representable** (no fixed position set), so no inverse exists. For `f = []` the dual failure is multiplication: `sequence [[1,2],[3]] = [[1,3],[2,3]]` — the Cartesian product, 2 inner lists become a 4‑tuple of pairs — again no left inverse. **The arrow is one‑way precisely because non‑representable shapes lose (or multiply) cardinality information under a failing/branching effect.**

#### II.7 The honest element‑chases (the discharges)

**Chase A — Naturality #1 commutes** (`t = []`, `f = Maybe`, `h = (+1)`, on `xs = [Just 1, Just 2]`):

Down‑then‑right (`seq ∘ fmap_[](fmap_Maybe h)`):
```
[Just 1, Just 2] --fmap(fmap(+1))--> [Just 2, Just 3] --sequenceA--> Just [2,3]
```
Right‑then‑down (`fmap_Maybe(fmap_[] h) ∘ seq`):
```
[Just 1, Just 2] --sequenceA--> Just [1,2] --fmap(fmap(+1))--> Just [2,3]
```
Both `Just [2,3]`. Square commutes. ✓ The chase used *only* functor/applicative laws plus the `foldr` definition of `sequenceA = foldr (\x acc -> (:) <$> x <*> acc) (pure [])` — **no Traversable law** — confirming this square is free, while the *identity* law `sequenceA . map Identity = id` needs induction on the list.

**Chase B — Naturality #2 for an applicative morphism** (`φ = maybeToList :: Maybe ⇒ []`, by induction on the list). `maybeToList (pure x) = [x] = pure x` ✓ and `maybeToList (u <*> v) = maybeToList u <*> maybeToList v` ✓ (both empty unless both `Just`), so it *is* an applicative morphism. Then:
- `[]`: `φ (sequenceA []) = φ (pure []) = [[]] `… more carefully `φ (Just []) = [[]]`? No: `φ (pure [])` with `pure = Just`, so `φ (Just []) = [ [] ] = pure []` in `[]`. And `sequenceA (fmap φ []) = sequenceA [] = pure [] = [[]]`. Equal. ✓
- `x:xs`: `φ ((:) <$> x <*> sequenceA xs) = (:) <$> φ x <*> φ (sequenceA xs) = (:) <$> φ x <*> sequenceA (fmap φ xs)` [IH] `= sequenceA (φ x : fmap φ xs) = sequenceA (fmap φ (x:xs))`. ✓
The two facts used — `φ pure = pure`, `φ (a <*> b) = φ a <*> φ b` — are *exactly* the applicative‑morphism laws; drop either and the chase breaks.

**Chase C — a value‑level witness that `(⋆)` FAILS for a non‑morphism.** (The House‑rule sharpening: the *prose* claim "`(⋆)` fails for non‑morphisms" is true, but a careless witness can pass coincidentally. `bad = const []` is such a coincidental pass — both `bad (traverse (Just) xs)` and `traverse (const []) xs` give `[]` for nonempty `xs`, so it proves nothing.) A **genuine** witness needs a `φ` that **fails `pure`‑preservation** on a shape where `pure` actually appears. Take

```haskell
dup :: Maybe a -> [a]
dup Nothing  = []
dup (Just x) = [x, x]      -- duplicates; fails pure-preservation
```
`dup` is **not** an applicative morphism because it **fails the `pure` law**: `dup (pure x) = dup (Just x) = [x,x] ≠ [x] = pure x`. (It also fails the `<*>` law — e.g. `dup (Just f <*> Just x) = [f x, f x]` has length 2 while `dup (Just f) <*> dup (Just x) = [f,f] <*> [x,x]` has length 4 in the list applicative — but we do **not** need that; failing `pure` alone disqualifies it.) Now traverse the *empty* container, where `pure` is the only thing that runs and the `pure`‑failure is therefore isolated cleanly: with `g = Just`,
```
dup (traverse g [])          = dup (Just []) = [[], []]      -- length 2, = dup (pure [])
traverse (dup . g) []        = traverse (\_ -> [..]) []
                             = pure []  in the [] applicative = [[]]  -- length 1
```
`[[], []] ≠ [[]]`. So `(⋆)` is genuinely violated, and the empty‑container witness is **sharp** precisely because it isolates the `pure`‑failure (no `<*>` ever fires on the empty container). ∎ (Chase C is exactly why the *constraint* to morphisms in II.2 is load‑bearing and not decorative.)

**Chase D — accumulate in lockstep** (`t = []`, `f = Writer (Sum Int)`, the Fubini reading). `tick x = writer (x, Sum 1)`; `α = fst . runWriter` forgets the log and *is* an applicative morphism into `Identity`‑strength (`α (pure x) = x`, `α (u <*> v) = α u (α v)`). Because `α` collapses the effect to `Identity`‑strength, traversing with `α . tick :: Int -> Int` is just the *plain map* `map (α . tick)`; that is the honest, well‑typed statement of the square. So `α (traverse tick [10,20]) = fst ([10,20], Sum 2) = [10,20]` and the matching side is `map (α . tick) [10,20] = [10,20]`. Equal — the count was accumulated *in lockstep with* the rebuild, exactly what naturality‑in‑`f` certifies, exactly what Fubini certifies when you push a measure through. (If you prefer to keep both sides inside an applicative, wrap the map: `α (traverse tick xs) = runIdentity (traverse (Identity . α . tick) xs)`.) Swap `f` to `Maybe` with `tick' x = if x > 15 then Nothing else Just x`: now `traverse tick' [10,20] = Nothing`, the length is gone — the square still commutes, but now it witnesses the *failure* of invertibility, not its success. Same square, opposite lesson.

---

### (iii) The complete Haskell module

The consolidated module is in `haskellModule`. It is **type‑correct by reasoning** (this Windows box has no Haskell toolchain — see NOTES.md; the run path is play.haskell.org). It contains: a hand‑rolled `Tree` `Traversable` so every law is in view; the list instance spelled out for the chases; both naturalities as QuickCheck properties; the *corrected* non‑morphism witness (`dup`, Chase C) that genuinely fails `(⋆)` by failing `pure`‑preservation; the identity/composition laws; the `Const`/`Foldable`‑shadow collapse; the `Identity` iso corner and the `Maybe` non‑injectivity obstruction; and a `lawless` inhabitant (`badTraverse = … . reverse`) that typechecks and satisfies Naturality #1 yet **breaks** the identity law — witnessed by a concrete non‑palindrome unit check, the parametricity boundary made executable.

---

### (iv) Software‑engineering case study — "validate‑then‑batch = batch‑then‑validate"

**Domain: an order‑ingestion service validating a batch of line‑items.**

- `t = []` — a batch of N raw line‑items (or `Map SKU` if keyed).
- `f = Validation [Err]` — the **accumulating** applicative (the `validation` package), *not* `Either`. `Validation` accumulates *all* errors in the `Semigroup [Err]`; `Either` short‑circuits on the first. Both are applicatives; only `Validation`'s `<*>` is the accumulating one. This choice is the entire reason the example bites — it is the II.5 "middle row, not bottom row" made operational.
- `validateItem :: RawItem -> Validation [Err] Item`.

Two real code paths must agree:
- **Path A — validate per‑item then assemble:** `traverse validateItem batch`.
- **Path B — assemble effects then run:** `sequenceA (fmap validateItem batch)`.

`traverse g = sequenceA . fmap g` makes A ≡ B *definitionally* — trivial. The **load‑bearing** invariant is **Naturality #2** applied to how the result is *transported* to the dashboard:

> **Domain law.** `summarize . traverse validateItem  ≡  traverse (summarize . validateItem)` — holds **iff** `summarize = hoistValidation codeOf` is an applicative morphism, which holds **iff** `codeOf :: [Err] -> Set ErrCode` is a **monoid homomorphism** (`codeOf [] = ∅`, `codeOf (x<>y) = codeOf x ∪ codeOf y`). *That is the audit condition.*

**The bug.** A "cleanup" rewrites `codeOf` to keep only the first error per list:
```haskell
codeOf (e:_) = Set.singleton (errCode e)   -- BUG: not a monoid homomorphism
```
Now `codeOf ([e1] <> [e2]) = {c1} ≠ {c1,c2} = codeOf [e1] ∪ codeOf [e2]`, so `summarize` stops being an applicative morphism and **Naturality #2 fails**.

**Why unit tests pass.** Tests run single items, or batches where every item has ≤1 error. On singletons/empty, head‑pick agrees with the homomorphism (a singleton is its own head), so paths A and B coincide. The failure is *exactly* about how errors **combine across items / across multiple errors in one item** — invisible to ≤1‑error inputs and to property tests with lists of size ≤1.

**How it manifests in integration.** The old monolith floats all errors up first (path 1), then runs `codeOf` once on the concatenated list — dropping everything after the global head: **batch‑wide error loss**. The new streaming collector runs `codeOf` per item (path 2) — each item keeps its own first error. The two dashboards **disagree, intermittently, only on multi‑error batches, only after the streaming collector shipped.** It looks like a flaky aggregation race. It is not a race — it is a **broken naturality square**: `summarize . traverse ≠ traverse (summarize . _)` because `summarize` stopped being an applicative morphism. The defect is *structural*, which is why it survives unit tests and surfaces only when two subsystems pick *different evaluation orders of the same composition*.

**The refactor naturality LICENSES.** With the *correct* `codeOf = Set.fromList . map errCode` (a monoid homomorphism), `summarize` *is* an applicative morphism, so `(⋆)` gives, **provably**:
```
summarize . traverse validateItem  ≡  traverse (summarize . validateItem)
```
This licenses **pushing `summarize` inside the loop** — streaming it, fusing it with `validateItem`, running it incrementally as items arrive, with bounded memory (no need to hold the full `[Err]` of a huge batch). It is the `traverse` analogue of **map/loop fusion**, and the analogue of **Fubini**: swapping "sum over items" with "apply the error‑coding map" is safe precisely because the map is a homomorphism for the combining structure.

**Encode the audit trail in the type.** Make "is an applicative morphism" unforgeable by routing transport through a witness:
```haskell
newtype MonoidHom m n = UnsafeHom { appHom :: m -> n }      -- built only via a checked/QuickCheck-gated builder
data AppMorph m n where HoistByHom :: (Monoid m, Monoid n) => MonoidHom m n -> AppMorph m n
runMorph :: AppMorph m n -> Validation m a -> Validation n a
```
The fusion refactor is expressible **only** when handed an `AppMorph` — i.e. only when you have produced the homomorphism witness. The cheap guard is `prop_codeOf_is_hom xs ys = codeOf (xs<>ys) == codeOf xs <> codeOf ys`, which fails *immediately* on `xs=[e1], ys=[e2]` for the buggy `codeOf` — **no traversal needed**, the violation isolated to the morphism, exactly where it belongs. The integration guard is the instantiated naturality square `prop_naturalityII`, whose `RawItem` generator **must** emit ≥2 errors per item or it stays green on a broken `codeOf` (the unit‑test blind spot made explicit).

**A second domain, in brief — concurrent fan‑out** (`t = []`, `f = Concurrently`). `traverse (Concurrently . runJob) specs :: Concurrently [Result]` runs jobs in parallel, gathers in input order. `runConcurrently :: Concurrently a -> IO a` **is** an applicative morphism — so `(⋆)` *licenses swapping a parallel `traverse` for a sequential one without changing results*, only timing. But `timeout τ :: IO a -> IO (Maybe a)` is **not** an applicative morphism — so you may *not* push `timeout` inside the traversal and expect agreement: per‑job timeout ≠ whole‑batch timeout. Same shape of bug as the `codeOf` case: a transport that *looks* like it should commute but isn't a morphism. The iso obstruction is the same too — `Concurrently` can throw/cancel, collapsing the shape, so there is no inverse.

---

### (v) The cross‑field web — the same layer‑swap, costume by costume

These are genuine structural rhymes — *a layer swap is exactly a (lax) distributive law, and its invertibility is exactly a Fubini hypothesis* — not loose analogies.

- **Measure theory / Fubini–Tonelli.** `∫_X ∫_Y g dy dx = ∫_Y ∫_X g dx dy` is `sequenceA` for the "integration applicative" over a product measure; pushing the inner integral past the outer is `t (f a) → f (t a)`. Law‑3 composition coherence *is* the iterated‑integral exchange. The integrability / σ‑finiteness hypothesis is the **shape‑rigidity (representability)** condition of II.6 — without it the swap fails, exactly as `Maybe` breaks the iso.
- **Probability / linearity of expectation.** `E[∑ Xᵢ] = ∑ E[Xᵢ]` pulls the *expectation* applicative out past the *finite‑sum* shape. It holds **without independence** precisely because the container is a *fixed‑length* tuple — **representable** — so here the swap is a genuine *iso*, the probabilistic echo of the `Distributive` corner; and it needs only the lax‑monoidal (additive) half of `E`, the "middle row, not bottom row" of II.5.
- **Linear algebra / transpose.** Transposing an `m×n` matrix is `sequenceA` for `t = Vec m`, `f = Vec n` (both representable, `(Fin k → a)`): `Vec m (Vec n a) → Vec n (Vec m a)` is an **iso** precisely because both shapes are fixed‑cardinality — the cleanest invertible instance.
- **Order theory / minimax.** `sup_x inf_y ≤ inf_y sup_x` is the *one‑way* `sequenceA` in the `(max,min)`‑semiring‑as‑lax‑applicative; equality (the minimax theorem, a true iso) needs convexity/compactness — the order‑theoretic statement that the swap is generally only `⇒`, upgrading to `≅` only under extra structure.
- **Homological algebra / the two spectral sequences of a double complex.** Row‑then‑column homology vs. the reverse are two `H∘H` layerings of the same bicomplex; they agree only on the abutment, and the `d₂`/connecting maps *measure the obstruction* — Fubini for homology, where the *failure* of the naive swap is the whole theory.
- **Differential geometry / Clairaut & curvature.** `∂ₓ∂_y = ∂_y∂ₓ` is the swap for the "differentiation applicative"; on a connection it fails, and the defect `∇ₓ∇_y - ∇_y∇ₓ - ∇_{[x,y]}` *is the curvature* — the precise geometric incarnation of "the layer‑swap is one‑way and its obstruction is a named invariant" (and the place where, unlike our room, a variance/connection structure does enter).
- **Databases / `GROUP BY` reordering and `pivot`.** Aggregating A‑then‑B vs B‑then‑A, and `pivot`/`unpivot` (transpose) of a relation, are `sequenceA`/`distribute`; reordering grouped aggregations is sound exactly when the aggregate is a **commutative monoid** (lax‑monoidal = `Applicative`) — the database echo of the applicative‑strength requirement of II.5.
- **Concurrency / `Promise.all`.** `Array<Promise<A>> → Promise<Array<A>>` is literally `sequenceA`; order/independence of effects is the applicative law, and short‑circuit `Promise.all` rejection losing the other results is the failing‑effect obstruction in production code.
- **Logic / quantifier exchange.** `∃x∀y φ ⊢ ∀y∃x φ` (the *valid* direction, not its converse) is `sequenceA` reading `∃ = Σ`‑applicative over `∀ = Π`: Naturality #1's square is the proof‑theoretic shadow of why this direction is *always* valid while the converse is not — the one‑way `⇒` again.

In profunctor language (Lessons 0007/0008), the whole web is one sentence: *a traversal is a finite ordered family of independent foci, and any two independent accumulations over it may be exchanged.* The van Laarhoven `type Traversal s t a b = forall f. Applicative f => (a -> f b) -> s -> f t` is `traverse` with the container abstracted away; the `Applicative`‑vs‑`Monad` boundary of II.5 is exactly why `Traversing` (built on `Star` of an applicative) is the right profunctor class and a monadic strengthening would not compose. Instantiating `f = Const m` collapses `traverse` to `foldMapDefault` — **`Foldable` is the `Const`‑shadow of `Traversable`**, just as `view`/`toListOf` was the `Const`‑shadow of a lens/traversal in 0007/0008.

---

### (vi) Arnold problems

See `problems`.

---

### (vii) Read next

- **Conor McBride & Ross Paterson, *Applicative Programming with Effects* (JFP 2008), §3 "Traversing data structures."** The origin of `traverse`/`sequenceA`, the Traversable *naturality* law `(⋆)`, and the explicit insistence on `Applicative`‑not‑`Monad`.
- **Brent Yorgey, *Typeclassopedia*, "Traversable."** The cleanest statement of the three laws (naturality, identity, composition) and the `traverse`/`sequenceA` interdefinition; the project's working home for this room (NOTES lesson 0008).
- **Mauro Jaskelioff & Ondřej Rypáček, *An Investigation of the Laws of Traversals* (MSFP 2012).** The **representation theorem**: lawful `Traversable ≅ finitary container` — the coend / sum‑of‑shapes characterization that *forces* `(⋆)` (the rigorous backing for II.3).
- **Jeremy Gibbons & Bruno Oliveira, *The Essence of the Iterator Pattern* (2009).** Traversal as universal iteration, and the Fubini / "two folds commute" calculational identities.
- **Edward Kmett, `lens` — `Control.Lens.Traversal` (van Laarhoven encoding) and `Data.Distributive`.** The profunctor/`Traversing` coordinates and the `Distributive` (= representable) class marking exactly where `sequenceA` becomes invertible (`distribute`).
- **Local CT homes (no Traversable chapter exists in the local CTFP source — confirmed by grep):** Milewski §1.10 *Natural Transformations* (`src/content/1.10/…`) and §2.4 *Representable Functors* (`src/content/2.4/…`) for the iso boundary; Yukita §1.6 for the naturality square and §7.3 Thm 7.3 (the Yoneda lemma) for the per‑shape mechanism; and this project's `lessons/0008-traversals-lenses-with-applicative.html` for the optics dial‑up.
- **Beck's distributive laws** (Mac Lane VI.8 environs / nLab "distributive law") — read *to see what `traverse` deliberately is not*: the four‑law monad‑over‑monad shape, contrasted with the lax‑monoidal weakening of II.5.

*Ask the teacher: which neighbour to open next — the representable‑functor backfill (so the `distribute` iso of II.6 is fully earned), or profunctor optics (so the cross‑field "finite ordered family of foci" sentence becomes a class)?*
