## Worked solutions — `foldFree`, the unique arrow out of a free monad

**Provenance note (honest, read first).** The seven Arnold problems for this room live in a separate generated `problems` field, not in the body of `07-the-free.md`; that file's body is what I was given. I reconstructed the problem statements from the file's own load-bearing cross-references — §vii names "the triangles used in **Problems 1 and 4**", "**Problem 5's two halves**", and "**Problem 6's Codensity improvement is Yoneda/`Ran` cashed out**"; §ii.4 lists the three "single-dual" stings; §vi states the house rules; and the companion `07-the-free.hs` fixes the exact `prop_*`/honesty-audit material. The numbering and the seven-problem shape match the sibling deep lessons (e.g. `04-frobenius.md`, P1–P7). Where I had to choose a precise wording I say so. Every solution below is self-contained and obeys the room's House Rule: **parametricity gives the naturality square and nothing else; every law / uniqueness / morphism / iso claim is a separate induction.**

Throughout, `f, g, h` are functors (objects of `End = [Hask,Hask]`, covariant), `m, n` are monads (objects of `Mon`, morphisms = monad morphisms), `U : Mon → End` is the covariant forgetful functor, `Free : End → Mon` its covariant left adjoint, `β : f ⇒ U m` a one-step handler, `liftF = η_f` the unit, `retract = foldFree id = ε` the counit. The two derived facts I cite by name:

- **(NAT-β)** naturality of `β` (its free theorem): `β . fmap u = fmap u . β`.
- **(BIND-FMAP)** the derived monad identity `fmap u w >>= h = w >>= (h . u)`, a consequence of `m`'s laws (`fmap u w = w >>= (pure . u)`, then associativity + left unit).

---

### P1 — The left triangle identity, and the one place naturality is load-bearing

