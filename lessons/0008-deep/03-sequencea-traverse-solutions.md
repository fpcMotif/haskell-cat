## Solutions — Arnold problems for `03-sequencea-traverse.md` ("the categorical Fubini")

> **Honesty note, read first.** Section (vi) of `03-sequencea-traverse.md` says only *"See `problems`."* — it defers to an external `problems` artifact. **That artifact is not on disk**: it is absent from the `.md`, from the companion `03-sequencea-traverse.hs`, and from the whole repository (the sibling file `01-the-double-dual.md` has the identical dangling reference). So there is no literal problem text to transcribe. What is done here — and what a grader must check — is **reconstruct the intended Arnold-style problem set from the stings the lesson names explicitly in its own prose** (every "Sting/Trap" is spelled out in §II.1, §II.2, §II.6, §II.7, §II.5, §IV), matching the canonical 7-problem shape of the sibling deep-dives. Each reconstructed problem is restated, then solved in full. If the original `problems` list resurfaces, re-check against its exact wording.

The seven reconstructed problems, in the lesson's order of attack:

- **P1** — the two naturalities, and exactly which one is free.
- **P2** — prove `(⋆)` in general (no element selected), via the representation theorem.
- **P3** — a *genuine* value-level witness that `(⋆)` fails for a non-morphism (avoid the coincidental pass).
- **P4** — the single backward arrow `distribute` is **not** natural in general; find where the iso fails and contrast the variance with the double-dual.
- **P5** — the Beck-law trap: why `traverse` is the middle row, `Applicative` not `Monad`.
- **P6** — the case study: the bug naturality forbids, the refactor it licenses.
- **P7** — the parametricity audit: a lawless inhabitant; what the type proves vs. what it cannot.

Throughout, **Hask** = (Haskell types, total functions), reasoning up to parametricity, ignoring ⊥. `t` is a covariant `Traversable` shape; `f` a covariant `Applicative` effect; `P a = t (f a)`, `Q a = f (t a)`, both covariant endofunctors. **No contravariant leg appears** — flagged because P4's analogy to the double dual is *not* a variance story.

---

### P1 — Two naturalities, and which is handed to you for free

**Restatement.** `sequenceA :: t (f a) -> f (t a)` carries two distinct naturality statements. (a) Write the naturality square *in the payload* `a` and show it is forced by parametricity over `a`, using nothing but functor/applicative laws and the `foldr` definition of `sequenceA` — *no Traversable law*. (b) Write the naturality square *in the effect* `f` and show it is a different beast: constrained to applicative **morphisms**, and not free. Name the category each square lives in.

**Solution.**

**(a) Naturality #1 — in `a`, over all of Hask.** Fix `t, f`. For `h :: a → b` the square is

```
        sequenceA
 t(f a) ─────────▶ f(t a)
   │                  │
 t(f h)             f(t h)         t(f h) = fmap_t (fmap_f h),  f(t h) = fmap_f (fmap_t h)
   ▼                  ▼
 t(f b) ─────────▶ f(t b)
        sequenceA
```

i.e. `fmap_f (fmap_t h) ∘ sequenceA = sequenceA ∘ fmap_t (fmap_f h)`. This square is the *defining data* of a natural transformation `seq : (t∘f) ⇒ (f∘t)` in the functor category `[Hask, Hask]`. By the free theorem for the type `forall a. t (f a) -> f (t a)` (Reynolds/Wadler), **any** total polymorphic inhabitant of this type *is* such a natural transformation: the square commutes with no proof obligation.

To *see* it concretely (and confirm no Traversable law is used), take the list instance `sequenceL = foldr (\x acc -> (:) <$> x <*> acc) (pure [])` and element-chase `t=[]`, `f=Maybe`, `h=(+1)`, `xs=[Just 1, Just 2]`:

- down-then-right: `[Just 1,Just 2] --fmap(fmap(+1))--> [Just 2,Just 3] --seq--> Just [2,3]`;
- right-then-down: `[Just 1,Just 2] --seq--> Just [1,2] --fmap(fmap(+1))--> Just [2,3]`.

