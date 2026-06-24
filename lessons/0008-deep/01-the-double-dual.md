# The double dual: a vector *is* how it answers every probe

> **The arrow.** Over a field $k$, write $V^* = \mathrm{Hom}(V,k)$ for the dual. The map
> $\mathrm{ev}_V : V \to V^{**}$, $\mathrm{ev}_V(v) = (\varphi \mapsto \varphi(v))$, is a natural transformation $\mathrm{Id} \Rightarrow (-)^{**}$ of endofunctors on $\mathbf{Vect}_k$. It is a natural **isomorphism** exactly on the finite-dimensional subcategory. The *single* dual $V \to V^*$ can be an isomorphism too — but never a natural one. Chase the difference and you will have understood Yoneda before you meet it.

You met a slogan in Lesson 0006: *a value is what you can do to it*. The double-dual map `ev` is the linear-algebra incarnation of that slogan, and — this is the surprise — its Haskell form is the **`return` of the continuation monad**. One arrow, four readings: a vector embedding into its bidual, the unit of a self-adjunction, the unit of the continuation monad, and double-negation introduction $a \vdash \neg\neg a$. Let us name every category and discharge every claim.

---

### 1. The picture / motivation

A vector has no privileged self-description. Pick a basis and it becomes a column of numbers; pick another and the same vector wears different clothes. The double dual is the construction that *refuses to pick*. It says: never mind the basis — a vector is completely determined by the family of answers it gives to every linear probe. Hand me a functional $\varphi$, I report $\varphi(v)$; do that for all $\varphi$ at once and you have recovered $v$ with no coordinates spent.

This "answer-the-probes" encoding has the same shape in four rooms you may already know:

- **CPS / continuations** (forward ref to §3): a value handed its future continuation `k` answers `k v`.
- **Double-negation** (§5): "for all ways of refuting $A$, here is the refutation of that refutation."
- **Functional analysis** (§5(f)): the canonical isometric embedding $J : X \to X^{**}$ of a Banach space into its bidual.
- **Yoneda** (§3a): an object is *how it maps to every other object*.

The lesson's job is to make these literally the same arrow, and to keep scrupulously honest about *where* the arrow is merely a natural transformation (one-way $\Rightarrow$) versus a natural isomorphism ($\cong$), and about *what* the polymorphic Haskell type hands you for free versus what needs a separate proof.

---

### 2. The precise mathematics

#### 2.1 The categorical setting and the variance bookkeeping

Fix a field $k$. Let $\mathbf{Vect}_k$ be the category of $k$-vector spaces and $k$-linear maps. The dual-space construction is a functor, and **the single most important thing to get right is its variance**.

$$
(-)^* \;:\; \mathbf{Vect}_k^{\mathrm{op}} \longrightarrow \mathbf{Vect}_k,
\qquad V \mapsto V^* := \mathrm{Hom}_k(V,k),
\qquad (f : V \to W) \;\mapsto\; (f^* : W^* \to V^*),\ \ \varphi \mapsto \varphi \circ f.
$$

