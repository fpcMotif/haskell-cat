# `foldFree` — the unique arrow out of a free object

> **One-sentence thesis.** `foldFree` is not a fold *over a data structure*; it is the **right-adjunct half of the adjunction `Free ⊣ U`**. The bijection `Nat(f, U m) ≅ Monad(Free f, m)` is a **natural isomorphism of hom-objects**, and the word *iso* — together with *unique* — is the entire reason a program that interprets your effects correctly on a test interpreter is forced to interpret them the same way on the production interpreter. This is the free-monoid story (`[a]` is the free monoid; CTFP §2.3/§3.3) lifted from the category **Set** to the category **[C,C]** of endofunctors.

This room is the natural sequel to three earlier ones. Lesson 0005: a polymorphic `F a → G a` is a natural transformation, with the naturality square *free* from parametricity (and *only* the square — never the laws). Lesson 0006: Yoneda, the collapse `forall b. (a -> b) -> g b ≅ g a` via `\t -> t id`; we will reuse it bodily at the monad level in §7. Lesson 0007: lenses, where the referee caught us claiming the *type* proves the *laws* — it does not; lawfulness is a separate condition on the get/set pair. We carry that scar forward. Here the same boundary recurs in its sharpest form: **parametricity hands you `β`'s naturality square and the payload-naturality of `foldFree β`; it does not hand you the monad-morphism property, nor uniqueness, nor the iso.** Each of those is a separate induction.

---

### i. The picture — `foldFree` is to monads what `foldr` is to lists

You have written `foldr` a thousand times. `foldr (+) 0 [a,b,c] = a + (b + (c + 0))`: replace `(:)` by `(+)`, replace `[]` by `0`. The list is *syntax* — a tree of `(:)` and `[]` constructors — and `foldr` is the **unique** structure-preserving way to evaluate that syntax into any target equipped with the right operations. Categorically: a list is the **initial algebra** of the functor `ListF a X = 1 + a×X`, and `foldr` is the **catamorphism**, the *unique* algebra map out of the initial object.

`foldFree` is *literally that same arrow, one categorical floor up.* Where `foldr` evaluates a tree of list-constructors into a target carrying `(:)`- and `[]`-meanings, `foldFree` evaluates a tree of *effect* constructors — a **free monad** `Free f a`, a program reified as data — into a target *monad* `m`, given a one-step interpreter `β : f ⇒ m` saying how to run a single effect layer. The slogan, exact and load-bearing:

> **`foldFree` is to monads what `foldr` is to lists, what `cata` is to `Fix F`: the unique structure-preserving arrow out of the freely-generated thing, fixed entirely by where it sends the generators.**

The engineering punchline falls straight out of the word *unique*. You write business logic once as a pure `Free f` program — not executed, *reified*. A test interpreter `β_test : f ⇒ Writer log` and a production interpreter `β_prod : f ⇒ StateT Store IO` are each a one-step handler. If your test pins down the meaning of *every primitive operation* (every `f`-layer), then **uniqueness of the mediating arrow leaves the interpreter no freedom whatsoever on composite programs.** There is exactly one monad morphism extending a given `β`. Verifying the generators verifies everything. That is the dividend of a universal property, and §ii proves it is forced, not hoped-for.

---

### ii. The precise mathematics

#### 1. Name every category, every functor, every variance

Fix a base category **C** = **Hask** (objects: types; arrows: total functions; cartesian-closed). Two categories sit above it:

| Symbol | Objects | Morphisms |
|---|---|---|
| `End(C) = [C,C]` | endofunctors `f : C → C` | natural transformations `f ⇒ g` (a `forall x. f x -> g x`), composed *vertically* |
| `Mon(C)` | **monads** on `C` (an endofunctor `T` with `η : I ⇒ T`, `μ : T∘T ⇒ T`) | **monad morphisms**: NTs `φ` with `φ . return_T = return_U` and `φ . join_T = join_U . φ . fmap φ` (equivalently `φ (x >>= k) = φ x >>= (φ . k)`) |

A **forgetful functor** connects them:

```
U : Mon(C) ⟶ End(C),   COVARIANT,   U(T, η, μ) = T   (drop the monad structure)
```

`U` is the exact analogue of "forget that a monoid is a monoid, keep the underlying set" — CTFP's `U : Mon → Set` (§3.3). Its **left adjoint** is the **free-monad functor**