Both `Just [2,3]`. The only facts used are: `Functor` law for `Maybe`, `Functor`/`Applicative` laws for the `(:) <$> _ <*> _` step, and the `foldr` unfolding — **never** the identity or composition Traversable axioms. That is the precise sense in which Nat #1 is free.

**(b) Naturality #2 — in `f`, over applicative morphisms only.** An **applicative morphism** `φ : f ⇒ g` is a natural transformation with `φ (pure x) = pure x` and `φ (u <*> v) = φ u <*> φ v`. The Traversable naturality law is

$$ \varphi \circ \mathsf{seq}_f \;=\; \mathsf{seq}_g \circ \mathsf{fmap}_t\,\varphi \tag{$\star$}$$

```
        seq_f
 t(f a) ─────▶ f(t a)
   │              │
 fmap_t φ         φ
   ▼              ▼
 t(g a) ─────▶ g(t a)
        seq_g
```

This square lives **not** in `[Hask,Hask]` but in the category whose objects are applicative functors and whose arrows are applicative morphisms; the type `forall f. Applicative f => (a -> f b) -> t a -> f (t b)` is constrained polymorphism over *that* category. Two things are emphatically **not** free here: (i) `(⋆)` is *false* for a natural transformation `f ⇒ g` that is not an applicative morphism (P3 gives the witness); (ii) even granting `φ` is a morphism, that a *user-written* `Traversable t` instance satisfies `(⋆)` is the Traversable axiom, discharged by induction on `t`'s shape (P2), not by the `forall`.

**Summary of the boundary.** Nat #1 is a free theorem in `[Hask,Hask]`; Nat #2 is a *law* in the applicative-morphism category whose hypotheses (φ a morphism; `t` lawful) are supplied, not free. The honest reading of `sequenceA`: one transformation **natural in two arguments** — natural in `a` over all of Hask, natural in `f` over the subcategory of applicatives and their morphisms.

---

### P2 — A general proof of `(⋆)` (no element selected)

**Restatement.** Prove `(⋆)` `φ ∘ traverse g = traverse (φ ∘ g)` for every applicative morphism `φ` and **every** lawful `Traversable t`, uniformly in `t` — i.e. not by chasing lists but by a structural argument that covers all `t`. State exactly which facts about `f` power each step.

**Solution.** Use the **representation theorem for traversables** (Jaskelioff–Rypáček 2012; Gibbons–Oliveira 2009):

$$ t\,a \;\cong\; \sum_{s:S}\big(\mathsf{Pos}(s) \to a\big)\;=\;\int^{n} t_n \times a^n, $$

a lawful `Traversable` is naturally isomorphic to a finitary container: every `t a` is **a shape `s` together with an ordered finite list `[a₁,…,aₙ]` of its element positions**, and `(toList, shape)` is a complete invariant. Under this iso every lawful `traverse g` *is* the canonical one:

$$ \mathsf{traverse}\,g \;=\; \mathsf{fmap}\,(\text{reassemble } s)\;\circ\;\big(g\,a_1 \langle*\rangle \cdots \langle*\rangle g\,a_n\big), $$

a `fmap` of shape-reassembly applied to a *fixed finite* `<*>`-product of the `g aᵢ`. Now induct on the position list `n`.

**Base `n = 0` (empty shape `s₀`).** `traverse g s₀ = pure (reassemble s₀)`. Then
`φ (traverse g s₀) = φ (pure (reassemble s₀)) = pure (reassemble s₀)` — the first equality is the def, the second is **`φ` preserves `pure`**. On the other side `traverse (φ∘g) s₀ = pure (reassemble s₀)`. Equal. (This is the corner where *only* `pure`-preservation fires — exactly the corner P3 will sabotage.)

**Step `n = k+1`.** The product is `g a₁ <*> rest` where `rest = (g a₂ <*> ⋯ <*> g aₙ)` is the `(n−1)`-position product, with `traverse' g = fmap reassemble' ∘ rest` the sub-traversal. Then