$(-)^*$ is **contravariant**: it reverses arrows. The dual of $f : V \to W$ is the *pullback of covectors* $f^* := (-)\circ f$, going $W^* \to V^*$. Equivalently $(-)^* = \mathrm{Hom}_k(-, k)$, the represented presheaf at the object $k$, contravariant in its first slot by definition. (This is Lesson 0004's `contramap`, here at the level of whole spaces.)

Now run it **twice**. A contravariant functor composed with itself is *covariant* — two arrow-reversals cancel:

$$
(-)^{**} \;:\; \mathbf{Vect}_k \xrightarrow{\;(-)^*\;} \mathbf{Vect}_k^{\mathrm{op}} \xrightarrow{\;((-)^*)^{\mathrm{op}}\;} \mathbf{Vect}_k,
\qquad (f:V\to W)\;\mapsto\; (f^{**}:V^{**}\to W^{**}).
$$

This is the **only** reason an arrow $\mathrm{Id}\Rightarrow(-)^{**}$ can even *type-check* as a natural transformation: both endpoints are **covariant** endofunctors $\mathbf{Vect}_k \to \mathbf{Vect}_k$, and $f^{**}$ goes the *same way* as $f$ (unlike $f^*$). Keep that asterisk-parity in view: it is the whole plot. The single star flips you into $\mathrm{op}$; the double star brings you home.

**The foil, killed at the door.** Contrast $V\mapsto V^*$: there is no functor $\mathbf{Vect}_k\to\mathbf{Vect}_k$ realizing it — the only natural map to $V^*$ has variance $\mathbf{Vect}_k^{\mathrm{op}}\to\mathbf{Vect}_k$, so "$\mathrm{Id}\Rightarrow(-)^*$" is not even a *well-formed* transformation of endofunctors. The variance bookkeeping kills it before naturality is ever tested. (This is House Rule 1's variance trap in its purest form.)

The arrow is **evaluation**:
$$
\mathrm{ev}_V : V \to V^{**},\qquad \mathrm{ev}_V(v) = \big(\varphi \mapsto \varphi(v)\big).
$$
A vector $v$ becomes *the act of being evaluated*: it is the functional on functionals that answers every probe $\varphi\in V^*$ with the number $\varphi(v)$. "A vector is how it answers every probe."

#### 2.2 A general proof of naturality (no element-chase, no basis)

**Claim (naturality square).** For every linear $f : V \to W$ the square

$$
\begin{array}{ccc}
V & \xrightarrow{\ \mathrm{ev}_V\ } & V^{**}\\[2pt]
{\scriptstyle f}\big\downarrow & & \big\downarrow{\scriptstyle f^{**}}\\[2pt]
W & \xrightarrow{\ \mathrm{ev}_W\ } & W^{**}
\end{array}
\qquad\text{commutes:}\quad f^{**}\circ \mathrm{ev}_V \;=\; \mathrm{ev}_W \circ f.
$$

**Proof (general, by the universal property of $\mathrm{Hom}$, not by choosing coordinates).** Both sides are elements of $W^{**}=\mathrm{Hom}(W^*,k)$, so two such are equal iff they agree as functionals on every $\psi\in W^*$. Unwind each side *as a functional applied to $\psi$*, using only the two definitions $\mathrm{ev}_X(x)(\xi)=\xi(x)$ and $g^{**}=(g^*)^*$, i.e. $g^{**}(\Phi)=\Phi\circ g^*$ and $g^*(\xi)=\xi\circ g$:

$$
\big(f^{**}(\mathrm{ev}_V(v))\big)(\psi)
=\big(\mathrm{ev}_V(v)\circ f^*\big)(\psi)
=\mathrm{ev}_V(v)\big(f^*(\psi)\big)
=\mathrm{ev}_V(v)(\psi\circ f)
=(\psi\circ f)(v)=\psi(f(v)),
$$
$$
\big(\mathrm{ev}_W(f(v))\big)(\psi)=\psi(f(v)).
$$

They are *literally the same expression* $\psi(f(v))$ for every $\psi$ and every $v$. Hence the square commutes for all $f$. No basis, no dimension, no finiteness was used: **naturality is unconditional**.

**What discharged it?** Only the bookkeeping of how $(-)^{**}$ acts on morphisms — *not* any use of linearity of $f$ beyond the fact that $f, f^*, f^{**}$ are arrows of the category at all. The *equation* is pure definitional unfolding. What finiteness buys is invertibility, treated in §2.5. This is the abstract content of the parametricity slogan: written in Haskell as the polymorphic term `\v -> \phi -> phi v`, the type `forall r. v -> ((v -> r) -> r)` hands you exactly this square as a free theorem — see §3 and the House-Rules caveat there.

#### 2.3 One honest worked element-chase (for Arnold)

Take $V=k^2$ with basis $e_1,e_2$; dual basis $e^1,e^2\in V^*$ (so $e^i(e_j)=\delta^i_j$); double-dual basis $e_1^{**},e_2^{**}\in V^{**}$ where $e_i^{**}(\varphi)=\varphi(e_i)$.

Compute $\mathrm{ev}_V(e_1)$. By definition it is the functional on $V^*$ sending $\varphi\mapsto\varphi(e_1)$. Test it on the dual basis:
$$
\mathrm{ev}_V(e_1)(e^1)=e^1(e_1)=1,\qquad \mathrm{ev}_V(e_1)(e^2)=e^2(e_1)=0.
$$
So $\mathrm{ev}_V(e_1)$ agrees with $e_1^{**}$ on a basis of $V^*$, hence $\mathrm{ev}_V(e_1)=e_1^{**}$; likewise $\mathrm{ev}_V(e_2)=e_2^{**}$. **$\mathrm{ev}_V$ sends basis to basis — bijective, and we never had to pick a pairing $V\cong V^*$ to say so.**

Now the naturality check on a concrete map. Let $f:k^2\to k^2$, $f(e_1)=e_2,\ f(e_2)=0$ (matrix $\big[\begin{smallmatrix}0&0\\1&0\end{smallmatrix}\big]$). Chase $e_1$ both ways around the square against the test covector $\psi=e^2$:

- **Right then down:** $\mathrm{ev}_V(e_1)=e_1^{**}$, then $f^{**}(e_1^{**})$. Now $f^{**}(\Phi)=\Phi\circ f^*$ and $f^*(\psi)=\psi\circ f$. So $\big(f^{**}(e_1^{**})\big)(e^2)=e_1^{**}(e^2\circ f)=(e^2\circ f)(e_1)=e^2(f e_1)=e^2(e_2)=1.$
- **Down then right:** $f(e_1)=e_2$, then $\mathrm{ev}_V(e_2)(e^2)=e^2(e_2)=1.$

Both give $1$. They agree on $e^2$ (and trivially on $e^1$, both $0$), so $f^{**}(\mathrm{ev}_V(e_1))=\mathrm{ev}_V(f(e_1))$ — the square commutes on the nose, just as the general proof promised. The abstract $\psi(f(v))$ of §2.2 became the number $1$.

#### 2.4 Injectivity is free; the foil's non-naturality

$\mathrm{ev}_V$ is **always injective**, for every $V$ finite or infinite: if $v\neq w$, some $\varphi$ separates them ($\varphi(v)\neq\varphi(w)$, by extending a basis / Hahn–Banach), so $\mathrm{ev}_V(v)\neq\mathrm{ev}_V(w)$. Injectivity is the shadow of the Yoneda embedding $A\mapsto\mathrm{Hom}(-,A)$ being *faithful*. Surjectivity is not free (§2.5).

**The foil $\mu_V : V\to V^*$, two ways it fails to be natural.** On finite-dimensional $V$ pick a basis $(e_i)$ and set $\mu_V(e_i)=e^i$ (dual basis). It is a linear iso. Yet:

- **(a) Variance failure.** $(-)^*$ is contravariant, so a transformation out of the covariant $\mathrm{Id}$ into it has no commuting square to even write in the usual direction. There is no functor $\mathbf{Vect}_k\to\mathbf{Vect}_k$ to host the target.
- **(b) Choice failure.** Even ignoring variance, the pointwise iso depends on the basis. Take $V=k^2$, $f$ the rotation/shear; $\mu_W\circ f$ disagrees with $f^*\circ\mu_V$ on a concrete vector because $\mu$ encodes a coordinate read that the basis change does not respect. "It works for the identity change of basis" is **not** naturality — naturality quantifies over *all* $f$.

So $(-)^*$ and $\mathrm{Id}$ are *pointwise* isomorphic (in finite dim) yet *not naturally* isomorphic; $(-)^{**}$ and $\mathrm{Id}$ are *naturally* isomorphic on $\mathbf{FdVect}$. This is the textbook example separating "iso for each object" from "natural iso."

#### 2.5 The sharpest correct statement

> **Theorem.** $\mathrm{ev}:\mathrm{Id}\Rightarrow(-)^{**}$ is a natural transformation of covariant endofunctors of $\mathbf{Vect}_k$, with every component $\mathrm{ev}_V$ **injective** (linear, monic). It is a **natural isomorphism** when restricted to the full subcategory $\mathbf{FdVect}_k$ of finite-dimensional spaces, and the restriction is *not* an iso on any infinite-dimensional $V$.

- **Where iso (finite dim).** If $\dim V=n<\infty$ then $\dim V^*=n$ and $\dim V^{**}=n$; an injective linear map between equidimensional finite spaces is bijective, so $\mathrm{ev}_V$ is an iso. Naturality (§2.2) upgrades this to a **natural** iso $\mathrm{Id}\cong(-)^{**}$ on $\mathbf{FdVect}_k$ — canonical, basis-free.
- **Where one-way only (infinite dim).** $\mathrm{ev}_V$ stays injective but is **never surjective** when $\dim V=\infty$: a Hamel-basis cardinality count gives $\dim V^* = |k|^{\dim V} > \dim V$ (Erdős–Kaplansky), so $\dim V^{**}>\dim V$ strictly and the embedding misses elements. Concretely, for $V=k^{(\omega)}$ (eventually-zero sequences), $V^*\cong k^{\omega}$ (all sequences) and $V^{**}$ is strictly larger than $V$.
- **What obstructs the iso.** Two equivalent obstructions: (i) **dimension/cardinality** — dualizing strictly grows an infinite dimension; (ii) the absence of a *natural* $V\cong V^*$. The double dual launders the basis-dependence away: $\mathrm{ev}$ uses *no* choice, which is exactly why it is natural — and exactly why, with nothing to spend, it can only reach what cardinality permits. **Crucially, the obstruction is a cardinality/limit gap, not a naturality failure**: the naturality square of §2.2 still commutes perfectly for infinite-dimensional spaces; it simply ceases to be invertible. **Slogan, discharged:** $V\cong V^{**}$ canonically iff $V$ is finite-dimensional; $V\cong V^*$ always non-canonically in finite dim, never naturally.

The dualizable objects of the symmetric monoidal $(\mathbf{Vect}_k,\otimes,k)$ are *precisely* the finite-dimensional ones, and $\mathrm{ev}$ is the categorical evaluation/coevaluation map of the dual object — the abstract reason "finite-dimensional = the iso holds."

---

### 3. The complete Haskell module

Pick a concrete scalar object `r`. The dual `Hom(-, r)` is the type `a -> r`, and `Hom(Hom(-,r), r)` is `(a -> r) -> r` — the carrier of the **continuation / double-negation monad** `Cont r a`, and `ev` is literally its `return`. So this lesson's "deep" arrow and the everyday CPS `return` are the *same map*. `view`/`over` came from picking a functor `f` (Lesson 0007); here the depth comes from picking the *scalar* `r`.

```haskell
{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE ScopedTypeVariables #-}

-- | ev : Id => (-)**  — the double dual, a.k.a. the unit (return) of Cont r.
--
-- Categories & variance (House Rule 1):
--   Dual r        = Hom(-, r) : C^op -> C   is CONTRAVARIANT in its argument.
--   DoubleDual r  = Hom(Hom(-,r), r)        is COVARIANT (two flips cancel).
--   ev :: Id => DoubleDual r  is a natural transformation (one-way =>),
--   between two COVARIANT endofunctors C -> C.  Source cat = target cat = C.
module DoubleDual where

import Test.QuickCheck

-- | The dual:  Hom(-, r).  Contravariant in 'a'.  Its arrow action is the
--   PULLBACK (precomposition), which swaps source/target — the variance witness.
type Dual r a = a -> r

-- | Contravariant map for the dual: f : a -> b  pulls back  Dual r b -> Dual r a.
--   (This is contramap; it REVERSES the arrow.)
pullback :: (a -> b) -> Dual r b -> Dual r a
pullback f phi = phi . f                    -- f*(phi) = phi . f

-- | The double dual:  Hom(Hom(-,r), r) = (a -> r) -> r = Cont r a (carrier).
type DoubleDual r a = (a -> r) -> r

-- | Covariant action of the double dual on arrows: f** = (f*)* = pullback twice.
--   No net arrow flip — confirming (-)** is COVARIANT.
--   Functor laws (a SEPARATE check, by eta/beta): fmapDD id = id,
--   fmapDD (g . f) = fmapDD g . fmapDD f.
fmapDD :: (a -> b) -> DoubleDual r a -> DoubleDual r b
fmapDD f dd = \psi -> dd (pullback f psi)   -- \psi -> dd (psi . f)

-- =====================================================================
-- The natural transformation itself:  ev_V(v) = (phi |-> phi(v)).
-- Same map as  return/pure  for  Cont r.
-- =====================================================================

ev :: a -> DoubleDual r a
ev v = \k -> k v                            -- "answer every probe k at v"

-- The fully polymorphic version. By the CoYoneda collapse (Yukita §7.5,
--   forall b. (a->b)->f b ≅ f a  via  \t -> t id,  with f = Identity)
-- this 'forall r' form is an ISO  forall r. (a->r)->r ≅ a  — the TYPE-LEVEL
-- shadow of "finite dimension". (In Vect_k it is iso only on FinVec; Haskell
-- types are not dimension-graded, so the collapse always 'sees' the iso. A
-- deliberate gap to flag for the learner.)
evPoly :: a -> (forall r. (a -> r) -> r)
evPoly v = \k -> k v

-- Inverse of the polymorphic collapse: pick the continuation r := a, k := id.
-- runCont (ev v) id == v.  (DNE holds HERE because we may set r := a, but it is
-- NOT available uniformly in r — the constructive caveat.)
lower :: (forall r. (a -> r) -> r) -> a
lower t = t id

-- =====================================================================
-- NATURALITY LAW.
--
--     ev_W . f  =  f** . ev_V          for all linear f : V -> W
--   i.e. in Haskell, for g :: a -> b,
--     ev . g    =  fmapDD g . ev       :: a -> DoubleDual r b
--
-- Element chase (the discharge), both sides applied to a probe psi:
--   (fmapDD g (ev v)) psi = (ev v)(pullback g psi) = (ev v)(psi . g)
--                         = (psi . g) v = psi (g v)
--   (ev (g v))        psi = psi (g v)
-- Both reduce to  psi (g v).  QED — matches the general proof in §2.2.
--
-- This square — and ONLY this square — is what parametricity of the type
--   forall r. a -> (a -> r) -> r   hands you for free (the free theorem).
-- It does NOT hand you: the Cont monad laws, iso-ness, uniqueness, or that
-- ev_V is itself k-LINEAR. Haskell's 'forall r' is SET-naturality (over all
-- types and all functions a->r); the mathematical ev lives in Vect_k where
-- probes must be LINEAR. That ev_V is linear is a separate one-line check:
--   ev(v+w) = ev v + ev w,  ev(c v) = c . ev v  (immediate, phi linear).
-- =====================================================================

-- Naturality as a QuickCheck property. Fix r = Int; sample the probe psi as a
-- function-typed input (testing "equal on every psi" by sampling psi).
prop_naturality
  :: Fun Int Char            -- g :: Int -> Char  (an arbitrary arrow)
  -> Fun Char Int            -- psi :: Char -> Int  (an arbitrary probe in W*)
  -> Int                     -- v :: Int  (the vector)
  -> Bool
prop_naturality (Fn g) (Fn psi) v =
      (ev (g v)        :: DoubleDual Int Char) psi
   == (fmapDD g (ev v) :: DoubleDual Int Char) psi
   -- both reduce to  psi (g v)

-- The collapse / "double-negation elimination at r := a": lower . evPoly = id.
prop_collapse :: Int -> Bool
prop_collapse v = lower (evPoly v) == v

-- ---------------------------------------------------------------------
-- The Cont r MONAD LAWS are a SEPARATE discharge — parametricity does NOT
-- give them. Here ev = return; we test the unit laws to show they are EXTRA
-- equations (proved by beta-reduction, not handed by the forall).
--
-- QuickCheck cannot sample arbitrary higher-order m :: (Int->Int)->Int, and
-- the 'Fn' pattern is unidirectional (cannot CONSTRUCT a Fun). So we build all
-- function-typed data from base-typed generators only, and test the unit laws
-- on representable/return-like continuations. This is genuine evidence for the
-- unit laws on the sampled shapes; FULL coverage of all Cont values is the
-- separate beta-reduction proof, NOT what these props establish.
-- ---------------------------------------------------------------------

bindCont :: DoubleDual r a -> (a -> DoubleDual r b) -> DoubleDual r b
bindCont m f = \k -> m (\a -> f a k)

-- left unit:  ev a >>= f  ==  f a            (return is a left unit), r = Int, b = Int.
-- f is a total a -> ((Int->Int)->Int) built from a base-typed Fun on a PAIR;
-- 'Fn' is used only as a PATTERN, never as a constructor.
prop_leftUnit :: Int -> Fun (Int, Int) Int -> Fun Int Int -> Bool
prop_leftUnit a (Fn f2) (Fn k) =
  let f x = \kk -> f2 (x, kk 0)   -- any total a -> ((Int->Int)->Int)
  in bindCont (ev a) f k == f a k

-- right unit: m >>= ev   ==  m               (return is a right unit).
-- Checked on a REPRESENTABLE / return-like m (m = \kk -> kk (h 0)), since
-- QuickCheck cannot sample arbitrary higher-order m. The general law is the
-- separate beta-reduction proof; this does NOT claim full coverage.
prop_rightUnit :: Fun Int Int -> Fun Int Int -> Bool
prop_rightUnit (Fn h) (Fn k) =
  let m = \kk -> kk (h 0)
  in bindCont m ev k == m k

-- PROBLEM 6 (triangle identity), monomorphic value-level check:
-- triangleLHS phi v  unfolds to  phi v, i.e. the identity on functionals.
-- (Always true — the snake of the self-adjunction — even where ev is not iso.)
triangleLHS :: forall a r. (a -> r) -> (a -> r)
triangleLHS phi = \v -> (ev v) phi          -- (ev v) phi = phi v  ==> = phi

-- No compiler on this box: run on play.haskell.org with
--   quickCheck prop_naturality / prop_collapse / prop_leftUnit / prop_rightUnit
main :: IO ()
main = do
  quickCheck prop_naturality
  quickCheck prop_collapse
  quickCheck prop_leftUnit
  quickCheck prop_rightUnit
```

**Pragmas required.** `RankNTypes` is **genuinely required**, for the inner rank-2 quantifier in `evPoly`/`lower` (a `forall r.` stored *inside* a function type — Haskell2010 cannot express it). `triangleLHS`'s signature `forall a r. ...` only exercises **`ExplicitForAll`** — no inner binder actually scopes `a` or `r` in its body — and `ExplicitForAll` is subsumed by `ScopedTypeVariables`, so that pragma is *sufficient but not load-bearing for scoping* there; it is enabled merely so the explicit `forall` parses. The *monomorphic* core (`ev`, `fmapDD`, `pullback`, `bindCont`) is Haskell2010 and needs neither pragma; the pragmas are load-bearing only for the `forall`-stored terms `evPoly`/`lower`.

**What `forall r` encodes, precisely.** Promote `ev` to `forall r. a -> (a -> r) -> r`. The CoYoneda collapse specialised at `f = Identity` gives `forall r. (a -> r) -> r ≅ a`: the fully polymorphic double dual is *already* an isomorphism, the type-level shadow of "finite dimension." Parametricity (the free theorem) hands you **exactly the naturality square and nothing more** — `ev . g = fmapDD g . ev`. **That is all parametricity proves.** It does *not* prove the monad laws (separate $\beta$-reduction, tested above), nor invertibility/iso (needs finite dimension, which Haskell types cannot express), nor linearity of `ev_V` (Set-naturality is over *all* functions, not just linear ones), nor uniqueness `t = ev` (a separate Yoneda argument: instantiate the free theorem cleverly, or run Yoneda at the representable `(- -> r)`). This is the same discipline as Lesson 0007: the `forall` forces *naturality and the representation*, never the *laws* or *uniqueness*.

---

### 4. The software-engineering case study: a record is the answers it gives every probe

Work in $\mathbf{Vect}_k$ with **finite-dimensional** spaces (we deliberately *stay* finite-dimensional; §2.5 says what breaks otherwise). The variance table from §2.1 is in force: `Id` covariant, `(-)*` contravariant (pullback $f^*(\psi)=\psi\circ f$), `(-)**` covariant.

**Domain: a feature-store + model-scoring pipeline** — the spine of any production ML inference service (a fraud scorer, an ad-ranker, a recommender).

| Category-theoretic object | Engineering artifact |
|---|---|
| Vector space `V` (basis = feature schema `S_V`) | The **feature space** at schema version `V`: a record is a vector `v`, one coordinate per feature. |
| Covector `φ ∈ V*` (functional `V → k`) | A **linear scorer / probe**: a trained linear model or feature aggregator that reads a record and returns a number `k = ℝ`. |
| Linear map `f : V → W` | A **schema migration / featurizer**: re-encoding records from schema `V` into `W` (one-hot remap, PCA projection, add/drop/combine columns) — *linear* when it is an affine-free remap. |
| Pullback `f* : W* → V*` | **Model translation**: given a scorer trained on the *new* schema `W`, `f*` produces the equivalent scorer *as if it read the old schema* `V` (precompose with the migration). |
| `ev_V : V → V**` | The **serving view of a record**: the record reified as the dictionary of scores it produces against every probe — what a *materialized feature/score cache* literally is. |

`ev_V(v)` is the record-as-its-own-answer-sheet. A row in your online feature cache keyed by *(record, model) → score* **is** `ev_V(v)` partially applied: it stores `φ ↦ φ(v)`.

**The two commuting paths.** Take a record `v` at old schema `V`, a migration `f : V → W`:

- **convert-then-compute:** migrate the record first (`f`), then take its serving view (`ev_W`). "Re-featurize the raw row, then cache its scores."
- **compute-then-convert:** take the serving view of the raw record (`ev_V`), then push it through `f**`. "Cache the raw row's scores, then transport the cache through the migration."

**Naturality law, in domain words:**

> `ev_W ∘ f = f** ∘ ev_V` — **"Migrate-then-serve = serve-then-migrate."** Equivalently, for every probe `ψ ∈ W*`: `ψ(f(v)) = (f*ψ)(v)` — *which is literally the definition of the pullback `f*`.* The naturality square is the global, basis-free statement that "the model means the same thing before and after you move the schema underneath it." This is the invariant a feature platform lives or dies on: the cached/served score must not depend on which side of the migration boundary you computed it.

**The bug.** The lethal version uses the **non-natural foil** `μ : V → V*` — identifying a record with a model *via a fixed basis*, i.e. treating the raw feature columns of schema `V` as the model's coefficient slots, positionally:

```
score = Σ_i  coeff[i] * feature[i]      -- positional dot product
```

This typechecks, is `O(n)`, and is what everyone writes. It **passes unit tests** because in a *single fixed schema* `V`, `μ_V` and `ev_V` agree on the nose — every fixture is built and scored under one schema. It **fails in integration**: introduce a migration `f` that reorders, inserts, or recombines columns (the offline trainer emits coefficients sorted-by-name; the online featurizer emits columns in insertion order). The *natural* path `f*` transports the model correctly; the *positional* path silently re-pairs `coeff[i]` with the wrong `feature[i]`, because `μ_W ∘ f ≠ f** ∘ μ_V` (precisely the meaning of "not natural"). The manifestation: classic **training/serving skew** — offline AUC 0.91, online scores quietly degraded by a one-column shift, no exception ever thrown (the type `[Double]` is preserved, the dot product is total), detected weeks later as a metrics regression that bisects to a PR that "only added a column."

**The refactor naturality licenses.** Because `ev_W ∘ f = f** ∘ ev_V`, you may **hoist the migration across the scoring boundary**: pre-migrate records once (`f`) and serve from `W` (a pure latency refactor, not a behavior change), and **consolidate caches** (a `V`-keyed and a `W`-keyed score cache need not both be maintained; `f**` transports one into the other losslessly). The fix is to make scoring go through the **functorial pullback `f*` (basis-free)** — a probe is a *function* `V -> k`, not a coefficient *list* — so the naturality square becomes a free theorem and a property test pins the audit trail to CI:

```haskell
prop_serveMigrateCommutes :: Vec V -> Migration V W -> Probe W -> Bool
prop_serveMigrateCommutes v f psi =
     evW (apply f v)  psi              -- migrate-then-serve
  == evV v            (pullback f psi) -- serve-then-migrate
```

**Scope discipline (house rule).** Parametricity of `ev` gives the naturality square *only*. It does not prove (a) `ev_V` injective/iso — that needs the finite-dimension argument of §2.5; (b) that your `Probe` instances are *linear* (a `Probe` could be any `V -> k`; linearity is a separate law you must test, exactly as lens *lawfulness* was separate from the lens *type* in Lesson 0007); (c) uniqueness of `f` given `f*`. Each is a separate discharge.

**Second domain (brief): serialization / wire-format round-trips.** Let `V` be an in-memory value, `V*` the accessors/getters, `V**` "the value reconstructed from all its accessor readings." `ev_V(v)` serializes `v` to a record of all field reads; a version migration `f : V → W` (proto renames, added optional fields) has pullback `f*` = "read a new-schema field off an old value." Naturality `ev_W ∘ f = f** ∘ ev_V` is **"migrate-then-serialize = serialize-then-migrate."** The non-natural foil is positional/tag-by-ordinal serialization (protobuf by field *position* instead of tag *number*): works in one version, silently misaligns the moment a field is inserted — the same skew bug in a different costume. Tag *numbers* (a basis-free pairing) restore naturality; field *positions* (a chosen basis) destroy it.

---

### 5. The cross-field web

Each line is the *same arrow* $x \mapsto (\text{probe} \mapsto \text{probe}(x))$ — an object reconstructed from its responses to all probes — not a loose analogy.

**(a) Yoneda lemma proper, and why $\mathrm{ev}$ *is* a Yoneda component.** The covariant Yoneda lemma states, for $F:\mathcal C\to\mathbf{Set}$ and object $A$, $\mathrm{Nat}(\mathcal C(A,-),F)\cong F(A)$, naturally in $A$ and $F$, via $\alpha\mapsto \alpha_A(\mathrm{id}_A)$. The contravariant reading at the representable $\mathrm{Hom}(-,k)=(-)^*$ gives $V^{**}=\mathrm{Hom}(\mathrm{Hom}(V,k),k)$, and $\mathrm{ev}_V(v)$ = "evaluate the universal element at $v$" is the Yoneda map. Concretely $\mathrm{ev}$ is the *same* $(\lambda t.\,t\,\mathrm{id})$ collapse Yukita §7.5.4 uses for `forall b. (a->b)->f b ≅ f a`. There, `\t -> t id`; here, `\v -> \phi -> phi v`. Both are "feed the universal element." "A vector = how it answers every functional" is literally "an object = how it maps to every other," and reflexivity = the embedding being full and faithful.

**(b) The Yoneda embedding $A\mapsto \mathrm{Hom}(-,A)$.** The embedding $\mathcal C^{\mathrm{op}}\hookrightarrow[\mathcal C,\mathbf{Set}]$ is *fully faithful*. The double dual is the embedding's *square*. Faithfulness is what makes $\mathrm{ev}_V$ injective for every $V$; reflexive objects are those recovered by the embedding, exactly as finite-dim spaces are recovered by $(-)^{**}$.

**(c) The $\mathrm{Hom}(-,r)\dashv\mathrm{Hom}(-,r)$ self-adjunction, $\mathrm{ev}$ as its unit.** The contravariant $G=\mathrm{Hom}(-,r):\mathcal C^{\mathrm{op}}\to\mathcal C$ is **self-adjoint on the right** ($G^{\mathrm{op}}\dashv G$): there is a natural iso $\mathcal C(A, G B)\cong\mathcal C(B, G A)$ (both = bilinear pairings into $r$). The **unit** is precisely $\eta_A=\mathrm{ev}_A : A \to A^{**}$. The triangle identity reduces to $G(\mathrm{ev}_A)\circ \mathrm{ev}_{GA}=\mathrm{id}_{GA}$ — *the dual of evaluation undoes evaluation on $A^*$*, i.e. a covector is always reflexive even when $A$ is not. **This triangle identity is *always* true (it is the snake of the adjunction), even where $\mathrm{ev}$ is not iso** — so an adjunction unit can be a non-iso natural transformation, and $(-)^{**}$ is *not idempotent as a monad* unless you restrict to the reflexive objects, which are exactly **the fixed points of the unit** (the objects on which $\mathrm{ev}_V$ is an iso). (Beware: the *Eilenberg–Moore algebras* of the double-dualization monad are **not** in general the same as the reflexive objects — an algebra map $TA\to A$ need not be $\mathrm{ev}^{-1}$, and there can be more algebras than reflexive spaces; we make only the narrower fixed-point claim.) An adjunction unit is, by definition, a natural transformation $\mathrm{Id}\Rightarrow GF$; that is the *structural* reason $\mathrm{ev}$ is natural, independent of the §2.2 element-chase.

**(d) The continuation monad $\mathrm{Cont}\,r$, CPS, double-negation.** Set $r=k$: $V^{**}=((V\to k)\to k)=\mathrm{Cont}\,k\;V$, the continuation monad, whose `return = \v -> \phi -> phi v` is **identical, on the nose, to $\mathrm{ev}$**. CPS programming *is* "compute with a value by handing it its future `k`," the operational face of "a vector is how it answers every probe." Under Curry–Howard with $k=\bot$ (the empty type), $V^* = \neg V$ and $V^{**}=\neg\neg V$; $\mathrm{ev}:V\to\neg\neg V$ is **double-negation introduction** $P\to\neg\neg P$. Its non-invertibility in general ($\neg\neg P\not\to P$ intuitionistically; $V^{**}\not\cong V$ in infinite dimension) is the same phenomenon in two mirrors — the iso would be the (classically valid, constructively unavailable) double-negation *elimination*. (`runCont (ev v) id` recovers `v` because the collapse uses `r := a`; it is *not* available uniformly in `r`.)

**(e) Ends/coends as the home of $\mathrm{Nat}(-,-)$.** $\mathrm{Nat}(F,G)=\int_{x} \mathrm{Hom}(Fx,Gx)$, the universal wedge whose wedge condition *is* the naturality square. In Haskell $\int_x p\,x\,x = $ `forall x. p x x`, so the type `forall v. v -> (v -> k) -> k` is literally an *end*, and the free theorem you extract is the *wedge/naturality* condition — and **only** that. This is *why* the uniqueness in Problem 5 is structural, not lucky. (House rule, enforced: parametricity hands you the naturality square gratis; it does **not** hand you the monad laws, uniqueness, or invertibility — each a separate theorem.)

**(f) Reflexive spaces in functional analysis.** Drop to $k=\mathbb R$ or $\mathbb C$, work in $\mathbf{Ban}$ (Banach spaces, bounded linear maps); $V^*$ is the *continuous* dual with the operator norm. $\mathrm{ev}_V:V\to V^{**}$ is always a linear **isometric** embedding (Hahn–Banach attains $\|v\|$, so $\|\mathrm{ev}_V v\|=\|v\|$). $V$ is **reflexive** exactly when $\mathrm{ev}_V$ is *onto*. Reflexive: Hilbert spaces, $\ell^p,L^p$ for $1<p<\infty$. **Not** reflexive: $c_0$, $\ell^1$ (its dual is $\ell^\infty$, whose dual is strictly larger), $L^1[0,1]$, $C[0,1]$. The categorical statement: $\mathrm{ev}$ is a natural transformation on all of $\mathbf{Ban}$, a natural *iso* only on the full subcategory of reflexive spaces — the analytic twin of "finite-dimensional."

**(g) Pontryagin duality.** For locally compact abelian groups, $G\cong\hat{\hat G}$ via $g\mapsto(\chi\mapsto\chi(g))$ — the *same* double-evaluation, here a genuine natural iso (no finiteness needed, because the dual stays in the category of LCA groups, restoring the parity $\mathbf{Vect}$ lost in infinite dimension).

**(h) Stone / Gelfand duality.** A point is reconstructed as $\mathrm{ev}$ against all (Boolean / continuous-function) homomorphisms to the dualizing object ($2$, resp. $\mathbb C$); a space embeds into the double-dual of its algebra of probes, iso on the sober/compact reflexive part.

**(i) Tannaka–Krein.** A group/algebra is reconstructed as the natural automorphisms of its own fiber functor — $g\mapsto(\text{representation}\mapsto\text{how }g\text{ acts})$ is double-evaluation one categorical level up.

**(j) Probability — a measure is how it integrates test functions.** $\mu\mapsto(f\mapsto\int f\,d\mu)$ embeds measures into the double dual of $C_b$; the weak topology and the Riesz representation theorem are the "when is $\mathrm{ev}$ onto / iso" question for this pairing.

---

## Problems

1. Problem 1 (the square is free — but say from what). Write down ev_V(v) = (phi |-> phi(v)) and prove the naturality square f** . ev_V = ev_W . f commutes for every linear f : V -> W, by an ELEMENT CHASE on a vector v and a functional psi in W*: expand both (f**(ev_V v))(psi) and ((ev_W . f) v)(psi) until they are literally the same expression psi(f(v)). Sting: you will use f** = (f*)* and f* = precomposition — get the direction of each composite right, because one wrong-way composite type-checks anyway and gives a plausible-looking FALSE proof. State at the end exactly which fact discharged the square: was it linearity of f, or only the bookkeeping of how (-)** acts on morphisms?

2. Problem 2 (the foil — kill the single dual's naturality). On a finite-dimensional V pick a basis (e_i) and define mu_V : V -> V* by e_i |-> e^i (dual basis); it is a linear iso. Show mu is NOT a natural transformation Id => (-)* at all, in two distinct ways. (a) Variance failure: (-)* is contravariant, so a transformation out of the covariant Id into it has no commuting square to even write — write the would-be square and watch the arrows refuse to compose. (b) Choice failure: take V = k^2, f : V -> V the map e_1 |-> e_1, e_2 |-> e_1 + e_2, and show mu_V followed by f* disagrees with f followed by mu_V on a concrete vector. Conclude V ~= V* depends on the basis (no basis-free formula) whereas ev needed no choice. Trap: 'it works for the identity change of basis' is not naturality — naturality quantifies over ALL f.

3. Problem 3 (find where the iso fails — and name the gap). Prove ev_V is INJECTIVE for every V (including infinite-dimensional), using only: if v != 0 then some functional separates it from 0. Then exhibit the failure of surjectivity: for V = k^(omega) (finitely-supported sequences), show V* ~= k^omega (all sequences) and V** is strictly bigger than V, so ev_V is NOT surjective. Sting: pin the obstruction to a single structural fact — dim V** = dim V IFF V is finite-dimensional — and say in one sentence why this is a CARDINALITY/LIMIT obstruction, not a failure of naturality (the square of Problem 1 still commutes perfectly for these infinite spaces). Moral: ev is a natural transformation everywhere, a natural iso only on Vect_k^fin.

4. Problem 4 (the connecting map — does double-dualization stay exact?). Let 0 -> A -> B -> C -> 0 be a short exact sequence of finite-dimensional spaces. The single dual (-)* is exact but REVERSES it: 0 -> C* -> B* -> A* -> 0. Apply (-)* again. Show the doubly-dualized sequence 0 -> A** -> B** -> C** -> 0 is exact AND points the original way, and prove the three ev's assemble into a commuting ladder. Identify the comparison map at each rung as ev itself and conclude that on Vect_k^fin the natural iso Id ~= (-)** is an ISOMORPHISM OF SHORT EXACT SEQUENCES. Sting: redo the left-exactness check when A, B, C are infinite-dimensional and locate the precise rung where ev stops being onto (it is C, via Problem 3) — so the ladder commutes but is no longer an iso of sequences.

5. Problem 5 (it's Yoneda wearing a disguise). The continuation/double-dual pattern is ev_a : a -> ((a -> r) -> r), ev_a(x) = (k |-> k x). Show this is the return of the continuation monad Cont r. Then prove the Yoneda-flavoured fact: any polymorphic t : forall a. a -> ((a -> r) -> r) is FORCED to be ev — there is exactly one inhabitant. Do both halves and do NOT conflate them. (i) Parametricity hands you the NATURALITY SQUARE of t for free (the free theorem of that type) — write it. (ii) Uniqueness ('t = ev') is a SEPARATE argument: instantiate the free theorem cleverly (or run Yoneda with the representable (- -> r)) to pin t down. State explicitly that step (i) alone does NOT give uniqueness, the monad laws, or that Cont r's return is a monad morphism — each is its own proof. Trap: the one-liner 'parametricity proves it's ev' over-claims; parametricity proves the square, Yoneda proves the value.

6. Problem 6 (the adjunction that hides the unit). The contravariant hom-functor Hom(-, r) : Vect_k^op -> Vect_k is adjoint to its own opposite (self-adjoint on the right): Hom(-,r)^op -| Hom(-,r). Show the UNIT of this self-adjunction is exactly ev, eta_a = ev_a : a -> Hom(Hom(a,r), r), and that the triangle identity Hom(eta_a, r) . eta_{Hom(a,r)} = id_{Hom(a,r)} is the statement that double-dualizing a functional then evaluating is the identity. Compute the triangle identity by chasing one functional phi in Hom(a,r) all the way around. Sting: this triangle identity is ALWAYS true (the snake of an adjunction), even where ev is not iso — so an adjunction unit can be a non-iso natural transformation, and (-)** is NOT idempotent as a monad unless you restrict to the reflexive objects. Identify those reflexive objects as exactly the FIXED POINTS of the unit (the spaces on which ev is iso); and note carefully that these fixed points are NOT in general the same as the Eilenberg-Moore algebras of the (-)** monad (an algebra structure map need not be ev^{-1}, and there can be strictly more algebras than reflexive spaces) — so do not conflate 'algebra' with 'fixed point of the unit'.

7. Problem 7 (the parametricity boundary, made to bite). In the Haskell module, ev :: a -> ((a -> r) -> r) is fully polymorphic in the carrier a. (a) Write the free theorem of forall r. a -> (a -> r) -> r and confirm it is precisely the naturality square ev . g = fmapDD g . ev — nothing more. (b) Now exhibit, by separate beta-reduction, the Cont left- and right-unit laws and argue why parametricity did NOT hand them to you. (c) Explain why the type CANNOT express that ev_V is an isomorphism (no dimension grading) nor that ev_V is k-linear (forall r is Set-naturality over ALL functions a -> r, not just linear ones), and give the one-line check that ev_V is linear. (d) Connect to the engineering case study: explain why a Probe being a function a -> Double does not make it linear, and why that mirrors lens-lawfulness being separate from the lens type in Lesson 0007.

### 7. Read next

- **Yukita, *Category Theory Using Haskell*, §7.3** — the Yoneda lemma proper (notebook `72491380`). Ask it: `notebooklm ask "state the Yoneda lemma and the embedding, and explain reflexive objects"`. Yukita does **not** reach reflexive spaces or `Cont`, so pair with CTFP.
- **CTFP §2.5 "The Yoneda Lemma"** and **§2.6 "Yoneda Embedding"** — `src/content/2.5/the-yoneda-lemma.tex`, `src/content/2.6/yoneda-embedding.tex`; §2.6 ties the embedding to continuations and links Milewski's *From Lenses to the Yoneda Embedding*.
- **CTFP §3.2 "Adjunctions"**, **§3.6** (adjunction-to-monad), **§3.10** (ends/coends) — `src/content/3.2/adjunctions.tex` etc. — for the unit/counit and triangle identities behind Problem 6; the `Cont` monad arises as the monad of this self-adjunction.
- **Mac Lane, *Categories for the Working Mathematician*** — the double-dual is the running example of "natural" vs "merely isomorphic" (its founding motivation); §III.1 (natural transformations), §IV (adjunctions), §IX (ends/coends).
- **Awodey, *Category Theory*, §8 (Yoneda)** — cleanest statement that the single dual is not natural while the double dual is, with the finite-dimensional caveat explicit.
- **Brezis, *Functional Analysis*** — chapter on reflexive/separable spaces, for the Banach-space incarnation of Problems 3–4.
- **In-house bridges:** `0005-natural-transformations.html` (the free naturality square — Problem 1's "for free" is exactly this), `0006-the-yoneda-lemma.html` (CPS / `forall`-uniqueness — Problem 5's two halves), `0007-lenses-are-natural-transformations.html` (laws-vs-type discipline).