```
Free : End(C) ⟶ Mon(C),  COVARIANT,   Free f = the free monad on f
```

realised on the nose by the data type

```haskell
data Free f a = Pure a | Free (f (Free f a))
```

> ⚠️ **Variance watch (House Rule).** `U` and `Free` are **both covariant**; there is no contravariant leg anywhere in this room — unlike Lesson 0004's `contramap` or the double-dual. The two slots whose variance you must *still* track are the two arguments of the hom-functor `Mon(Free(–), –)`: it is **contravariant in the first** (because `Free f` sits on the *left* of the hom) and **covariant in the second**. Do not conflate this two-place naturality of the *iso* with the one-place naturality of an individual `β`.

#### 2. The adjunction, as a hom-set iso

`Free ⊣ U`. Spelled as the hom-set iso (CTFP §3.2, "Adjunctions and Hom-Sets", `C(L d, c) ≅ D(d, R c)`, natural in both):

$$\mathbf{Mon}(\,\mathrm{Free}\,f,\; m\,)\;\;\cong\;\;\mathbf{End}\,(\,f,\; U\,m\,)\;=\;\mathrm{Nat}(f,\,m)$$

Read the two sides:

- **Right side `Nat(f, U m)`**: a single natural transformation `forall x. f x -> m x`. In Haskell a `RankNTypes` argument — a one-step interpreter saying *how to run one layer of the syntax functor `f` inside the target monad `m`*. Call it `β`. (In the algebraic-effects reading: `f` is a signature of operations, `β` is a *model* / *handler* choosing a meaning for each.)
- **Left side `Mon(Free f, m)`**: a *monad morphism* — a structure-preserving interpreter of the **entire** free program `Free f a`.

`foldFree` **is the right-to-left direction of this iso**: it takes the one-layer `β` and returns the whole-program monad morphism.

```haskell
foldFree :: (Functor f, Monad m) => (forall x. f x -> m x) -> Free f a -> m a
foldFree _ (Pure a)  = pure a
foldFree β (Free fx) = β fx >>= foldFree β
```

The inverse direction is precomposition with the **unit** `liftF`:

```haskell
liftF :: Functor f => f a -> Free f a
liftF = Free . fmap Pure        -- η_f : f ⇒ U(Free f), "embed one syntax layer (the generators)"
```

#### 3. The GENERAL proof of naturality (not a single element-chase)

Write `Φ : Nat(f,m) → Mon(Free f, m)`, `Φ(β) = foldFree β`, and `Ψ` for its candidate inverse `Ψ(h) = h . liftF`.

**(a) `Ψ ∘ Φ = id`** — holds for **any** `β`, no laws on `β` required. Compute `foldFree β . liftF` on `fx :: f x`:

```
foldFree β (liftF fx)
  = foldFree β (Free (fmap Pure fx))
  = β (fmap Pure fx) >>= foldFree β
  = fmap Pure (β fx) >>= foldFree β        -- NATURALITY of β (its own free theorem)
  = β fx >>= (foldFree β . Pure)           -- fmap u w >>= h  =  w >>= (h . u)
  = β fx >>= pure                          -- foldFree β (Pure a) = pure a
  = β fx                                    -- right-unit law of m
```