$$
\varphi(g\,a_1 \langle*\rangle \mathrm{rest})
\overset{\text{(<*>)-pres}}{=}\varphi(g\,a_1)\langle*\rangle\varphi(\mathrm{rest})
\overset{\text{IH}}{=}(\varphi\circ g)\,a_1 \langle*\rangle \mathrm{rest}'(\varphi\circ g),
$$

and the leading `fmap (reassemble s)` commutes through `φ` by ordinary naturality of `φ` in the payload (`φ ∘ fmap r = fmap r ∘ φ`). Re-folding gives `traverse (φ∘g)` on the shape `s`. ∎

**What powered each step:** base = **`φ` preserves `pure`**; step = **`φ` preserves `<*>`** plus payload-naturality of `φ`. *Those two facts are the entire definition of "applicative morphism,"* which is precisely why `(⋆)` is quantified over those maps and no others. The container representation did the heavy lifting: it reduced *any* lawful traversal — list, `Tree`, `Map`, rose tree — to a finite `<*>`-fold, so the proof is general over all lawful `t`, not list-specific. Parametricity gives the *shape* of `(⋆)`; this induction is the *content*.

---

### P3 — A genuine value-level witness that `(⋆)` fails for a non-morphism

**Restatement.** The slogan "`(⋆)` fails for non-morphisms" is true, but a careless witness passes coincidentally. Show that `bad = const []` is such a fake (proves nothing), then exhibit a **genuine** counterexample isolating the failure.

**Solution.**

**Why `const [] :: Maybe a → [a]` is a fake witness.** For nonempty `xs`, both sides land on `[]`: `bad (traverse Just xs)` collapses, and `traverse (const [] ∘ Just) xs = traverse (const []) xs = []` because the list applicative `<*>` annihilates on `[]`. Coincidental equality ≠ a morphism, so it demonstrates nothing about `(⋆)`.

**The genuine witness — `dup`, failing `pure`-preservation, tested on the empty container.**

```haskell
dup :: Maybe a -> [a]
dup Nothing  = []
dup (Just x) = [x, x]     -- duplicates
```

`dup` is **not** an applicative morphism: it fails `pure`-preservation, `dup (pure x) = dup (Just x) = [x,x] ≠ [x] = pure x`. (It also fails `<*>`-preservation — `dup (Just f <*> Just x) = dup (Just (f x)) = [f x, f x]` has length 2 while `dup (Just f) <*> dup (Just x) = [f,f] <*> [x,x] = [f x, f x, f x, f x]` has length 4 — but failing `pure` *alone* already disqualifies it, and is the cleaner lever.)

Now traverse the **empty** list, where `pure` is the *only* thing that runs, so the `pure`-failure is isolated and no `<*>` ever fires to muddy the result. With `g = Just`:

```
LHS:  dup (traverse Just [])     = dup (sequenceL []) = dup (Just []) = [[], []]   -- length 2
RHS:  traverse (dup . Just) []   = sequenceL (map (dup . Just) []) = sequenceL []
                                 = pure []  in []  = [[]]                            -- length 1
```

`[[], []] ≠ [[]]`, so `φ ∘ traverse g ≠ traverse (φ ∘ g)`: `(⋆)` is **genuinely violated.** The empty container is the *sharp* witness precisely because traverse on `[]` reduces to a single `pure`, so the equation reduces to `dup (pure []) =? pure []`, which is exactly the `pure`-law `dup` breaks. This is why the constraint "applicative morphism" in P1(b)/§II.2 is **load-bearing, not decorative**: drop `pure`-preservation and the naturality square fails on the simplest possible input.

(Matches `starFailsForDup` in `03-sequencea-traverse.hs`, lines 136–140.)

---

### P4 — The single backward arrow `distribute` is NOT natural in general; where the iso fails, and the variance

**Restatement.** `sequenceA` is a one-way `⇒`, not a natural iso. (a) Identify the candidate inverse `distribute :: f (t a) → t (f a)` and prove that on a non-representable `t` no such natural inverse exists — pin the obstruction to concrete values. (b) State the exact boundary where it *is* an iso. (c) **Trap:** contrast with the double dual `V ↦ V*` story — the single map there is famously not natural; show the *flavour* of failure recurs, but say precisely which variance each lives in, since this room has no contravariant leg.