**Restatement.** Prove `foldFree β . liftF = β` for every natural `β : f ⇒ U m` (this is the adjunction's left triangle `U(foldFree β) ∘ η_f = β`). Identify exactly which ingredients are load-bearing. *(Sting: drop naturality of `β` and exhibit where the chase breaks.)*

**Solution.** Element-chase on `fx :: f x`, using `liftF = Free . fmap Pure` and the definition `foldFree β (Free w) = β w >>= foldFree β`:

```
foldFree β (liftF fx)
 = foldFree β (Free (fmap Pure fx))
 = β (fmap Pure fx) >>= foldFree β          -- def. foldFree, Free case
 = fmap Pure (β fx) >>= foldFree β          -- (NAT-β):  β . fmap Pure = fmap Pure . β
 = β fx >>= (foldFree β . Pure)             -- (BIND-FMAP) with u = Pure
 = β fx >>= (\a -> pure a)                  -- foldFree β (Pure a) = pure a
 = β fx >>= pure
 = β fx                                     -- right-unit law of m
```

**Load-bearing inventory (House Rule).** Exactly three facts were used: **(NAT-β)** at line 3, **(BIND-FMAP)** at line 4, and **`m`'s right-unit law** at the last line. Parametricity supplies *only* (NAT-β) — the free theorem of the inner `forall x. f x -> m x`. (BIND-FMAP) and right-unit are theorems about `m`'s own algebra; parametricity is blind to them. This is the same boundary as Lesson 0007: the type proves the *shape* of the triangle, never the monad facts that close it.

**The sting — drop naturality of `β`.** In Haskell a parametric `forall x. f x -> m x` *cannot* fail to be natural — that is precisely why parametricity hands you (NAT-β) for free; you cannot even write a non-natural `β`. To see the **mathematical** dependence, step outside Hask into a category where unnatural families exist: a family of component maps `β_x : f x → m x` that does **not** commute with `fmap` (so `β_y ∘ fmap u ≠ fmap u ∘ β_x` for some `u : x → y`). Then line 3 fails — `β (fmap Pure fx) ≠ fmap Pure (β fx)` — and the chase cannot push the `Pure`-wrapping past `β`. So `foldFree β (liftF fx)` is stuck at `β(fmap Pure fx) >>= foldFree β`, which need not equal `β fx`. The triangle collapses, and with it the claim "`foldFree` extends `β`." Naturality is the hinge: it is exactly what lets the `Pure`-wrapping commute past `β` so the right-unit law can cancel it.

**Categorical content.** `foldFree β . liftF = β` is the round-trip `fromFold (toFold β) = β`, the half of the hom-iso that holds *unconditionally* for natural `β` (`prop_iso_left` in the module). The other half is P2/P5.

---

### P2 — The hom-iso is genuine, but only onto the monad-morphism subset

**Restatement.** Let `Φ : Nat(f, U m) → Mon(Free f, m)`, `Φ(β) = foldFree β`, and `Ψ(h) = h . liftF`. Prove `Ψ ∘ Φ = id` and `Φ ∘ Ψ = id`, and state precisely which round-trip is "free" and which needs induction. Then show the bijection **shatters** if the left-hand side is enlarged from monad morphisms to arbitrary natural transformations `Free f ⇒ m`.

**Solution — `Ψ ∘ Φ = id` (holds for ALL natural `β`).** This is exactly P1: `Ψ(Φ β) = foldFree β . liftF = β`. Free direction; uses only (NAT-β) + `m`'s right-unit.

**Solution — `Φ ∘ Ψ = id` (the load-bearing direction; induction, NOT a free theorem).** Given a **monad morphism** `h : Free f ⇒ m` (so `h (pure a) = pure a` and `h (s >>= k) = h s >>= (h . k)`), show `foldFree (h . liftF) = h` by structural induction on `t :: Free f a`.

- **`t = Pure a`.** `foldFree (h.liftF) (Pure a) = pure a`. And `h (Pure a) = h (return a) = return a = pure a` (monad-morphism pure-law). Equal. ✔
- **`t = Free fx`.** First record the structural decomposition `Free fx = liftF fx >>= (\sub -> sub)`. Check it: `liftF fx = Free (fmap Pure fx)`, and
  `Free (fmap Pure fx) >>= id = Free (fmap ((>>= id) . Pure) fx) = Free (fmap id fx) = Free fx`
  (using `Pure sub >>= id = sub`). Then:

  ```
  foldFree (h.liftF) (Free fx)
   = (h.liftF) fx >>= foldFree (h.liftF)          -- def foldFree, Free case
   = h (liftF fx) >>= foldFree (h.liftF)
   = h (liftF fx) >>= (h . id)                    -- IH on every subtree of fx
   = h (liftF fx >>= id)                          -- h preserves >>=  (morphism law!)
   = h (Free fx)                                  -- decomposition above
  ```
  The step `IH on every subtree` is legitimate because each subterm sitting under the `f`-layer of `fx` is structurally smaller than `Free fx`. ✔

**Which is free, which is induction.** `Ψ∘Φ=id` is the free-theorem half (P1). `Φ∘Ψ=id` is the **inductive** half and it consumes `h`'s *monad-morphism laws* — preservation of `return` and `>>=`. **Parametricity does not give these.** The inner `forall` of `h` would give `h`'s *payload* naturality square; it would not tell you `h` commutes with `join`. That is why the bijection's codomain must be `Mon(Free f, m)`, not `Nat(Free f, m)`.

**The shatter (obstruction).** Enlarge the left side to all of `Nat(Free f, m)` (natural transformations of the underlying functors, ignoring `pure`/`join`). The universal property dies, and the precise way to see it is that the **closing round-trip `Φ ∘ Ψ = id` fails on a merely-natural `φ`**. Witness: take `f = Maybe`, `m = []`, and

```haskell
φ :: Free Maybe a -> [a]
φ (Pure a)  = [a, a]                       -- duplicates the leaf: ignores the monad unit
φ (Free w)  = concatMap φ (maybeToList w)   -- w :: Maybe (Free Maybe a)
```

`φ` is a perfectly good natural transformation `Free Maybe ⇒ []` (it is parametric in `a`, so its naturality square is free). It is **not** a monad morphism: `φ (pure a) = φ (Pure a) = [a,a] ≠ [a] = pure a`. Now run the round-trip. Its restriction to generators is `β₀ := Ψ(φ) = φ . liftF`:

- `Just a`: `liftF (Just a) = Free (Just (Pure a))`, so `β₀ (Just a) = concatMap φ [Pure a] = φ (Pure a) = [a,a]`.
- `Nothing`: `liftF Nothing = Free Nothing`, so `β₀ Nothing = concatMap φ [] = []`.

Reconstruct via `Φ`: `foldFree β₀ (Pure a) = pure a = [a]`. But `φ (Pure a) = [a,a]`. Hence

```
Φ(Ψ(φ)) = foldFree β₀ ≠ φ        (they disagree already on Pure a: [a] vs [a,a]).
```

So `Φ ∘ Ψ ≠ id` on `Nat(Free f, m)`: `Φ` and `Ψ` are no longer mutually inverse, and `Ψ` collapses the `Pure`/`join` data of `φ` (which `Φ` cannot rebuild — `Φ` always sends `Pure a ↦ pure a`). Equivalently, the image of `Φ` is exactly the **monad-morphism subset** of `Nat(Free f, m)`, which is *strictly smaller* than all of `Nat(Free f, m)` (`φ` is in the latter, not the former). The bijection only survives when the left side is cut down to `Mon(Free f, m)`, where the morphism laws kill every spurious extension like `φ`. **Forgetting the monad laws on the target destroys the iso.** (This is the file's §ii.4 first bullet, discharged; and `prop_iso_right`'s honest caveat in the `.hs`: `toFold (fromFold φ) = φ` only when `φ` is a monad morphism.)

---

### P3 — The fusion law (★), and the honesty about "by a free theorem"

**Restatement.** Prove `foldFree β . hoistFree α = foldFree (β . α)` for `α : f ⇒ g`, `β : g ⇒ U m` (the engineering invariant "translate-then-interpret = interpret-through-the-composite"). Enumerate every ingredient and state which are free.

**Solution.** Recall `hoistFree α (Pure a) = Pure a`, `hoistFree α (Free fx) = Free (fmap (hoistFree α) (α fx))`. Induct on `t :: Free f a`.

- **`t = Pure a`.** LHS `= foldFree β (hoistFree α (Pure a)) = foldFree β (Pure a) = pure a`. RHS `= foldFree (β.α) (Pure a) = pure a`. ✔
- **`t = Free fx`** (write `w = α fx :: g (Free f a)`):

  ```
  foldFree β (hoistFree α (Free fx))
   = foldFree β (Free (fmap (hoistFree α) w))                 -- def hoistFree
   = β (fmap (hoistFree α) w) >>= foldFree β                  -- def foldFree, Free case
   = fmap (hoistFree α) (β w) >>= foldFree β                  -- (NAT-β)
   = β w >>= (foldFree β . hoistFree α)                       -- (BIND-FMAP), u = hoistFree α
   = β w >>= foldFree (β.α)                                   -- IH on each subtree under w
   = β (α fx) >>= foldFree (β.α)                              -- w = α fx
   = (β.α) fx >>= foldFree (β.α)
   = foldFree (β.α) (Free fx)                                 -- def foldFree, Free case
  ```
  ✔

**Ingredient ledger (the room's whole point).** The chase **as written** used exactly **three** facts:

1. **(NAT-β)** — naturality of `β` — *free* (parametricity).
2. **(BIND-FMAP)** — `m`'s derived monad identity — *not free* (theorem about `m`).
3. **IH** — *not free* (structural induction).

So the claim "**(★) holds by a free theorem**" is an **over-claim**: the free theorem is *one of three* ingredients in the chase, and the other two are `m`'s monad algebra and the induction.

**The fourth ingredient — naturality of `α`.** The module's `hoistFree α (Free fx) = Free (fmap (hoistFree α) (α fx))` applies `α` first and `fmap`s over the *target* `g` (needing `Functor g`). The alternative orientation `Free (α (fmap (hoistFree α) fx))` `fmap`s over the *source* `f` (needing `Functor f`); the two are equal **by naturality of `α`**. If you run the chase through the source-`f` orientation instead, naturality of `α` is invoked explicitly. So `α`'s naturality is the genuinely-free **fourth** ingredient cited in §ii.5(vi) — it is what makes the two orientations of `hoistFree` (and hence the two ways of doing the `Free` step) agree. Either way the honest count is: **at most two of the (up to) four ingredients are free; `m`'s monad laws and the induction always carry their own weight.** The honest statement: parametricity hands you the two naturality squares; `m`'s monad laws and the induction do the rest.

**Engineering payoff.** A two-stage pipeline `foldFree β . hoistFree α` allocates an intermediate `Free g` tree; (★) licenses fusing it to the single pass `foldFree (β.α)` — *provably* observationally identical. P7 shows the bug that appears when a "handler" is not actually natural and (★) silently fails.

---

### P4 — The generated monad, EM vs Kleisli, and the two triangle identities (counit is NOT invertible)

**Restatement.** From `Free ⊣ U`, construct the generated monad `T = U∘Free` on `End`/`Hask`, exhibit its unit and multiplication, and verify the two triangle identities for `η_f = liftF`, `ε_m = retract = foldFree id`. Locate `foldFree β` in the Eilenberg–Moore / Kleisli picture. Prove the counit is **not** invertible (adjunction ≠ equivalence).

**Solution — the generated monad.** Any adjunction `L ⊣ R` with unit `η : Id ⇒ RL`, counit `ε : LR ⇒ Id` yields a monad `(RL, η, R ε L)`. Here `L = Free`, `R = U`, so on the category `End` the generated monad is

```
T = U ∘ Free        -- "the free-monad construction as an endo-operation on End"
η_T = η_f = liftF                                   : f ⇒ U(Free f) = T f
μ_T = U ε Free      i.e. μ at f is  U(ε_{Free f})   : T(T f) = U Free U Free f ⇒ U Free f = T f
```

`μ_T` is `join` of the free monad: `U(ε_{Free f}) = U(retract_{Free f}) = U(foldFree id)` flattens a `Free`-of-`Free` into a `Free`. Concretely at the value level `join : Free f (Free f a) → Free f a` grafts subprograms at the leaves.

**Solution — the two triangle identities.** With `η_f = liftF` and `ε_m = retract = foldFree id : Free (U m) ⇒ m`:

1. **Left triangle** `ε_{Free f} ∘ Free(η_f) = id_{Free f}`. Here `Free(η_f) = hoistFree liftF : Free f ⇒ Free (Free f)` and `ε_{Free f} = retract : Free (Free f) ⇒ Free f`. At a value: `retract (hoistFree liftF t) = t`. By induction on `t`: `Pure a ↦ Pure a`; `Free fx ↦ retract (Free (fmap (hoistFree liftF) (liftF fx))) = liftF fx >>= retract(…) = … = Free fx`, using the Free-monad laws (this is the value-level "lift every layer, then flatten = identity"). ✔
2. **Right triangle** `U(ε_m) ∘ η_{U m} = id_{U m}`. At a value `ma :: m a`: `retract (liftF ma) = foldFree id (liftF ma) = id ma = ma` — which is **exactly P1 with `β = id`**. ✔

So both coherence conditions are the universal-property facts already proved; nothing new is needed beyond P1 + an induction. The canonical right-adjunct formula `foldFree β = ε_m ∘ Free β = retract . hoistFree β` (the module's `foldFreeViaCounit`, `prop_fold_factors`) follows: transport `β` into the free monad by `Free β = hoistFree β`, then apply the counit.

**Solution — EM and Kleisli.** Among all adjunctions inducing the monad `T`, the **Kleisli** category `C_T` (free `T`-algebras) is the *initial* resolution and **Eilenberg–Moore** `C^T` (all `T`-algebras `(a, ζ : T a → a)` satisfying the unit/associativity laws) is the *terminal* one (CTFP §3.9). Locating `foldFree`: a handler `β : f ⇒ U m` equips `m a` with an algebra for the syntax functor — the `Free`-step of `foldFree β` is the structure map `ζ : f (m a) → m a`, `ζ = join . β`. **`foldFree β` is precisely the unique mediating map out of the free/initial algebra (the term monad `Free f`) determined by that algebra `(m a, join.β)`** — the catamorphism `cataFree pure ζ` of §ii.5(iii). Choosing `m` and `β` is choosing which algebra to fold against — the dial Lesson 0007 set with `Const`/`Identity` is here "which algebra."

**The counit is NOT invertible (adjunction ≠ equivalence).** `ε_m = retract = foldFree id : Free(U m) ⇒ m`. If `ε` were invertible (naturally) the adjunction would be an equivalence and `T = U∘Free ≅ Id`. It is not: `Free f` for, say, `f = Maybe` is the type of finite "syntax trees," visibly *not* isomorphic to `Maybe`; `U∘Free` is the nontrivial free-monad monad, not the identity functor. Concretely there is **no natural map `m ⇒ Free(U m)`** inverting `retract`: `retract` collapses a whole tree of `m`-layers into a single `m`-value by `join`, an irreversible flattening. For `m = []`:

```
retract (Free [ Free [Pure 1, Pure 2] ])
 = [Free [Pure 1, Pure 2]] >>= foldFree id
 = foldFree id (Free [Pure 1, Pure 2])
 = [Pure 1, Pure 2] >>= foldFree id
 = foldFree id (Pure 1) ++ foldFree id (Pure 2)
 = [1] ++ [2] = [1,2]
```

and you cannot recover the bracketing (`[[1,2]]` vs `[[1],[2]]` both flatten to `[1,2]`). Existence of the extending morphism is the adjunction; its **non-invertibility** is the precise sense in which "`Free` and `U` are not inverse." (File §ii.4 third bullet, discharged.)

---

### P5 — The two single-dual stings: uniqueness is Yoneda, and the variance-flip has no inhabitant

**Restatement.** (a) Prove uniqueness of the mediating morphism — if `φ` is any monad morphism with `φ . liftF = β` then `φ = foldFree β` — and identify this as the Lesson-0006 `forall`-uniqueness one floor up. (b) **Sting #1:** show dualising *only the left slot* (allowing arbitrary `Free f ⇒ m`) destroys uniqueness. (c) **Sting #2:** show dualising the *variance of `m`* (asking `Nat(U m, f)` as the right-hand side) has no total natural inhabitant; name the correct dual.

**Solution (a) — uniqueness.** Let `φ : Free f ⇒ m` be a monad morphism with `φ . liftF = β`. Induct on `t`:

- `Pure a`: `φ (Pure a) = φ (return a) = return a = pure a = foldFree β (Pure a)` (φ's pure-law). ✔
- `Free fx`: using `Free fx = liftF fx >>= id` (the P2 decomposition) and φ's bind-law,
  `φ (Free fx) = φ (liftF fx >>= id) = φ (liftF fx) >>= (φ . id) = β fx >>= φ`. By IH `φ` agrees with `foldFree β` on all subtrees of `fx`, so `β fx >>= φ = β fx >>= foldFree β = foldFree β (Free fx)`. ✔

Hence `φ = foldFree β`: **pinning `φ` on the generators (`liftF`) pins `φ` everywhere.** This is the engineering dividend (test ⇒ prod): there is exactly one interpreter extending a given one-step handler. It is literally the Yoneda/initial-object uniqueness of Lesson 0006 lifted to `Mon`: a map out of a free object is determined by its restriction to generators, the same way a map out of `forall b. (a->b)->g b` is determined by `\t -> t id`.

**Solution (b) — sting #1 (dualise the left slot).** If one asks for *arbitrary* natural transformations `Free f ⇒ m` rather than monad morphisms, uniqueness fails immediately. Reuse P2's witness `φ` (the leaf-duplicating natural map, `f = Maybe`, `m = []`): both `φ` and `foldFree (φ . liftF)` are natural transformations `Free Maybe ⇒ []`, both restrict to the *same* one-step handler `β₀ = φ . liftF` on the generators (by construction of `Ψ`), yet they **disagree** off the generators — `φ (Pure a) = [a,a]` while `foldFree β₀ (Pure a) = [a]`. So "agrees on `liftF`" no longer forces "agrees everywhere": two distinct natural extensions of the *same* `β₀` exist, and nothing selects one. The "unique mediating arrow" exists **only in `Mon`**, where the monad-morphism laws (pure-law + bind-law) collapse all such spurious extensions to the single `foldFree β₀`. Uniqueness *is* the monad-morphism constraint cashed out.

**Solution (c) — sting #2 (dualise the variance of `m`).** The adjunction `Free ⊣ U` fixes the hom-iso `Mon(Free f, m) ≅ Nat(f, U m)` — the right-hand side is `f ⇒ U m`, **covariant in `m`**. Ask instead for the variance-flipped `Nat(U m, f)` (contravariant in `m`) as a candidate right-hand side. It cannot serve, for two reasons:

1. *It points the wrong way.* The adjunction's right-adjunct is `f ⇒ U m`; there is no adjunction `Free ⊣ U` giving `U m ⇒ f`. The arrow you would need to build is `(forall x. m x -> f x) -> (forall x. Free f x -> m x)`, and **there is no total natural inhabitant**. Sketch of the obstruction: given `g : forall x. m x -> f x` you must produce, for an arbitrary `Free f x` program, an `m x`. On a `Free fx` node you hold `fx :: f (Free f x)`; to make progress with `m` you would need to *turn an `f`-action into an `m`-action forwards*, i.e. an `f ⇒ m`, which `g : m ⇒ f` is pointing the wrong way to give. Nothing in a bare functor `f` lets you "run an effect backwards." So no such term exists (it is not merely non-natural — it is uninhabited).
2. *The genuine dual lives elsewhere.* Reversing arrows takes you out of algebras into **coalgebras**: the correct dual of `Free ⊣ U` is `U ⊣ Cofree`, where a coalgebra `c → f c` unfolds to the *unique* map into the **cofree comonad** `Cofree f` (behaviour semantics, automata). That is the "variance-flipped dual" the file points at, and it is exactly why the naive single-dual of `foldFree` is not natural. (File §ii.4 second bullet + §v automata entry, discharged.)

---

### P6 — Codensity fixes the quadratic bind; `improve . reflect = id` is just right-unit, and `reflect` must be a monad morphism

**Restatement.** (a) Prove `Free`'s `>>=` is `O(n²)` on left-nested chains and identify the analogy. (b) Define `Codensity m a = forall b. (a -> m b) -> m b`, show its `>>=` is `O(1)`, and name it as the right Kan extension `Ran_m m`. (c) Prove `improve . reflect = id`, state which monad law it is and which leg of the full Codensity iso it is. (d) Explain why `reflect` being a **monad morphism** is what makes the speedup sound, and connect to P5.

**Solution (a) — the quadratic.** `Free fa >>= k = Free (fmap (>>= k) fa)` pushes the bind to every leaf, re-traversing the spine. A left-nested chain `((p >>= k₁) >>= k₂) >>= … >>= kₙ`, with `p` a depth-`d` program, re-walks the *growing* left spine at each of the `n` binds: total cost `O(d·n + n²) = O(n²)`. This is the monadic twin of left-nested `(++)`, `foldl (++)`, and repeated `snoc` — all `O(n²)` for the same reason (you re-walk the accumulated prefix every step).

**Solution (b) — Codensity is `O(1)` bind.**
```haskell
newtype Codensity m a = Codensity { runCodensity :: forall b. (a -> m b) -> m b }
instance Monad (Codensity m) where
  return a = Codensity (\k -> k a)
  Codensity t >>= f = Codensity (\k -> t (\a -> runCodensity (f a) k))
```
`(>>=)` performs **no traversal of accumulated structure** — it composes two continuations, `O(1)` per bind, turning the `O(n²)` left-nest into `O(n)` total. Categorically `Codensity m = Ran_m m`, the right Kan extension of `m` along itself; the `forall b` is the end `∫_b (a → m b) → m b` (Lesson 0006's CPS/end). Because the bind is continuation composition (right-associating for free), left-nesting is no longer penalized.

**Solution (c) — `improve . reflect = id`.** With
```haskell
reflect ma = Codensity (\k -> ma >>= k)        -- embed
improve (Codensity t) = t pure                 -- = reify = CoYoneda collapse (\t -> t pure)
```
compute:
```
improve (reflect ma)
 = improve (Codensity (\k -> ma >>= k))
 = (\k -> ma >>= k) pure        -- improve applies the continuation to pure
 = ma >>= pure
 = ma                           -- RIGHT-UNIT law of m
```
So this round-trip is **exactly `m`'s right-unit law**. It is **one leg** (`improve . reflect = id`) of the full isomorphism `Codensity m a ≅ m a`; the other leg `reflect . improve = id` is the **parametricity half** (the Yoneda/`Ran` collapse `forall b. (a->b)->g b ≅ g a` via `\t -> t id`, here `\t -> t pure`), which this room does **not** chase — honestly flagged, as the file insists. The structure is the same CoYoneda collapse as Lesson 0006, Kleisli-flavoured.

**Solution (d) — why `reflect` must be a monad morphism.** The speedup is only legitimate if running through `Codensity` computes *the same program* as running directly, i.e. if `improve` and `reflect` mediate an *observational* identity, not merely a bijection of values. That requires `reflect : m ⇒ Codensity m` to be a **monad morphism** (preserve `return` and `>>=`).
- `reflect (return a) = Codensity (\k -> return a >>= k) = Codensity (\k -> k a) = return_{Cod} a` ✔ (left-unit of `m`).
- `reflect (ma >>= h) = reflect ma >>=_{Cod} (reflect . h)` ✔. Both sides reduce to `Codensity (\k -> ma >>= (\a -> h a >>= k))`: the LHS is `Codensity (\k -> (ma >>= h) >>= k)` and the RHS, expanding the `Codensity` bind, is `Codensity (\k -> ma >>= (\a -> runCodensity (reflect (h a)) k)) = Codensity (\k -> ma >>= (\a -> h a >>= k))`; the two agree **by associativity of `m`'s `>>=`**.

Being a monad morphism is **an instance of P5's uniqueness**: `reflect` is *the* unique monad morphism extending the obvious generator embedding, so `improve . reflect` is forced to be the identity-as-a-program. The universal property and `foldFree` itself are **unchanged** by the Codensity trick — same arrows, same hom-iso; only the *representation* on which `>>=` runs is swapped, `O(n²) → O(n)`. (File §iv asymptotic caveat, discharged.)

---

### P7 — The Haskell honesty audit: what the type proves vs. what needs a separate proof

**Restatement.** In the module `FoldFree`, classify every property by whether it follows from the **types** (constrained parametricity) or needs a **separate** proof. Specifically: (a) which `prop_*` are free theorems and which are inductions; (b) does any `forall` prove the monad-morphism laws, uniqueness, the iso, or fusion; (c) exhibit a handler that **type-checks but is not natural**, so a property pinned on generators fails to generalize — the "green unit tests, red integration" bug.

**Solution (a)/(b) — the classification.** The inner `forall x. f x -> m x` of `β` (and the outer `forall a` of `foldFree β`) buys exactly **two** things and no more:

| Property | Source | Free? |
|---|---|---|
| `prop_foldFree_natural` (`fmap g . foldFree β = foldFree β . fmap g`) | parametricity in the **outer `a`** | **FREE** — the only free gift |
| naturality of `β` itself ((NAT-β)) | parametricity in the **inner `x`** | **FREE** |
| `prop_iso_left` = `fromFold . toFold = id` | P1: (NAT-β) + right-unit of `m` | needs `m`'s right-unit (not pure parametricity) — but holds for **any natural `β`** |
| `prop_morphism_pure` | induction (Pure case) + `m`'s unit | **NOT free** |
| `prop_morphism_bind` | induction on `Free` + associativity of `m` | **NOT free** |
| `prop_iso_right` = `toFold . fromFold = id` | P2/P5: induction, **needs `φ` to be a monad morphism** | **NOT free**; false for merely-natural `φ` |
| uniqueness of `foldFree β` | P5 induction | **NOT free** |
| `prop_hoist_fold_fusion` (★) | P3: up to four ingredients, two free | **NOT free** |
| `prop_cata_eq_fold` | unfolding `cataFree` vs `foldFree` (induction) | **NOT free** |
| `prop_improve_reflect` | P6: `m`'s right-unit | **NOT free** (one leg only) |

So: **no `forall` in the module proves the monad-morphism laws, uniqueness, the iso (`prop_iso_right`), or fusion.** Each is a separate structural induction whose closing step is a *monad law of `m`* (unit or associativity) or the morphism hypothesis. The module **type-checks identically whether or not `m` actually satisfies the monad laws** — the types are blind to lawfulness, exactly the Lesson-0007 scar.

**Solution (c) — the type-checks-but-not-natural handler (the §iv bug).** Consider the command DSL `InstrF` with `WriteKey`, and the deduplicating "handler":
```haskell
runDedup :: IORef (Set Key) -> InstrF (IO a) -> IO a
runDedup seen (WriteKey k v next) = do
  s <- readIORef seen
  if k `member` s then next
                  else modifyIORef seen (insert k) >> realWrite k v >> next
runDedup _ (ReadKey k f)  = realRead k >>= f
runDedup _ (Emit e next)  = realEmit e >> next
```
It has type `InstrF (IO a) -> IO a`, so `foldFree (runDedup ref)` **type-checks**. But its behaviour on a `WriteKey` layer depends on *accumulated state* (`seen`), i.e. on **what ran before** — it is **not a per-instruction function of the instruction alone**, hence **not a natural transformation** at the program level. Consequences, exactly as the file predicts:

- **Unit tests pass (green).** Each branch in isolation is correct: "second identical write skipped," "read returns stored value," "emit fires." No naturality counterexample is visible inside a single instruction.
- **(★) fails for it.** Because `runDedup` is not natural, the fusion law `foldFree β . hoistFree α = foldFree (β.α)` of P3 does **not** apply. Turn on a `coalesce`/reorder pass `α` (believed safe *because the team believes (★)*); after `hoistFree coalesce` the order of writes hitting the dedup handler changes, so `foldFree (runDedup ref) (hoistFree coalesce p) ≠ foldFree (coalesce-fused single step) p`. A write that was a duplicate is now first (or vice-versa); a different subset is suppressed.
- **Integration fails (red), intermittently.** Symptom: missing/duplicated writes that appear *only* with the optimiser on, *only* on programs with ≥2 writes to the same key in a reorderable region. The textbook "works in staging, corrupts data in prod."

**The fix and the audit-in-the-type.** Move dedup to an honest whole-tree pass `dedup :: Program a -> Program a` (where reordering is reasoned about) or enrich the signature so the interpreter stays a true `forall x. InstrF x -> m x`. To make the bug *unrepresentable*, expose only naturality:
```haskell
newtype Handler f m = Handler { runHandler :: forall x. f x -> m x }
compileWith :: Monad m => Handler f m -> Free f a -> m a
compileWith (Handler h) = foldFree h
```
The `forall x. f x -> m x` **is** the audit trail: parametricity guarantees naturality, so (★) holds for **every `Handler` that compiles** — fusion sound by construction. `runDedup` cannot be wrapped without its `IORef`-of-history leaking into the type and breaking the `forall x`. This is P3 + P5 enforced by the type system: only natural handlers are expressible, only natural handlers fuse, and naturality is exactly what the inner `forall` certifies — *and the only thing it certifies.*

---

### Appendix — the honest concrete element-chase (Maybe / [] / maybeToList)

For Arnold's insistence that the abstraction earn its keep on a concrete term. `f = Maybe`, `m = []`, `β = maybeToList`, `p = Free (Just (Free (Just (Pure 7)))) :: Free Maybe Int`:
```
foldFree β p
 = β (Just (Free (Just (Pure 7)))) >>= foldFree β     -- Free case
 = [Free (Just (Pure 7))] >>= foldFree β              -- maybeToList (Just x) = [x]
 = foldFree β (Free (Just (Pure 7)))                  -- (>>=) on a singleton list
 = β (Just (Pure 7)) >>= foldFree β
 = [Pure 7] >>= foldFree β
 = foldFree β (Pure 7)
 = pure 7 = [7]
```
The chase touched **only** `β`'s value on each `Just`/`Nothing` layer and the monad laws of `[]`. Hence any second handler `β'` agreeing with `β` on every constructor gives `foldFree β' p = [7]` *necessarily* — the concrete witness of P5's uniqueness, the test ⇒ prod guarantee on a real term. (Contrast P2's `φ`: it is *not* of the form `foldFree β'` at all — it is a non-morphism that breaks `Pure a ↦ pure a` — which is exactly why uniqueness is a `Mon`-statement, not an `End`-statement.)