This is the **left triangle identity** `U(foldFree β) ∘ η_f = β`. The two **load-bearing** ingredients are the *naturality of `β`* (the one place the inner `forall x` is load-bearing) and the *right-unit monad law of `m`*; the intermediate rewrite `fmap u w >>= h = w >>= (h . u)` is the standard derived fmap/bind identity (a consequence of `m`'s monad laws, the same one cited explicitly in the fusion and bind proofs below). Parametricity supplied the naturality; `m`'s own algebra supplied the unit law and the derived identity.

**(b) `Φ ∘ Ψ = id`** — the load-bearing direction, and the one that needs **induction, not a free theorem**. Given a monad morphism `h : Free f ⇒ m`, show `foldFree (h . liftF) = h`. Structural induction on `Free f a`:

- `Pure a`: `foldFree (h.liftF) (Pure a) = pure a`. Since `h` is a monad morphism, `h (Pure a) = h (return a) = return a = pure a`. ✔
- `Free fx`: `Free fx = liftF fx >>= id`-style decomposition; `h` preserves `>>=`, so the `Free` case is discharged using `h`'s commutation with `join`/`>>=` and the induction hypothesis on the subtree. ✔

> **House Rule, stated loudly.** Step (b) uses the *monad-morphism property of `h`* (commutes with `return` and `>>=`). **Parametricity alone does not give you this.** Parametricity gives the naturality square for the polymorphic shape; it does **not** give the monad-morphism laws, and it does **not** give uniqueness. Those are the universal property, proved by induction. This is the same scar as Lesson 0007: the type proves the bijection's *shape*, never the *laws*.

#### 4. Naturality of the iso in `m`, and the failure of the single dual

**Naturality in `m`.** For a monad morphism `k : m ⇒ n`, the square commutes:

```
        Φ_m
Nat(f,m) ───────▶ Mon(Free f, m)
   │                     │
 (k∘·)               (k∘·)
   ▼                     ▼
Nat(f,n) ───────▶ Mon(Free f, n)
        Φ_n
```

i.e. `k . foldFree β = foldFree (k . β)`, by induction (Pure: `k (pure a) = pure a`; Free: `k` distributes over `>>=`). This square — **interpreters compose along the target** — is the categorical content of "re-targeting commutes." Naturality in `f` (precompose a NT `α : f ⇒ g`) is `hoistFree`; see §iii and the fusion law `foldFree β ∘ hoistFree α = foldFree (β ∘ α)`.

**Where it is iso, and the single dual that is NOT.** The iso is genuine — `Φ`, `Ψ` mutually inverse, natural in both variables — **precisely because `Free f` is free**: the universal property supplies both existence and uniqueness of the extending monad morphism. Now watch the dual break:

- Dualise *the left slot only* and ask for *arbitrary* natural transformations `Free f ⇒ m` instead of monad *morphisms*: the bijection **shatters**. `Nat(Free f, m)` is strictly larger than `Nat(f, m)` — there are natural maps out of `Free f` that ignore `pure`/`join`, with no `β` generating them. The iso lives in `Mon`, not in `End`. Forgetting the monad laws on the target loses the universal property.
- Dualise *the variance of `m`* and ask whether `Nat(U m, f)` (contravariant in `m`) could play the right-hand side: it cannot — it is not even pointing the right way. The adjunction `Free ⊣ U` forces `f ⇒ U m`, not `U m ⇒ f`. There is no total natural inhabitant of `(forall x. m x -> f x) -> (forall x. Free f x -> m x)`: you would have to run an `f`-action backwards, and nothing in `f` lets you.
- The adjunction is **not an equivalence**. `Free` and `U` are not inverse; `U ∘ Free` is the (nontrivial) free-monad *monad* on `End(C)`, not the identity. Concretely, the **counit** `ε_m = foldFree id : Free(U m) ⇒ m` (`retract`) is *not* invertible — there is no general `m ⇒ Free(U m)` (CTFP §3.2: adjunction is weaker than equivalence). `retract` needs `f = U m` *already a monad* and is a single one-way morphism, not an iso.

#### 5. Adjacent notions as first-class material

**(i) Monads = monoids in `[C,C]` (Mac Lane's slogan, CTFP §3.6).** `(End(C), ∘, I)` is a **strict** monoidal category: tensor = endofunctor composition, unit = identity functor `I`, laws strict (no associator). A **monoid** in it is an endofunctor `T` with `η : I ⇒ T` and `μ : T∘T ⇒ T` obeying the monoid (= monad) laws. The part parametricity *does* give is their naturality squares; for `g : a → b`:

```
η:   a ─g→ b           μ:   T(T a) ─T(Tg)→ T(T b)
     │     │                 │                │
   η_a   η_b               μ_a              μ_b
     ▼     ▼                 ▼                ▼
   T a ─Tg→ T b            T a ──── Tg ────▶ T b
```

`Free f` is the **free monoid** on the object `f` of this monoidal category — the precise lift of "`[a]` is the free monoid on the set `a`" (CTFP §3.3: `Mon(Fx,m) ≅ Set(x,Um)`). `Pure` is `η`; `Free`-nesting is generated word-concatenation; `μ` (`join`) flattens nested programs.

**(ii) Unit / counit / triangle identities (CTFP §3.2).** `η_f = liftF`. The counit `ε_m = retract = foldFree id`. The two triangles `ε_{Free f} ∘ Free(η_f) = id` and `U(ε_m) ∘ η_{Um} = id` are the coherence behind "lift then interpret = interpret." The canonical right-adjunct formula falls out:

$$\mathrm{foldFree}\,\beta \;=\; \varepsilon_m \;\circ\; \mathrm{Free}\,\beta$$

— **counit after functor-action** — runnable as `foldFreeViaCounit β = retract . hoistFree β`.

**(iii) Initial-algebra semantics — `foldFree` IS a catamorphism.** `Free f a ≅ μX. (a + f X)`, the initial algebra of `B a X = a + f X`. The catamorphism out of it with algebra `alg : a + f r → r` is the unique `B`-algebra map. Choosing `r = m a`, `alg = (pure ||| (join . β))` reproduces `foldFree β` *exactly*:

```haskell
foldFree β = cataFree pure (\fmr -> β fmr >>= id)   -- (join . β)
```

So `foldFree` and `foldr` are the same unique-arrow-out theorem at two heights. Initiality *is* why uniqueness holds.

**(iv) Kleisli & Eilenberg–Moore (CTFP §3.9).** Every adjunction generates a monad `T = U∘Free` with `μ = U ε Free`. The Kleisli category `C_T` (free `T`-algebras) is the *initial* resolution; Eilenberg–Moore `C^T` (all `T`-algebras `(a, h : T a → a)`) is the *terminal* one. A `foldFree β` is exactly a choice of EM-algebra structure for the syntax: the interpreter *is* the evaluator `T a → a`, one constructor at a time. (Compare Lesson 0007's `view`/`over` as `Const`/`Identity` instantiations — here the dial is *which algebra you fold with*.)

**(v) Lawvere theories & algebraic effects (CTFP §3.14).** A signature functor `f` presents an algebraic theory; `Free f` is its **term monad** (free model). `β : f ⇒ m` is a *model* / *handler*; `foldFree β` is the unique homomorphism term-algebra → model. This is the categorical underpinning of **effect-handler** style (Plotkin–Power): program = syntax, handler = `β`, running = `foldFree`.

**(vi) `hoistFree` and two-variable functoriality.** `hoistFree :: Functor g => (forall x. f x -> g x) -> Free f a -> Free g a` is `Free` acting on a morphism of `End(C)` — naturality in `f`, covariant in the signature. The fusion law `foldFree β ∘ hoistFree α = foldFree (β ∘ α)` (proof by induction, uses naturality of `α`, naturality of `β`, the monad law `fmap u w >>= h = w >>= (h . u)` of `m`, and the IH — **four ingredients, only two of them free**) is the engineering invariant "translate-then-interpret = interpret-through-the-composite."

#### 6. One honest worked element-chase (for Arnold)

Take `f = Maybe`, target `m = []`, `β = maybeToList :: Maybe x -> [x]` (a genuine NT, Lesson 0005). Program `p = Free (Just (Free (Just (Pure 7)))) :: Free Maybe Int` — "two `Just` layers around `7`":

```
foldFree β p
 = β (Just (Free (Just (Pure 7)))) >>= foldFree β        -- Free case
 = [ Free (Just (Pure 7)) ] >>= foldFree β               -- maybeToList (Just x) = [x]
 = foldFree β (Free (Just (Pure 7)))                     -- (>>=) on singleton list
 = β (Just (Pure 7)) >>= foldFree β
 = [ Pure 7 ] >>= foldFree β
 = foldFree β (Pure 7)
 = pure 7 = [7]
```

Now the **uniqueness / test⇒prod** check, concretely. Define a *second* interpreter `β'` that also sends `Just x ↦ [x]`, `Nothing ↦ []` — i.e. `β' = β` on every constructor. The chase above used **only** the value of `β` on each `Just`/`Nothing` layer and the monad laws of `[]`; it never inspected `β` anywhere else. So `foldFree β' p = [7]` too — *necessarily*, for this `p` and every other. Pin the generators, and the universal property pins the whole. Arnold is satisfied: the abstraction earns its keep on a concrete term.

---

### iii. The complete Haskell module

The consolidated module appears in the dedicated field. Required pragmas: `{-# LANGUAGE RankNTypes, DeriveFunctor, ScopedTypeVariables, FlexibleContexts #-}`. `FlexibleContexts` is genuinely needed: the `prop_*` signatures carry constraints like `Eq (m x)`, `Eq (m a)`, `Eq (Free h a)` — a class applied to a non-atomic type — which Haskell2010 rejects without it. It is type-correct by hand (no compiler available on this box — NOTES.md confirms; offer **play.haskell.org** to run it). It contains: `Free` (with hand-written `Functor`/`Applicative`/`Monad`), `liftF` (= η), `foldFree` (the right-adjunct), `toFold`/`fromFold` (the hom-iso pair), `retract` (= ε), `foldFreeViaCounit` (the `ε ∘ Free β` factorisation), `hoistFree` (= `Free` on arrows), `cataFree` (the initial-algebra view), the `Codensity` improvement (`reflect`/`improve`), a `TeletypeF` algebraic-effects signature to chase, and the **QuickCheck laws** — separated honestly into the *one free theorem* (`prop_foldFree_natural`) and the *proved-by-induction* properties (`prop_morphism_pure`, `prop_morphism_bind`, `prop_iso_left`, `prop_iso_right`, `prop_hoist_fold_fusion`, `prop_cata_eq_fold`, `prop_improve_reflect`). The headline law to QuickCheck:

```haskell
-- compute-then-convert  ==  convert-then-compute   (the fusion invariant)
prop_hoist_fold_fusion β α t =
  (foldFree β . hoistFree α) t == foldFree (β . α) t
```

A green `prop_hoist_fold_fusion` over random programs is simultaneously the *soundness certificate* for fusing a relabel pass into an interpreter (§iv) and the *exact regression test* that catches a non-natural handler.

---

### iv. The software-engineering case study

**System.** A command-sourcing / workflow engine. Business logic is written **once** as a pure program in a small DSL, reified as data:

```haskell
data InstrF k
  = ReadKey  Key     (Val -> k)
  | WriteKey Key Val k
  | Emit     Event   k
  deriving Functor

type Program = Free InstrF
```

Two kinds of arrow act on it: **relabel/optimisation passes** `α : InstrF ⇒ InstrF` lifted by `hoistFree` (covariant, structure-only — they cannot read across instructions), and **interpreters** `β : InstrF ⇒ U m` handed to `foldFree`.

**The load-bearing invariant.** For a program `p`, relabel `α`, interpreter `β`:

```
                 hoistFree α
   Program  ───────────────────▶  Program
      │                               │
      │ foldFree (β . α)              │ foldFree β
      ▼                               ▼
    m a   ◀═══════════ EQUAL ═══════════ m a

        foldFree β . hoistFree α  =  foldFree (β . α)        -- (★)
```

In domain words: *optimise the whole program then interpret* is **observationally identical** to *interpret with the rewrite folded into each handler*. (★) is the proof — by induction; ingredients: naturality of `α`, naturality of `β`, the monad law `fmap u w >>= h = w >>= (h . u)`, the IH. Claiming "(★) holds by a free theorem" over-claims: the free theorem is **one of four** ingredients.

**The bug naturality forbids — green unit tests, red integration.** An engineer wants `WriteKey` idempotent within a program, and implements it *inside the interpreter* by keeping a side `IORef (Set Key)` and **branching on history**:

```haskell
runDedup :: IORef (Set Key) -> InstrF (IO a) -> IO a
runDedup seen (WriteKey k v next) = do
  s <- readIORef seen
  if k `member` s then next                       -- looks at ACCUMULATED state
                  else modifyIORef seen (insert k) >> realWrite k v >> next
runDedup _    (ReadKey k f)  = realRead k >>= f
runDedup _    (Emit e next)  = realEmit e >> next
```

It still has type `InstrF (IO a) -> IO a`, so `foldFree (runDedup ref)` *type-checks*. But the dedup decision depends on *what ran before* — it is **not a per-instruction function of the instruction alone**. It is not a genuine natural transformation at the program level, and **(★) fails for it**.

- **Unit tests pass.** Each handler branch in isolation is fine: "second identical write skipped" ✔, "read returns stored value" ✔, "emit fires" ✔. No naturality counterexample lives inside a single instruction.
- **Integration fails.** Production turns on `coalesce :: InstrF ⇒ InstrF` plus a tree reorder the team believes is safe *because they believe (★)*. After `hoistFree coalesce` and the reorder, the *order of writes hitting the dedup handler changes*. Now `foldFree (runDedup ref) (hoistFree coalesce p) ≠ foldFree (coalesce-aware single-step) p`: a write that was a duplicate is now first (or vice-versa), so a different subset is suppressed. Symptom: **intermittent missing/duplicated writes that appear only with the optimiser on, only on programs with ≥2 writes to the same key in a reorderable region** — the textbook "works in staging, corrupts data in prod."

**The fix** is to put dedup where it belongs: either an honest tree-rewriting pass `dedup :: Program a -> Program a` (operating on the whole `Free` tree, where reordering is reasoned about) or enrich the instruction set so the interpreter stays a true `forall x. InstrF x -> m x`. Then (★) holds and the optimiser is sound.

**The refactor (★) licenses, and the audit trail in the type.** A two-stage pipeline `foldFree β . hoistFree α` allocates a whole intermediate `Program` tree per request. (★) licenses fusing it to a single pass `foldFree (β . α)` — *provably* observationally identical, not a hopeful optimisation. To make the §bug physically unrepresentable, make naturality the *only* thing the public handler API can express:

```haskell
newtype Handler f m = Handler { runHandler :: forall x. f x -> m x }   -- RankNTypes
compileWith :: Monad m => Handler InstrF m -> Program a -> m a
compileWith (Handler h) = foldFree h
```

The `forall x. f x -> m x` *is* the audit trail: parametricity guarantees naturality, so (★) is available for **every `Handler` that compiles** — the fusion is sound by construction. `runDedup` cannot be wrapped without its `IORef`-of-history leaking into the type and breaking the `forall x`. (Same shape in a compiler front-end: `α` = desugaring, `β` = codegen into `Codegen`; (★) says *desugar-then-codegen = codegen-with-desugaring-fused*, licensing pass fusion, with the identical bug if codegen peeks at previously-emitted IR.)

**The asymptotic caveat — where the iso costs you, and Codensity fixes it.** The iso is about *which* arrows exist; it says nothing about *cost*. Naïve `Free` has **quadratic `>>=`**: `Free fa >>= k = Free (fmap (>>= k) fa)` walks to every leaf, so a left-nested chain `((p >>= k1) >>= k2) >>= …` re-traverses the growing spine — `O(n²)`, the monadic twin of left-nested `(++)` / `foldl (++)` / repeated `snoc`. The fix is the **Codensity monad** `Codensity m a = forall b. (a -> m b) -> m b` (the right Kan extension `Ran_m m`), whose `>>=` is *continuation composition* — `O(1)` per bind, `O(n²) → O(n)`. The bridge to material the course owns is the **Yoneda/CoYoneda collapse** of Lesson 0006: `forall b. (a -> b) -> g b ≅ g a` via `\t -> t id`; here `improve = \t -> t pure` is the Kleisli-flavoured analogue, `reflect ma = Codensity (ma >>=)` the embedding. The round-trip we actually discharge here is `improve . reflect = id`, which is just `m`'s **right-unit law** — *one leg* of the full Codensity ≅ iso; the other leg `reflect . improve = id` is the parametricity half, which we do not chase in this room. Crucially **the universal property and `foldFree` are unchanged** — same arrows, same iso; only the *representation* on which `>>=` runs changes. The referee's demand: prove `reflect` is a **monad morphism** (so the speedup is observably the same program) — which is, once more, an instance of the §ii uniqueness.

---

### v. The cross-field web

Every entry is the *same arrow*: **the unique structure-preserving map out of a freely-generated object, determined by where it sends the generators** — a left adjoint to a forgetful functor, with `foldFree` as its hom-iso.

- **Universal algebra (the prototype).** Free group `F(S)` on a set `S`: every set-map `S → G` extends *uniquely* to a homomorphism `F(S) → G`. Literally `Free ⊣ U`, `U : Grp → Set`; `foldFree` = "define a homomorphism by its values on generators."
- **Linear algebra.** Free vector space on a basis `B`: a linear map is *uniquely* determined by its action on basis vectors. `Free ⊣ U`, `U : Vect → Set`; "extend by linearity" **is** `foldFree`.
- **Initial-algebra semantics (one level down).** `foldr` / catamorphism is the unique `F`-algebra map out of the *initial* algebra `μF`; `foldFree` is the same uniqueness for the *free monad*. Initial algebra : endofunctor :: free monad : pointed endofunctor.
- **Syntax → semantics.** A homomorphism out of a free term algebra (an AST interpreter) is fixed by its action on each constructor; "evaluation = unique extension of the meaning of primitives" is `foldFree` over the signature functor.
- **Algebraic effects & Lawvere theories.** An effect handler is a model of an algebraic theory; the free model is `Free f`; *running* a program is the unique homomorphism free-model → chosen-model `m` (Plotkin–Power). `foldFree` is the handler-application theorem.
- **Eilenberg–Moore / Kleisli.** An `m`-algebra `m a → a` is exactly the data to fold `Free`-style; the comparison functor into EM is the universal one.
- **Probability / measure.** Free convex space (Giry-monad algebras): an "expectation" is the unique affine map extending point-evaluations — folding a probabilistic program against a measure is `foldFree`.
- **Homological algebra.** Maps out of free/projective modules are determined on generators; the **connecting homomorphism** of a short exact sequence is the unique map the universal property of the free resolution forces. The dual (injective/cofree resolutions) mirrors `Cofree`.
- **Automata / dynamical systems (the variance-flipped dual).** A coalgebra `c → f c` unfolds to the unique map into the *cofree* comonad `Cofree f` (behaviour semantics) — `U ⊣ Cofree`, the exact dual of `foldFree`, and the reason the "single dual" of §ii.4 is not natural.
- **Lie theory (Arnold would insist).** The universal enveloping algebra `U(g)`: every Lie-algebra map `g → A` extends uniquely to an associative-algebra map `U(g) → A`. `Free ⊣ U` for `U : Assoc → Lie`; the PBW basis is the "spine" of the free object; folding against a representation is `foldFree`.
- **Logic / proof theory.** A free deductive system over axioms: a model is the unique structure-preserving extension of the assignment of truth-values to atoms (Lindenbaum–Tarski as a free object); soundness is functoriality of that fold.
- **MapReduce.** `foldMap`/`mconcat` over the free monoid (lists) is the degenerate `foldFree`; "combine = monoid homomorphism" is the uniqueness that makes parallel re-association *provably* equal to the serial fold.

---

### vi. Arnold problems

See the dedicated `problems` field. House rules in force throughout: name source/target/variance of every functor; distinguish ⇒ from ≅; parametricity gives the naturality square and *nothing else*; every law/uniqueness/morphism claim is a *separate* induction; no slogan without a discharge.

---

### vii. Read next

- **Free ⊣ U, the source of everything:** Mac Lane, *CWM*, **Ch. IV §IV.1–IV.2** (adjoints, triangle identities, hom-set naturality) and **§VI.1–VI.2** (monads = monoids in an endofunctor category; EM & Kleisli) — the canonical statement of the triangles used in Problems 1 and 4.
- **CTFP (Milewski), local `.tex` homes:** the **Free Monoids / Free Monads** chapter (the `Free f` construction + its universal property), paired with the **Adjunctions** chapter (`Free ⊣ U`) and the **Monads = monoids in `[C,C]`** chapter (`η`/`μ` as NTs and their squares). Cross-link this course's **NT card** (`reference/natural-transformations.html`) and **Yoneda card** (`reference/yoneda.html`) — Problem 6's Codensity improvement is Yoneda/`Ran` cashed out.
- **The asymptotic improvement (Problem 6), primary source:** Janis Voigtländer, *"Asymptotic Improvement of Computations over Free Monads"* (MPC 2008) — the `Codensity`/`reflect`–`reify` `O(n²)→O(n)` result, proved. Companions: Kmett's `Control.Monad.Codensity` (`kan-extensions`) and `Control.Monad.Free` / `Control.Monad.Free.Church` (`free` — the Church-encoded fast `foldFree`).
- **Algebraic effects (the Lawvere-theory web entry):** Plotkin & Power, *"Algebraic Operations and Generic Effects"* (2003); Wu/Schrijvers/Hinze, *"Effect Handlers in Scope"* (2014). Haskell incarnation: `freer-simple` / `polysemy` interpreters are `foldFree`-shaped folds.
- **Initial-algebra ↔ free-monad rhyme:** Bird & de Moor, *Algebra of Programming*, **Ch. 2–3** (catamorphisms as unique algebra maps) — read *immediately before* this so "`foldr` is `foldFree` one level down" lands as an equation, not a slogan.
- **Yukita home:** Yukita's intro does **not** reach free monads or adjunctions (stops near Yoneda; confirmed in NOTES.md). So this room is **CTFP- and Mac-Lane-grounded**, not Yukita-grounded — query the NotebookLM Yukita notebook for "adjunction" / "monad as monoid" coverage before leaning on it for a second voice.