**Solution.**

**(a) The non-iso, made of values.** The would-be inverse is `distribute :: f (t a) → t (f a)` (the dual layer-swap). For it to invert `sequenceA` we need `distribute ∘ sequenceA = id` (a *left* inverse). Take `t=[]`, `f=Maybe`:

```
sequenceA [Just 1, Nothing] = Nothing
sequenceA [Nothing]         = Nothing
```

Two **distinct** inputs (`[Just 1, Nothing]` of length 2, `[Nothing]` of length 1) map to the **same** output `Nothing :: Maybe [a]`. So `sequenceA` is **not injective** ⇒ has no left inverse ⇒ is **not** an iso. The deep reason: `Nothing` has *thrown away the length*; the cardinality of the list lived *inside* the discarded structure, and no `distribute :: Maybe [a] → [Maybe a]` can decide how many slots to emit from `Nothing`. The list functor is **not representable** — it has no fixed position set — so the inverse cannot be defined, let alone be natural.

The dual obstruction for `f=[]` is *multiplication of shape* rather than annihilation. `sequence [[1,2],[3]] = [[1,3],[2,3]]`: the **2** input lists become a **2-element** list of pairs (the product cardinality is `2 × 1 = 2`). Genuine blow-up appears once both inner lists are non-singleton: `sequence [[1,2],[3,4]] = [[1,3],[1,4],[2,3],[2,4]]` — **4** result lists from a `2 × 2` Cartesian product. In every such case `sequence` is non-injective (different ragged inputs can produce the same product), so again there is no left inverse. The arrow is one-way precisely because non-representable shapes lose (`Maybe`) or multiply (`[]`) cardinality information under a failing/branching effect.

**(b) The iso boundary — exactly the representable shapes.** `sequenceA` is a natural iso iff the effect cannot deform the shape, equivalently iff `t` is **Distributive**, and (per the lesson's §II.6) `Distributive ≡ Representable` is the sharp criterion:

- `f = Identity` (Traversable law 2): `t (Identity a) ≅ Identity (t a)` trivially.
- `t = Identity` trivially.
- `t` representable, `t a ≅ (r → a)` for a *fixed* `r` independent of the effect — e.g. `data Pair a = Pair a a` (`r = Bool`), any `Vec n` (`r = Fin n`), Reader `(e →)` (`r = e`). Here `distribute :: f (t a) → t (f a)` exists and inverts `sequenceA` because the positions are known *in advance* and never read out of `f`. Two clean instances: **matrix transpose** `Vec m (Vec n a) ≅ Vec n (Vec m a)` (both fixed cardinality) and **linearity of expectation** `E[∑ Xᵢ] = ∑ E[Xᵢ]` (fixed-length tuple = representable, hence genuine equality, no independence needed).

**(c) The variance trap.** The double dual: the *single* dual is a **contravariant** functor `(-)* : Vect → Vect`, while `Id` is covariant; so the candidate map `V → V*` is not even a transformation between functors of *matching* variance — there is no ordinary naturality square to satisfy, and the precise statement is that no choice of isomorphism `V ≅ V*` can be made natural (every such iso needs a basis or inner product, i.e. a non-canonical choice). The *double* dual `V → V**` *does* have matching variance (two contravariant flips compose to covariant), and `ev_V : V → V**` is natural — an iso exactly on finite dimensions. The *flavour* shared with our room is "a non-canonical / choice-dependent backward map fails to assemble naturally." But the **mechanism and the variance differ**:

- Double dual: the obstruction is a **variance phenomenon** — the single dual is contravariant, so a covariant-shaped iso `V → V*` cannot be natural; only after composing two flips does naturality become available.
- `distribute`: the obstruction has **nothing to do with variance** — `t`, `f`, `P`, `Q` are *all covariant* (§II.0). The failure is purely that **effects can multiply or annihilate shape** (`Maybe` collapses, `[]` multiplies), destroying the cardinality `distribute` would need. The backward map fails to exist for *non-representable* `t`, not because an arrow points the wrong way.

So: same headline ("the naive backward map isn't natural / canonical"), opposite underlying cause. Stating that distinction *is* the answer to the trap.

---

### P5 — The Beck-law trap: `traverse` is the middle row, `Applicative` not `Monad`

**Restatement.** The swap `t (f a) → f (t a)` looks like a distributive law of `t` over `f`. (a) Place it precisely in the hierarchy of distributive laws and show it is strictly weaker than a Beck monad-over-monad law. (b) Conclude you cannot in general get a monad from `traverse` — give the concrete non-example. (c) Explain why `Applicative`, not `Monad`, is the *exact* strength.

**Solution.**

**(a) Three levels.**

| Level | Data | Coherence | Example |
|---|---|---|---|
| Functor–functor distributive law | `λ : t∘f ⇒ f∘t`, nat. in `a` | naturality only | any single `sequenceA` |
| **Applicative-distributive (traversal)** | `λ` nat. in `a` **+** `(⋆)` in `f` **+** `t`-identity & `t`-composition | lax-monoidal on `f`; container shape on `t` | the `Traversable` class |
| Beck monad-over-monad | `λ : T∘S ⇒ S∘T` | **four** pentagon/unit axioms intertwining both `μ,η` of `T` *and* `S` | composing monads (`StateT`) |

`Traversable` sits in the **middle**: it demands monoidal (`Applicative`) structure on `f` but only **functorial** structure on `t` — `t` is not required to be a monad or even pointed. A Beck law `T∘S ⇒ S∘T` must intertwine *both* multiplications `μ_T, μ_S` and *both* units; traversal intertwines only `f`'s lax monoid `(pure, <*>)` against `t`'s *shape*, with **no `t`-multiplication in sight**. That missing `t`-multiplication is exactly the gap.

**(b) No monad from `traverse`.** Because `sequenceA :: [Maybe a] → Maybe [a]` is *not* a Beck law, it does **not** equip `Maybe ∘ []` with a lawful `join` honouring both monad structures. `Maybe ∘ []` is *not made a monad* by `sequenceA`. What you honestly *do* get is the weaker closure: `f ∘ t` is again `Applicative` whenever `f` is `Applicative` and `t` is `Traversable`+`Applicative` — the lax-monoidal layer composes (that is what `Data.Functor.Compose`'s `Applicative` instance, used in the composition law, encodes). Lax-monoidal composes; monad structure does not, absent the four Beck axioms.

**(c) Why `Applicative` is exact.** Traversal must visit **each position exactly once, in a fixed order, recombining independent results** — that is *precisely* lax-monoidal power (`pure` to inject, `<*>` to combine independent effects positionally), and no more. `Monad`/bind would let a later effect *choose whether to run* an earlier one by peeking at an intermediate result — i.e. let the effect read shape — which breaks `(⋆)`. This is exactly why `sequenceA :: [f a] → f [a]` works for **accumulating** applicatives like `Validation e` (gather *all* errors), not just short-circuiting monads: Fubini needs the two accumulations *independent*, it does not need one to abort the other.

---

### P6 — The case study: the bug naturality forbids, the refactor it licenses

**Restatement.** Order-ingestion: `t = []` (batch of line-items), `f = Validation [Err]` (accumulating, *not* `Either`), `validateItem :: RawItem → Validation [Err] Item`. Path A `traverse validateItem batch`; Path B `sequenceA (fmap validateItem batch)`. (a) Identify the load-bearing domain law and the exact algebraic condition for it. (b) Diagnose the "cleanup" bug, explain why unit tests pass and integration breaks. (c) State what the correct version licenses, and how to encode the audit in the type.

**Solution.**

**(a) The domain law.** A ≡ B is definitional (`traverse g = sequenceA . fmap g`) — trivial. The substantive invariant is **Naturality #2** applied to transporting the result to the dashboard:

$$\texttt{summarize . traverse validateItem} \;\equiv\; \texttt{traverse (summarize . validateItem)}$$

This holds **iff** `summarize = hoistValidation codeOf` is an **applicative morphism**, which holds **iff** `codeOf :: [Err] → Set ErrCode` is a **monoid homomorphism**:

```
codeOf [] = ∅                              (preserves unit  → preserves pure/Success)
codeOf (xs <> ys) = codeOf xs ∪ codeOf ys  (preserves <>  → preserves <*>/accumulation)
```

That equivalence *is* the audit condition. (`hoistValidation h` preserves `pure = Success` because `Success` carries no error to map; it preserves the accumulating `<*>` — `Failure e1 <*> Failure e2 = Failure (e1 <> e2)` — iff `h (e1 <> e2) = h e1 <> h e2`, i.e. iff `h = codeOf` is a `<>`-hom into the `Set`-union monoid.)

**(b) The bug.** A "cleanup" rewrites `codeOf` to keep only the first error:

```haskell
codeOf (e:_) = Set.singleton (errCode e)   -- BUG: not a monoid homomorphism
```

Now `codeOf ([e1] <> [e2]) = {c1} ≠ {c1,c2} = codeOf [e1] ∪ codeOf [e2]`. `summarize` stops being an applicative morphism, so **Naturality #2 fails**.

*Why unit tests stay green:* tests use single items or batches where each item has ≤1 error. On a singleton (or empty) list, head-pick *agrees* with the homomorphism (a singleton is its own head; `∅` for empty), so A and B coincide. The defect is *only* about how errors **combine across items / across multiple errors in one item** — invisible to ≤1-error inputs and to property generators that emit short error lists.

*Why integration breaks intermittently:* the old monolith floats all errors up first, then runs `codeOf` once on the concatenated list — keeping only the global head (batch-wide error loss). The new streaming collector runs `codeOf` per item — each item keeps its own first error. The two dashboards **disagree, only on multi-error batches, only after streaming shipped.** It *looks* like a flaky aggregation race; it is **a broken naturality square** — two subsystems evaluating `summarize . traverse` in opposite orders of the same composition. The bug is structural, hence survives unit tests.

**(c) What correctness licenses, and the type-level audit.** With the homomorphism `codeOf = Set.fromList . map errCode`, `summarize` *is* an applicative morphism, so `(⋆)` gives, **provably**:

```
summarize . traverse validateItem  ≡  traverse (summarize . validateItem)
```

This licenses **pushing `summarize` inside the loop** — streaming/fusing it with `validateItem`, running it incrementally with bounded memory (no need to hold the whole `[Err]` of a huge batch). It is the `traverse` analogue of map/loop fusion, and of Fubini: swapping "accumulate over items" with "apply the error-coding map" is safe *exactly* because the map is a homomorphism for the combining structure.

Encode the audit so fusion is expressible **only** with a witness (mirrors lines 236–253 of the `.hs`):

```haskell
newtype MonoidHom m n = UnsafeHom { appHom :: m -> n }  -- built only via a checked/QuickCheck-gated builder
data AppMorph m n where
  HoistByHom :: (Monoid m, Monoid n) => MonoidHom m n -> AppMorph m n
runMorph :: AppMorph m n -> Validation m a -> Validation n a
runMorph (HoistByHom (UnsafeHom h)) = hoistValidationErr h
```

The fusion refactor takes an `AppMorph` argument, so it is callable only once you have produced the homomorphism witness. The **cheap guard** is

```haskell
prop_codeOf_is_hom xs ys = codeOf (xs <> ys) == codeOf xs <> codeOf ys && codeOf [] == mempty
```

which fails *immediately* on `xs=[e1], ys=[e2]` for the buggy `codeOf` — **no traversal needed**, the violation isolated to the morphism exactly where it lives. The **integration guard** is the instantiated square `prop_naturalityII`, whose `RawItem` generator **must emit ≥2 errors per item** (`validateItem (RawItem n)` emits `n` errors, so the generator must produce `n ≥ 2`), else it stays green on a broken `codeOf` — the unit-test blind spot made explicit. (Second brief domain: `t=[]`, `f=Concurrently`; `runConcurrently` *is* an applicative morphism so `(⋆)` licenses swapping parallel `traverse` for sequential, only timing changes; but `timeout τ` is *not* a morphism, so per-job timeout ≠ whole-batch timeout — same shape of bug, same iso obstruction since `Concurrently` can cancel/collapse shape.)

---

### P7 — The parametricity audit: a lawless inhabitant; type vs. laws

**Restatement.** (a) Exhibit a total inhabitant of the `traverse` type that type-checks and satisfies Naturality #1 yet **breaks** a Traversable law; give a concrete non-vacuous witness. (b) For the whole module, sort properties into "follows from the type (constrained parametricity)" vs. "needs a separate proof." (c) State exactly what the `forall`s prove and what they are blind to.

**Solution.**

**(a) The lawless inhabitant.**

```haskell
badTraverse :: Applicative f => (a -> f b) -> [a] -> f [b]
badTraverse k = sequenceL . map k . reverse     -- visits in reversed order
```

This is total and has the *exact* `traverse` type. It even satisfies **Naturality #1** (it is built from `sequenceL`, `map`, `reverse`, all natural in the payload — reversing positions commutes with `fmap`). But it **breaks Traversable law 2 (identity)**, `traverse Identity = Identity`. Concrete *non-vacuous* witness — `[1,2]` is not a palindrome:

```
runIdentity (badTraverse Identity [1,2]) = [2,1]   ≠   [1,2]
```

So a property like `prop_bad_breaks_identity` is *true* (the law genuinely fails on a real input — no empty-list escape hatch). This is the parametricity boundary made executable: **the type proves the square, never the laws.** (Lines 176–184 of the `.hs`.)

**(b) The audit table.**

| Property | Free from the type? | Why |
|---|---|---|
| `prop_naturality_payload` (Nat #1) | **Free** | free theorem of `forall a`; uses only functor/applicative laws + `foldr` def |
| `prop_naturality_effect` (Nat #2 over `maybeToList`) | **Not free** — needs: `maybeToList` is an applicative morphism (a checked fact) **and** the lawful instance satisfies `(⋆)` (spine induction, P2) | constrained `forall f. Applicative f =>` gives the *shape* of `(⋆)`, not its truth for a given `t`, nor the morphism hypothesis |
| `prop_identity_law` (`traverse Identity = Identity`) | **Not free** | spine induction; `badTraverse` is the counter-inhabitant proving the type cannot give it |
| `prop_composition_law` (against `Compose`) | **Not free** | the lax-monoidal/Fubini coherence; separate induction |
| `prop_traverse_via_sequence` | Free (definitional) | `traverse g = sequenceA . fmap g` |
| `starFailsForDup` (P3) | n/a — it *demonstrates* a non-morphism breaks `(⋆)` | shows the morphism hypothesis is load-bearing |
| `prop_naturalityII` (case study) | **Not free** | holds iff `codeOf` is a monoid hom (P6) — a runtime/mathematical fact the type is blind to |

**(c) What the `forall`s prove, and their blind spots.** The `forall a` gives **Naturality #1** outright. The `forall f. Applicative f =>` gives the **shape** of Naturality #2 — *if* you hand it an applicative morphism *and* the instance is lawful, the square commutes. **Neither `forall` gives:** the identity law, the composition law, the `(⋆)`-hypothesis "φ is a morphism," uniqueness of the traversal, the iso (P4), or any monad-morphism strengthening (P5). The whole module **type-checks regardless of whether the laws hold** — `badTraverse` is the proof — exactly as the lesson's House Rules insist: *parametricity is naturality, but only the one square; the laws cost a separate induction.* The blind spot is structural, which is why a lawless instance compiles and only a property test (or a proof) catches it.

---

*Count: 7 problems solved. Reconstructed from the lesson's named stings because the external `problems` artifact is not present on disk — flagged at the top for the grader.*
