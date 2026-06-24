# The exterior derivative `d : Ω^k ⇒ Ω^{k+1}`

*or: the multivariable chain rule was a commuting square all along — and `d² = 0` was Clairaut's theorem wearing wedge-signs*

---

## Prologue — what this room is, and why it is the sharpest one

We have spent Lessons 0005–0008 learning a single reflex: read a `forall` as a **naturality square**, and chase one element around it. Lesson 0005 gave the square; Lesson 0006 (Yoneda) showed when a transformation is forced; Lesson 0007 (lenses) drew the scrupulous line — *parametricity hands you the square, never the laws, never an iso*. This room is the same square, but standing one universe over: not in `Hask`, but in the geometry of smooth manifolds. And it is the cleanest specimen we will ever meet, because:

- its naturality square is **literally the multivariable chain rule** — the one identity every sophomore computes and nobody names;
- its one extra axiom `d² = 0` is **literally the symmetry of mixed partials** (Clairaut/Schwarz), dressed in wedge-signs;
- it is genuinely a one-way `⇒` and *never* an iso between fixed degrees — the iso lives one quotient up, in cohomology, and that displacement is a theorem (de Rham), exactly the discipline Lesson 0007 drilled;
- and it is **unique** — pinned down completely by "natural + graded derivation + `d²=0` + agrees with `d` on functions" (Kolář–Michor–Slovák). Naturality is so strong a constraint here that it leaves a *finite-dimensional* space of candidates, and `d` is the only one.

Arnold's standing rule from Lesson 0008 still binds us: **no naturality square is admitted without one honest element-chase.** We pay that debt in §II.8 with `f(x,y)=x²y`, by hand.

A word of honest framing before we start, because it is the whole moral. In `Hask`, parametricity is a *theorem* (Reynolds/Wadler) that hands you the square for free. **There is no parametricity theorem for smooth manifolds.** So here the square is *earned* — it is the chain rule, proved — not free. The Haskell module in §III reverses this: there the `forall` *does* buy the square for free, and the disanalogy is the lesson. Hold that contrast; we return to it at every turn.

---

## I. The picture — "compute then convert = convert then compute"

Strip the geometry away and the claim is a slogan about pipelines:

> **Differentiate-then-pull-back equals pull-back-then-differentiate.**

Picture a scalar field — a pressure, a potential, a height map — living on one grid `N`. You want its gradient, delivered onto a *different* grid `M` (a coarser display grid, another model's mesh, a reprojected chart). There are two routes:

- **compute-then-convert:** take the gradient on `N`, then resample/reproject it onto `M`;
- **convert-then-compute:** resample the scalar field onto `M`, then take the gradient there.

The theorem of this room is that *these two routes agree* — and they agree **for the same reason the chain rule holds**. Draw the two routes as the two ways around a square and you have drawn naturality. The reprojection map is a *pullback* (it runs backwards — §II.1), the gradient is the *component of a natural transformation*, and "the two routes agree" is "the square commutes."

| domain word | category word |
|---|---|
| reproject / resample a field (apply `f*`) | the functor's action on a morphism |
| differentiate (grad / curl / div) | the component `d_M` of the transformation `d` |
| **differentiate-then-reproject = reproject-then-differentiate** | the naturality square commutes |

This is not a metaphor we will drop. §IV shows that when an engineer *breaks* this square — resamples a vector field component-wise with a stencil that doesn't know about the reprojection — they manufacture **spurious curl out of a gradient** and **leak flux through closed surfaces**, and the bug passes every single-grid unit test because it lives *only in the square*. The picture is the invariant; the rest of the lesson is its proof and its consequences.

---

## II. The mathematics

### II.1 The two categories and every variance, named (House Rule #1)

Fix the categories before touching the arrow.

**Source category `Man∞`:** objects are smooth manifolds, morphisms are smooth maps `f : M → N`. This is where geometry lives.

For each degree `k ≥ 0`, the **de Rham functor of degree k**:
$$\Omega^k : \mathbf{Man}_\infty^{\mathrm{op}} \longrightarrow \mathbf{Vect}_{\mathbb R},$$
sending a manifold `M` to the real vector space `Ω^k(M)` of smooth differential `k`-forms on it, and sending a smooth map `f : M → N` to its **pullback** `f* : Ω^k(N) → Ω^k(M)`.

> **Watch the variance.** `f` points `M → N`, but `f*` points `Ω^k(N) → Ω^k(M)` — *backwards*. `Ω^k` is **contravariant** (a presheaf), exactly like Lesson 0004's `Op`/`contramap` and like `view`'s `Const` direction in Lesson 0007. The contravariance is not incidental: you cannot in general push a form *forward* along a smooth map (the preimage of a point can be empty, a point, or a curve), but you can always pull one *back* by precomposing with the differential. Equivalently, write `Ω^k : (Man∞)^op → Vect_ℝ` as a *covariant* functor out of the opposite category — then naturality squares draw in the ordinary direction, with both verticals being pullbacks `f*` pointing `N`-ward. We use this `op`-packaging so the square is well-typed without sign-juggling.

Pullback is functorial — `(g∘f)* = f*∘g*` and `id* = id` — which is exactly the statement that `Ω^k` is a genuine contravariant functor. *Verify, do not assume:* on a 1-form `ψ ∈ Ω^1(P)` and a tangent vector `v`, `((g∘f)*ψ)(v) = ψ(d(g∘f)·v) = ψ(dg·(df·v)) = (g*ψ)(df·v) = (f*(g*ψ))(v)` — the chain rule on the differential is *already* lurking in functoriality, and the composition order flips, as contravariance demands.

**Target category `Vect_ℝ`:** real vector spaces, linear maps. Each component of `d` must be ℝ-linear, and is.

The claim is then a Lesson-0005 claim, one functor-degree shifted:
$$ d \;:\; \Omega^k \;\Longrightarrow\; \Omega^{k+1}, \qquad \text{a natural transformation of (contravariant) functors } \mathbf{Man}_\infty^{\mathrm{op}} \to \mathbf{Vect}_{\mathbb R}. $$
The component at `M` is the ℝ-linear operator `d_M : Ω^k(M) → Ω^{k+1}(M)`. Both source and target functors have the **same variance**, so the square below has both verticals pointing the same way.

### II.2 The naturality square IS the chain rule

Naturality says: for every smooth `f : M → N`, this square commutes.

```
                    f*
        Ω^k(N) ───────────► Ω^k(M)
          │                    │
       d_N│                    │d_M
          ▼                    ▼
      Ω^(k+1)(N) ─────────► Ω^(k+1)(M)
                    f*
```

In symbols, the identity every undergraduate computes and nobody calls by its true name:
$$ \boxed{\,d_M(f^*\omega) \;=\; f^*(d_N\,\omega)\,} \qquad\text{for all } \omega\in\Omega^k(N). \tag{$\star$}$$

**General proof (not a single element-chase).** Both `d∘f*` and `f*∘d` are ℝ-linear maps `Ω^k(N) → Ω^{k+1}(M)`, and every `k`-form is, *locally* and ℝ-linearly, a sum of terms `g·dh₁∧⋯∧dhₖ` with `g, hᵢ ∈ C^∞(N) = Ω^0(N)`. By linearity it suffices to prove (★) on one such term, and to prove it we need only three structural facts about `d` (the Leibniz/derivation rule, `d²=0`, `d` on functions), plus functoriality of `f*`, plus one base case. Compute:

$$
\begin{aligned}
f^*\bigl(d(g\,dh_1\wedge\cdots\wedge dh_k)\bigr)
  &= f^*\bigl(dg \wedge dh_1\wedge\cdots\wedge dh_k\bigr) &&(\text{Leibniz} + d^2=0\text{ kill the } dg\text{-tail terms})\\
  &= f^*(dg)\wedge f^*(dh_1)\wedge\cdots\wedge f^*(dh_k) &&(\text{pullback is an algebra hom for }\wedge)\\
  &= d(g\!\circ\! f)\wedge d(h_1\!\circ\! f)\wedge\cdots\wedge d(h_k\!\circ\! f) &&(\dagger)\\
  &= d\bigl((g\!\circ\! f)\, d(h_1\!\circ\! f)\wedge\cdots\bigr) &&(\text{Leibniz} + d^2=0,\text{ run backwards})\\
  &= d\bigl(f^*(g\,dh_1\wedge\cdots\wedge dh_k)\bigr).
\end{aligned}
$$

So the whole theorem reduces to the single starred step `(†)`: the **degree-0 naturality** of `d`,
$$ f^*(dg) \;=\; d(g\circ f) \qquad (g\in C^\infty(N)). $$
And *that* is the chain rule verbatim. Unfold both sides in local coordinates `x` on `M`, `y` on `N`:
$$ \bigl(f^*dg\bigr) = \sum_j \frac{\partial g}{\partial y^j}\,d(y^j\!\circ f) = \sum_j\frac{\partial g}{\partial y^j}\sum_i \frac{\partial f^j}{\partial x^i}\,dx^i, \qquad d(g\circ f)=\sum_i\frac{\partial (g\circ f)}{\partial x^i}\,dx^i. $$
Equating `dx^i` coefficients gives `∂(g∘f)/∂x^i = Σ_j (∂g/∂y^j)(∂f^j/∂x^i)` — the chain rule. **The naturality square commutes precisely because the chain rule holds**, and the higher-degree case is *forced* from the degree-0 case by the derivation axiom. Naturality is the chain rule with the coordinates erased.

### II.3 `d² = 0` is the equality of mixed partials — and it is NOT free

The second structural axiom, `d∘d = 0` (the composite `Ω^k ⇒ Ω^{k+1} ⇒ Ω^{k+2}` is the zero transformation), is **independent of naturality** and must be proved separately. (The zero transformation is *also* natural; naturality alone constrains nothing here. This is the geometric echo of Lesson 0007's caution: the square is one thing, the *laws* are another.) Its content is Clairaut/Schwarz:
$$ d(dg) = d\!\left(\sum_i \frac{\partial g}{\partial x^i}dx^i\right) = \sum_{i,j}\frac{\partial^2 g}{\partial x^j\partial x^i}\,dx^j\wedge dx^i = 0, $$
because `∂²g/∂x^j∂x^i` is **symmetric** in `(i,j)` while `dx^j∧dx^i` is **antisymmetric** — a symmetric tensor contracted with an antisymmetric one vanishes. So `d²=0` *is* the symmetry of mixed partials, dressed in wedge signs.

### II.4 The three degrees of vector calculus

On `M = ℝ³` the complex `Ω^0 → Ω^1 → Ω^2 → Ω^3` is the whole of vector calculus, and `d` is grad, curl, div in turn (after the metric identifications `♯/♭` and the Hodge star turning 2-forms back into vector fields):

| degree | `d` is | `d²=0` says |
|---|---|---|
| `Ω^0→Ω^1` | **grad** `f ↦ ∇f` | — |
| `Ω^1→Ω^2` | **curl** `F ↦ ∇×F` | `curl(grad f)=0` |
| `Ω^2→Ω^3` | **div** `F ↦ ∇·F` | `div(curl F)=0` |

The two famous vanishing identities of the third semester — *curl of a grad is zero*, *div of a curl is zero* — are **the same theorem** `d²=0`, read in two adjacent degrees. And the naturality square (★) is why all three transform correctly under change of coordinates: grad/curl/div are natural, hence coordinate-free, not artifacts of Cartesian `x,y,z`.

> **A sting worth feeling (House Rule honesty).** The translation forms↔fields uses the **musical isomorphisms** `♯/♭` and the Hodge star `⋆`, and these depend on a **metric**. The metric is *not* natural for an arbitrary smooth `f` — `♯/♭` commute only with *isometries*. That is the precise reason grad/curl/div do **not** pull back as cleanly as `d` does: `d` is the "real," metric-free natural object; grad/curl/div are its metric-shadows. When you change coordinates non-isometrically, `d` is unmoved, but the vector-calculus operators acquire Jacobian factors. This is also (looking ahead) exactly where the §IV engineering bug breeds.

### II.5 Where it is iso, what obstructs it elsewhere (House Rule #2)

**At the level of forms, `d : Ω^k ⇒ Ω^{k+1}` is strictly a one-way natural transformation — never a natural isomorphism.** Each component `d_M` is:

- **not injective:** it kills closed forms (`d(dg)=0`, `d(\text{const})=0`); its kernel is the *closed* `k`-forms `Z^k`, which is enormous (on `ℝⁿ`, by the Poincaré lemma, *every* closed form is exact, so `ker d` is as big as it can be);
- **not surjective:** because `d²=0`, its image lands inside the *closed* `(k+1)`-forms, missing any `(k+1)`-form that isn't closed — so the image is only the *exact* forms, `B^{k+1} ⊊ Z^{k+1}` whenever the manifold has topology.

There is no natural inverse; "integrate the form back" is not well-defined globally. The two obstructions to invertibility are named precisely: **kernel = closed forms** (kills injectivity) and **image = exact forms** (kills surjectivity), with `d²=0` the engine of both.

The isomorphism lives **one floor up**, after you quotient by `d`'s own degeneracy. Define
$$ H^k_{\mathrm{dR}}(M) \;=\; \frac{\ker\bigl(d:\Omega^k\to\Omega^{k+1}\bigr)}{\operatorname{im}\bigl(d:\Omega^{k-1}\to\Omega^k\bigr)} \;=\; \frac{\text{closed }k\text{-forms}}{\text{exact }k\text{-forms}}. $$
This quotient is well-defined *only because* `d²=0` (so `im ⊆ ker`). Because `d` is natural, `f*` descends to cohomology, so `H^k_{dR} : (Man∞)^op → Vect_ℝ` is itself a contravariant functor. Now the deep theorem:

> **de Rham theorem.** For every smooth manifold `M` there is a **natural isomorphism**
> $$ H^k_{\mathrm{dR}}(M) \;\cong\; H^k_{\mathrm{sing}}(M;\mathbb R), $$
> natural in smooth maps `f` (both sides contravariant functors `Man∞^op → Vect_ℝ`; the iso commutes with `f*`). The map is *integration of forms over chains*, `[ω] ↦ (c ↦ ∫_c ω)`, well-defined by Stokes (§II.6).

So the precise picture, and the line you must never blur:

- **`d` itself**: one-way `⇒`, *never* iso. The slogan "`d` is the iso" is **wrong**.
- **The obstruction to iso** is exactly `H^k_{dR}(M)`: the cokernel-over-kernel measuring how far `d` is from invertible. **It is a topological invariant** — `H^1_{dR}(S^1) ≅ ℝ ≠ 0` (the angle form `dθ` is closed but not exact; you cannot define a global single-valued angle on the circle), while `H^1_{dR}(ℝ^n)=0` (Poincaré lemma: on contractible space closed ⇒ exact).
- **Where you recover an iso**: pass to cohomology, and de Rham makes `H_dR` *naturally isomorphic* to a homotopy-invariant of the underlying space. The analytic operator `d` computes a topological invariant — that is the miracle.

This is the *exact* discipline of Lesson 0007's lens caution: parametricity/naturality gives you the *square for free*, but never an iso. The iso is always an extra theorem (there: Yoneda collapse to `get`/`set`; here: de Rham), and it holds only after you account for the operator's kernel and image.

### II.6 Adjacent first-class structure — Cartan, Stokes, Maxwell

**Cartan's magic formula and the Lie derivative.** Contraction `ι_X : Ω^k ⇒ Ω^{k-1}` (a *degree −1* natural transformation, natural in maps relating the vector fields) and `d` together build the Lie derivative:
$$ \mathcal L_X \;=\; d\,\iota_X + \iota_X\,d \qquad\text{on every } \Omega^k. $$
This says `L_X` is the *anticommutator* `{d, ι_X}` — `d` and `ι_X` are chain-homotopic to the generator of the flow. It is the engine behind the homotopy invariance of de Rham cohomology (the Poincaré lemma: on a contractible region the homotopy operator built from `ι` exhibits every closed form as exact, which is the inverse to `d` *on cohomology*).

**Stokes welds `d` to `∂`.** The generalized Stokes theorem,
$$ \int_M d\omega \;=\; \int_{\partial M}\omega, $$
says `d` and the boundary operator `∂` are **transpose** under the integration pairing `⟨−,−⟩ : Ω^k(M) × C_k(M) → ℝ`: `⟨dω, c⟩ = ⟨ω, ∂c⟩`. Cohomology (`d`) and homology (`∂`) are adjoint across this pairing; `d²=0` is dual to `∂²=0`. This is the algebraic seed of the de Rham theorem in §II.5.

**Maxwell.** Package the electromagnetic field as a 2-form `F` on spacetime. Then the **source-free half of Maxwell's equations is exactly**
$$ dF = 0 \quad\Longleftrightarrow\quad \nabla\!\cdot\!\mathbf B = 0,\;\; \nabla\!\times\!\mathbf E + \partial_t\mathbf B = 0. $$
Locally (Poincaré lemma) `dF=0 ⇒ F = dA` for a potential 1-form `A`; the **gauge freedom** `A ↦ A + dχ` leaves `F` unchanged *because `d(dχ) = d²χ = 0`*. **Gauge invariance is `d²=0`.** The other half `d⋆F = J` carries the sources (and the `⋆` is again metric-dependent — the §II.4 sting recurs).

### II.7 Uniqueness — naturality leaves no room (House Rule: not a free theorem)

Naturality + linearity is *not* enough to pin down `d` (the zero map is also natural). The precise statement:

> **Theorem (uniqueness of `d`).** There is a **unique** family of ℝ-linear maps `d_M : Ω^k(M) → Ω^{k+1}(M)`, natural in `M`, such that
> (i) on `Ω^0`, `d` is the ordinary differential `g ↦ dg`;
> (ii) `d` is an **antiderivation** of degree `+1`: `d(α∧β) = dα∧β + (−1)^{|α|}α∧dβ`;
> (iii) `d² = 0`.

Conditions (ii) and (iii) are *laws*, proved by induction on form-degree — **not** handed to you by naturality. And the *uniqueness* is a classification theorem (Kolář–Michor–Slovák, *Natural Operations in Differential Geometry*): in the category of jet bundles, the space of natural operators `Ω^k ⇝ Ω^{k+1}` of this kind is **finite-dimensional**, and for `d` it is **one-dimensional** — `d` is the only such operator up to scalar.

> **The cleanest statement of the parametricity boundary.** This is the differential-geometric twin of "a `forall`-polymorphic function can only re-route information it is given." Naturality forbids coordinate-dependent behavior; what survives is a finite, classifiable list. But note the asymmetry honestly: parametricity (when it applies) proves *your* map is natural; it *never* proves your map is *the only* natural one. Uniqueness is a separate classification theorem on both sides — in `Hask` you'd invoke Yoneda; here you invoke KMS. Never conflate "I am natural" with "I am unique."

### II.8 One honest worked element-chase — to keep Arnold happy (House Rule #5)

Take `f : ℝ² → ℝ`, `f(x,y) = x²y`, and the 0-form `g = u² ∈ Ω^0(ℝ)` (coordinate `u` on the target). We verify the degree-0 naturality square (★) by computing both composites on `g`.

*Down-then-across* (`f* ∘ d_ℝ`): first `d_ℝ g = 2u\,du ∈ Ω^1(ℝ)`. Pull back: replace `u ↦ f = x²y` and `du ↦ d(x²y) = 2xy\,dx + x²\,dy`:
$$ f^*(d g) = 2(x^2y)\,(2xy\,dx + x^2\,dy) = 4x^3y^2\,dx + 2x^4y\,dy. $$

*Across-then-down* (`d_{ℝ²} ∘ f*`): first `f^* g = g\circ f = (x^2y)^2 = x^4y^2 ∈ Ω^0(ℝ^2)`. Then
$$ d_{\mathbb R^2}(x^4y^2) = 4x^3y^2\,dx + 2x^4y\,dy. $$

The two agree, term by term. The middle equality is the chain rule `∂_x(x⁴y²) = (2u)|_{u=x²y}·∂_x(x²y) = 2x²y·2xy = 4x³y²`, exactly the `(†)` step of the general proof made arithmetic. **The square commutes.**

*And `d²=0`, chased once:* compute `d(d(x⁴y²)) = d(4x³y²\,dx + 2x⁴y\,dy)`. Term by term: `d(4x³y²\,dx) = ∂_y(4x³y²)\,dy∧dx = 8x³y\,dy∧dx`, and `d(2x⁴y\,dy) = ∂_x(2x⁴y)\,dx∧dy = 8x³y\,dx∧dy = -8x³y\,dy∧dx`. The sum is `8x³y\,dy∧dx − 8x³y\,dy∧dx = 0`. The two mixed partials `∂_y∂_x` and `∂_x∂_y` of `x⁴y²` are equal (both `8x³y`), and the opposite wedge signs annihilate them. **`d²=0` *is* Clairaut.**

*A second micro-chase, to feel `d²=0` doing the work in the square.* Take any `f : ℝ² → ℝ`, `ω = du` a 1-form on ℝ. Then `f*ω = f*(du) = d(u∘f) = df`, so `d(f*ω) = d(df) = 0` by `d²=0`. And `f*(dω) = f*(d du) = f*(0) = 0`. Both sides vanish; the square commutes — but notice the *content* on the left was carried by `d²=0`, **not** by the type. This is the geometric mirror of Lesson 0007: the type/parametricity gives you the *shape*; the law does the *work*.

---

## III. The Haskell module

We now cross to `Hask`, where — *unlike* `Man∞` — parametricity *does* hand us the naturality square for free. The module makes three things concrete and the *disanalogy* explicit:

1. **`Ω^k` as a computable presheaf:** forms are antisymmetrized multivariate-polynomial coefficient tensors, so `d`, pullback, `d²=0`, and graded Leibniz are *computable* and hence *testable* — `d²=0` becomes a QuickCheck property you run, not a slogan you assert.
2. **The naturality square as a QuickCheck law** (`prop_naturality`), generated over random polynomial forms and random smooth maps — the metamorphic test a single-grid suite structurally cannot have (the seam test of §IV).
3. **The honest boundary:** `d²=0`, graded Leibniz, and uniqueness are *separate properties / theorems*, explicitly **not** consequences of the `forall`. The rank-2 `NatΩ` wrapper shows where the `forall` *would* buy the square — and the comments mark, scrupulously, that it buys nothing else.

Required pragmas are listed in the module head. The code is type-correct **by reasoning** (this Windows box has no GHC — per NOTES, we type-check by rigorous reasoning and offer play.haskell.org for an actual run). Two deliberate corrections relative to a naïve first draft are called out inline: a 2-field constructor must be `data`, not `newtype`; and a stray `seq` guard is dropped.

```haskell
{-# LANGUAGE RankNTypes          #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE FlexibleInstances   #-}
-- DataKinds/KindSignatures/GADTs would be needed ONLY for the degree-indexed
-- 'FormAt k' variant sketched at the very end; the runnable core below does not
-- need them, so we do not enable what we do not use.

-- | The exterior derivative @d : Ω^k ⇒ Ω^{k+1}@ as a natural transformation
--   between the contravariant functors @Ω^k, Ω^{k+1} : Man^op → Vect@.
--
--   Source category:  Man^op  (smooth manifolds; morphisms are smooth maps;
--                              variance handled by ^op so squares draw forward).
--   Target category:  Vect_ℝ (real vector spaces; pullback & d are ℝ-linear).
--   Functor variance: Ω^k is CONTRAVARIANT on Man (pullback reverses arrows).
--
--   Naturality (the chain rule, as a square):  pullback f . d  ==  d . pullback f
--                                          ⇔    d (pullback f ω) = pullback f (d ω)
module ExteriorDerivative where

import           Data.List       (nub, foldl')
import qualified Data.Map.Strict as M
import           Test.QuickCheck

-- ---------------------------------------------------------------------------
-- A concrete model of forms on R^n. A k-form is a linear combination of basis
-- k-blades  dx_{i1} ∧ … ∧ dx_{ik}  (strictly increasing index list), each
-- carrying a coefficient that is itself a function of the point. Coefficients
-- are multivariate polynomials so that partial derivatives — and hence d, and
-- hence d²=0 — are *computable*, making every law below testable, not asserted.
-- ---------------------------------------------------------------------------

-- | A monomial over n variables: var-index ↦ exponent.
newtype Mono = Mono (M.Map Int Int) deriving (Eq, Ord, Show)

-- | A polynomial: coefficient per monomial.
newtype Poly = Poly (M.Map Mono Double) deriving (Eq, Show)

zeroP :: Poly
zeroP = Poly M.empty

constP :: Double -> Poly
constP 0 = zeroP
constP c = Poly (M.singleton (Mono M.empty) c)

-- | The coordinate function x_i as a polynomial.
varP :: Int -> Poly
varP i = Poly (M.singleton (Mono (M.singleton i 1)) 1)

addP :: Poly -> Poly -> Poly
addP (Poly a) (Poly b) = Poly (M.filter (/= 0) (M.unionWith (+) a b))

scaleP :: Double -> Poly -> Poly
scaleP 0 _        = zeroP
scaleP s (Poly a) = Poly (M.map (* s) a)

mulMono :: Mono -> Mono -> Mono
mulMono (Mono a) (Mono b) = Mono (M.unionWith (+) a b)

mulP :: Poly -> Poly -> Poly
mulP (Poly a) (Poly b) =
  Poly $ M.filter (/= 0) $ M.fromListWith (+)
    [ (mulMono m n, ca * cb) | (m, ca) <- M.toList a, (n, cb) <- M.toList b ]

-- | ∂/∂x_i of a polynomial — the engine of d.
diffP :: Int -> Poly -> Poly
diffP i (Poly a) = Poly $ M.filter (/= 0) $ M.fromListWith (+)
  [ (Mono m', fromIntegral e * c)
  | (Mono m, c) <- M.toList a
  , let e = M.findWithDefault 0 i m
  , e > 0
  , let m' = M.adjust (subtract 1) i m
  ]

-- ---------------------------------------------------------------------------
-- Forms. Stored as a map from a *sorted* index list (a basis blade) to its
-- polynomial coefficient. Sortedness encodes the wedge's antisymmetry: a
-- repeated index gives 0, and a swap flips sign (see 'blade'). THIS is the
-- structure that makes d²=0 = Clairaut a genuine check (§II.3).
-- ---------------------------------------------------------------------------

newtype Form = Form (M.Map [Int] Poly) deriving (Eq, Show)

-- | Smart constructor for c · dx_{is}: antisymmetrize. Repeated index ⇒ 0;
--   otherwise sort with the parity sign folded into the coefficient.
blade :: Poly -> [Int] -> Form
blade c is
  | hasDup is = Form M.empty
  | otherwise = let (sgn, sorted) = sortSign is
                in Form (M.singleton sorted (scaleP sgn c))
  where hasDup xs = length (nub xs) /= length xs

-- | Selection-sort returning (parity sign, sorted list).
sortSign :: [Int] -> (Double, [Int])
sortSign = go 1
  where
    go s []  = (s, [])
    go s xs  = let m             = minimum xs
                   (pre, _:post) = break (== m) xs
                   swaps         = length pre            -- bubbles to front
                   s'            = s * ((-1) ^^ swaps)
                   (s'', rest)   = go s' (pre ++ post)
               in (s'', m : rest)

zeroForm :: Form
zeroForm = Form M.empty

addForm :: Form -> Form -> Form
addForm (Form a) (Form b) = Form (M.filter (/= zeroP) (M.unionWith addP a b))

scaleForm :: Double -> Form -> Form
scaleForm s (Form m) = Form (M.map (scaleP s) m)

-- | Degree of a homogeneous form (Nothing if the zero form or inhomogeneous).
degForm :: Form -> Maybe Int
degForm (Form m) = case nub (map length (M.keys m)) of
  [k] -> Just k
  _   -> Nothing

-- | Wedge product (graded; antisymmetry handled by 'blade').
wedge :: Form -> Form -> Form
wedge (Form a) (Form b) = foldl' addForm zeroForm
  [ blade (mulP ca cb) (is ++ js)
  | (is, ca) <- M.toList a
  , (js, cb) <- M.toList b ]

-- ===========================================================================
-- THE EXTERIOR DERIVATIVE  d : Ω^k ⇒ Ω^{k+1}
--
--   d ( Σ c_I dx_I ) = Σ_I Σ_i (∂c_I/∂x_i) dx_i ∧ dx_I
--
-- This is the unique natural graded derivation of degree +1 with d²=0 that
-- restricts to the ordinary differential on 0-forms (Kolář–Michor–Slovák).
-- Uniqueness is a theorem ABOUT this operator — NOT something the types prove.
-- ===========================================================================

-- | Ambient dimension is passed in: which coordinates exist to differentiate by.
d :: Int    -- ^ n: number of ambient coordinates on this chart
  -> Form   -- ^ a k-form
  -> Form   -- ^ the (k+1)-form dω
d n (Form m) = foldl' addForm zeroForm
  [ blade (diffP i c) (i : is)
  | (is, c) <- M.toList m
  , i       <- [0 .. n - 1] ]

-- ===========================================================================
-- The source category Man^op, concretely: a smooth map  f : R^n → R^p  given
-- by p polynomial components induces the CONTRAVARIANT pullback
--   f* : Ω^k(R^p) → Ω^k(R^n).
-- ===========================================================================

-- | A smooth map as its tuple of component polynomials in the *source* coords.
--   @SmoothMap n p comps@ :  R^n → R^p,  comps !! j  is  f_j(x_0..x_{n-1}).
data SmoothMap = SmoothMap { srcDim :: Int, tgtDim :: Int, comps :: [Poly] }

-- | Substitute source polynomials into a target polynomial:  g ∘ f.
composePoly :: SmoothMap -> Poly -> Poly
composePoly f (Poly a) = foldl' addP zeroP
  [ scaleP c (monoEval m) | (m, c) <- M.toList a ]
  where
    monoEval (Mono e) =
      M.foldrWithKey (\j p acc -> mulP acc (powP (comps f !! j) p)) (constP 1) e
    powP _ 0 = constP 1
    powP q k = mulP q (powP q (k - 1))

-- | PULLBACK  f* : Ω^k(R^p) → Ω^k(R^n)   — the contravariant functor action.
--
--   f*( c dx_{i1}∧…∧dx_{ik} ) = (c∘f) · d f_{i1} ∧ … ∧ d f_{ik}
--   where  d f_j = Σ_a (∂f_j/∂x_a) dx_a   (a 1-form in the SOURCE coords).
--
--   Functoriality (verify, do not assume):  (g∘f)* = f*∘g* ,  id* = id.
pullback :: SmoothMap -> Form -> Form
pullback f (Form m) = foldl' addForm zeroForm
  [ wedgeAll (composePoly f c) (map dComp is)
  | (is, c) <- M.toList m ]
  where
    n        = srcDim f
    dComp j  = foldl' addForm zeroForm        -- d f_j as a 1-form in source coords
                 [ blade (diffP a (comps f !! j)) [a] | a <- [0 .. n - 1] ]
    wedgeAll c0 ones = foldl' wedge (blade c0 []) ones  -- start from 0-form (c∘f)

-- ===========================================================================
-- NATURALITY — the chain rule — as a commented EQUATION and a QuickCheck PROP.
--
--   COMMUTING SQUARE:        f*
--                  Ω^k(N) ─────────▶ Ω^k(M)
--                    │ d_N              │ d_M
--                    ▼                  ▼
--                  Ω^{k+1}(N) ──────▶ Ω^{k+1}(M)
--                            f*
--
--   LAW (point-free):  pullback f . d (tgtDim f)  ==  d (srcDim f) . pullback f
--
-- In Hask, the rank-2 'forall' over the chart object WOULD hand us this square
-- for free (parametricity). It hands us NOTHING ELSE: not d²=0, not Leibniz,
-- not uniqueness. We therefore test those three SEPARATELY below.
-- ===========================================================================

prop_naturality :: SmoothMapGen -> FormOn -> Bool
prop_naturality (SmoothMapGen f) (FormOn _ omega) =
      d (srcDim f) (pullback f omega)
  ==  pullback f (d (tgtDim f) omega)

-- d² = 0 — a LAW, earned by induction + Clairaut, NOT given by any forall.
-- (FormOn already carries the dimension; no 'seq' guard needed — a stray
--  'n == k `seq` …' line from an early draft is deliberately dropped here.)
prop_dd_zero :: FormOn -> Bool
prop_dd_zero (FormOn n omega) = d n (d n omega) == zeroForm

-- Graded Leibniz  d(α∧β) = dα∧β + (-1)^{|α|} α∧dβ — also a LAW, not free.
prop_leibniz :: FormOn -> FormOn -> Property
prop_leibniz (FormOn n a) (FormOn _ b) =
  degForm a /= Nothing ==>
    let Just da = degForm a
        lhs = d n (wedge a b)
        rhs = addForm (wedge (d n a) b)
                      (wedge (scaleForm ((-1) ^^ da) a) (d n b))
    in lhs == rhs

-- ---------------------------------------------------------------------------
-- Generators (small random polynomial forms / smooth maps on a fixed R^3, so
-- that grad/curl/div all appear and tests stay fast and exact).
-- ---------------------------------------------------------------------------

dimN :: Int
dimN = 3

-- NOTE: two fields ⇒ must be 'data', NOT 'newtype' (newtype takes exactly one).
data FormOn = FormOn Int Form deriving (Show)

instance Arbitrary FormOn where
  arbitrary = do
    k <- choose (0, dimN)
    let blades = combs k [0 .. dimN - 1]
    cs <- mapM (const arbPoly) blades
    pure (FormOn dimN
            (foldl' addForm zeroForm (zipWith (flip blade) blades cs)))

newtype SmoothMapGen = SmoothMapGen SmoothMap
instance Show SmoothMapGen where show _ = "<SmoothMap>"
instance Arbitrary SmoothMapGen where
  arbitrary = do
    cs <- vectorOf dimN arbPoly                 -- R^3 → R^3 polynomial map
    pure (SmoothMapGen (SmoothMap dimN dimN cs))

arbPoly :: Gen Poly
arbPoly = do
  terms <- choose (0, 3)
  ts <- vectorOf terms $ do
          i <- choose (0, dimN - 1)
          e <- choose (1, 2)
          c <- fromIntegral <$> (choose (-3, 3) :: Gen Int)
          pure (scaleP c (powVar i e))
  pure (foldl' addP zeroP ts)
  where powVar i e = iterate (mulP (varP i)) (constP 1) !! e

combs :: Int -> [a] -> [[a]]
combs 0 _      = [[]]
combs _ []     = []
combs k (x:xs) = map (x:) (combs (k - 1) xs) ++ combs k xs

-- ===========================================================================
-- WHERE THE 'forall' WOULD LIVE (the parametricity boundary, made literal).
--
-- A natural transformation Ω^k ⇒ Ω^{k+1} is, by Yoneda, one polymorphic
-- visitor. Wrapping the chart action in a rank-2 type makes the "you cannot
-- inspect the chart" argument concrete: any inhabitant MUST commute with every
-- Chart-homomorphism (= smooth map). That is the FREE naturality square — but
-- quantified ONLY over Chart-homs (constrained polymorphism weakens the free
-- theorem to C-homomorphisms, C = Chart). It still gives NOTHING about d²=0.
-- ===========================================================================

class Chart m where
  ambientDim :: m -> Int
  pullbackC  :: SmoothMap -> m -> m          -- contravariant action on this chart

-- one field ⇒ 'newtype' is correct here. RankNTypes is REQUIRED for this field.
newtype NatΩ f g = NatΩ (forall m. Chart m => f m -> g m)
-- d :: NatΩ (FormAt k) (FormAt (k+1))  -- with a DataKinds-indexed FormAt; that
-- degree-indexed variant is the only place GADTs/DataKinds/KindSignatures enter.
```

**Reading the module against the House Rules.** The `forall m` in `NatΩ` quantifies over the *object* of `Man` (the chart); parametricity's free theorem for it is *exactly* the naturality square — but **only** for `Chart`-homomorphisms (smooth maps), never arbitrary functions, because the constraint `Chart m =>` restricts the quantifier. And it is silent on `d²=0`, on graded Leibniz, and on uniqueness — each of which we therefore *test* (`prop_dd_zero`, `prop_leibniz`) or *cite* (KMS). This is the same scrupulous boundary as Lesson 0007: **the type buys the square; the laws are earned.**

---

## IV. Software-engineering case study — your reprojection pipeline leaks flux

### The system

A geophysical / CFD post-processing pipeline ingests a scalar potential `φ` (a pressure head, a geopotential) sampled on grid **A** (a lat/long grid or a simulation mesh) and must deliver the **velocity** `v = grad φ`, and downstream the **vorticity** `curl v` and the **flux**, onto a *different* grid **B** (a regular display grid, a coarser analysis grid, another model's mesh). The grid change is a smooth map `f : B → A` (each B-point is evaluated by where it lands in A), and "convert" is its pullback `f*` = **resample/reproject**.

The two commuting paths:

- **P1 — compute-then-convert:** `dφ` on A, then `f*` to B → `f*(d_A φ)`.
- **P2 — convert-then-compute:** `f* φ` onto B, then `d` on B → `d_B(f* φ)`.

The load-bearing law is the naturality square `d_B(f*φ) = f*(d_A φ)` — the chain rule of §II.2. The contributor invariant, the thing every reviewer should be able to recite:

> **Reprojecting a gradient field must equal taking the gradient of the reprojected potential.** Equivalently, one degree up: **the reprojected velocity must stay curl-free**, because `curl(grad φ) = 0` is `d²=0`, and `d²=0` is *preserved by `f*` exactly because `d` is natural*: `f*(ddφ) = dd(f*φ) = 0`.

### The bug — passes unit tests, fails in integration

The seductive "optimization": `f*` is implemented for *scalar* grids with high-order (bicubic) interpolation, but for *vector* fields someone resamples **each component independently**, or computes the gradient with a finite-difference stencil on grid B's spacing *after* a reprojection whose Jacobian the stencil never sees. Recall §II.4's sting: the vector operators carry metric/Jacobian factors that `d` does not, and a component-wise resample silently drops them. Now

$$ f^*(d_A \varphi)\;\neq\; d_B(f^*\varphi), $$

the two paths disagreeing by the interpolation's truncation/Jacobian error. Concretely the delivered velocity on B is **no longer curl-free**: `curl v_B = curl(f* grad φ) ≈ (commutator term) ≠ 0`. Because `d²=0` only survives transport when `f*` commutes with `d`, **breaking naturality manufactures spurious vorticity out of an irrotational field**, and **non-zero net flux through closed surfaces** that should integrate to zero.

**Why unit tests pass.** Every test fixes a *single* grid. On grid A alone, `curl(grad φ) = 0` to machine precision — the stencil is consistent with itself. The bug lives *only in the square*: only when two different discretizations meet across `f*`. There is no single-object test that exercises a *morphism between objects*, so the suite is green. (This is the precise structural reason the bug hides — a category-theoretic diagnosis, not a vibe.)

**How it manifests downstream.** A line integral of `v` around a closed loop becomes path-dependent (work isn't conserved); a streamline tracer spirals where the physics forbids it; a flux-balance check at the basin boundary leaks a slow drift that accumulates over a long run; a data-assimilation step diverges after many cycles. Classic "each module is correct, the seam is wrong," and it scales with how lossy `f` is — worst where `f` is far from a diffeomorphism (coarsening, pole singularities, masked coastlines), which is exactly §II.5's observation that `f*` is an iso only when `f` is a diffeomorphism.

### The refactor naturality LICENSES, with the audit trail in the type

Naturality is a *rewrite rule you are allowed to apply*: `f* ∘ d_A = d_B ∘ f*`. Three provably-safe moves:

1. **Hoist `d` to the cheap side.** If B is much coarser than A, `f*(d_A φ)` costs `O(|A|)` while `d_B(f* φ)` costs `O(|B|)`. Naturality says the answers are *equal*, so move the derivative to the smaller grid. A pure win, provably the same result.
2. **Consolidate repeated resamples.** A pipeline resampling `φ`, `grad φ`, and `curl grad φ` separately collapses to resampling `φ` **once** and taking all derivatives on B — *provided* the single `f*` is the natural one. Naturality is the theorem that makes the consolidation lossless.
3. **Drop a provably-exact term.** Any sub-expression `d(dα)` (or `curl grad`, `div curl`) is **statically zero** by `d²=0`, and stays zero after any reprojection by naturality. The compiler/runtime can delete the branch — and this is the refactor most worth auditing, because the *buggy* code is exactly the code that secretly relied on that branch being non-zero.

**The audit trail in the type and in a property.** Wrap fields in a degree-indexed newtype exposing only a *single, natural* pullback and a *single* `d`, so the two paths are literally the same code path. Required pragmas: `{-# LANGUAGE DataKinds, KindSignatures, RankNTypes, ScopedTypeVariables, TypeOperators #-}` (the last two plus `GHC.TypeLits` only for the `k + 1` degree arithmetic).

```haskell
newtype Form (k :: Nat) m = Form { runForm :: Grid m -> Tensor k }
d        :: Form k m -> Form (k + 1) m                  -- the ONLY exterior derivative
pullback :: Smooth b a -> Form k a -> Form k b          -- the ONLY pullback (contravariant)

-- the seam test the unit suite was MISSING (metamorphic, over random grids+maps):
prop_d_commutes_with_pullback :: Smooth b a -> Form k a -> Bool
prop_d_commutes_with_pullback f w =
  d (pullback f w) `approxEq` pullback f (d w)          -- P2 == P1

prop_dd_zero_after_pullback :: Smooth b a -> Form 0 a -> Bool
prop_dd_zero_after_pullback f phi =
  d (d (pullback f phi)) `approxEq` zeroForm            -- curl-grad stays zero
```

**Do not oversell the `forall`.** Parametricity in `pullback`'s value-type gives the *shape* `pullback f . φ = φ . pullback f` for natural `φ` — the square's silhouette — but it does **not** prove `d` is *the* exterior derivative (degree-0 agreement + antiderivation + `d²=0` are extra axioms), and it does **not** prove `d²=0`. Those remain separate obligations, which is why `prop_d_commutes_with_pullback` and `prop_dd_zero_after_pullback` are *runtime* properties, not type-level guarantees. A green `prop_d_commutes_with_pullback` is the certificate that licenses refactors (1)–(3).

### A second domain — incremental view maintenance

Objects: **database states**; morphisms: **schema/key remappings** `f` (a re-partition, a rollup-key change, a tenant migration). The functor `View` pulls a state back along `f` (contravariant: a view defined on the *target* schema is computed on the *source*). The role of `d` is played by the **delta operator** `Δ` of incremental view maintenance; the telescoping identity `Δ`-of-`Δ`-of-cumulative collapses, playing `d²=0`. The load-bearing law: **`Δ(f* table) = f*(Δ table)`** — "recompute the delta after re-partitioning = re-partition the delta." The **integration-only bug**: a maintenance job applying deltas computed under the *old* partitioning to a *re-partitioned* materialized view — every per-partition unit test passes (deltas are self-consistent within a partition), but the global aggregate **double-counts or drops rows at partition boundaries**, drifting from a full recompute over many cycles (the exact analogue of the flux leak). The licensed refactor is identical: hoist `Δ` to the cheaper side, delete telescoping zero-terms, guarded by the metamorphic property `Δ ∘ f* = f* ∘ Δ`.

---

## V. The cross-field web — one square, photographed in many sciences

This room sits inside the recurring thesis of Lesson 0008: *it is the same square every time.* Here are its incarnations, each with its variance and its honest boundary.

- **Lesson 0004 (contravariance).** `Ω^k` is the geometric `Op`: pullback `f*` is `contramap`, reversing arrows because forms eat tangent vectors and duals pull back. The §II.1 functoriality chase `(g∘f)* = f*∘g*` is `contramap`'s composition law.
- **Lesson 0005 (natural transformations).** `d` *is* the §0005 object, degree-shifted: a family `d_M`, one per object, with a commuting square per morphism. The square is the *only* thing 0005 promised — and here, where there is no parametricity, it must be *proved* (it is the chain rule).
- **Lesson 0006 (Yoneda).** `d`-as-`NatΩ` is a single polymorphic visitor; Yoneda is the reason "a natural transformation is one piece of data." But Yoneda forcing uniqueness in `Hask` has its geometric twin in **KMS** forcing uniqueness here (§II.7) — *different theorems, same slogan*: naturality leaves a finite, classifiable list.
- **Lesson 0007 (lenses) — the load-bearing analogy.** 0007's caution was: *parametricity gives the square, never an iso; the iso (get/set) is an extra Yoneda theorem.* This room is the same sentence with the nouns swapped: *naturality gives the square (the chain rule), never an iso; the iso (`H_dR ≅ H_sing`) is an extra de Rham theorem, holding only after you quotient out `d`'s kernel and image.* If you understood why "the lens type doesn't prove the laws," you already understand why "`d` isn't invertible but its cohomology is."
- **Lesson 0008 (`det`, double-dual).** `det` was natural in the *ring*; `ev` natural in the *space*; `d` natural in the *manifold*. The general-proof technique is identical to `det`'s: *the same polynomial / the same local formula on both sides*, with a structure-preserving map sliding through `+`, `×`, and (here) `∂`. The Leibniz formula for `det` and the local formula for `d` play the same role.
- **Physics.** Source-free Maxwell `dF=0`, gauge invariance `A↦A+dχ` ⇔ `d²=0`, and the whole apparatus of differential forms in GR and gauge theory.
- **Topology.** de Rham cohomology, the Poincaré lemma, `H^1(S^1)≅ℝ` — the analytic `d` computing a topological invariant.
- **Homological algebra.** `d²=0` is *the* axiom of a cochain complex; `H = ker/im` is its homology; Stokes' `⟨dω,c⟩=⟨ω,∂c⟩` is the `d`/`∂` adjunction that seeds de Rham. Every chain complex in algebra is this room's skeleton.

---

## VI. Arnold problems

Arnold's rule: *an abstraction that cannot survive a worked example is nonsense.* Chase elements; compute; do not hide behind diagrams.

1. **(The defining chase.)** Let `f : ℝ² → ℝ²`, `f(x,y) = (x+y,\;xy)`, with target coordinates `(u,v)`. Take `ω = u\,dv ∈ Ω^1(ℝ²)`. Compute `f*ω` and `d(f*ω)` directly, then compute `f*(dω)`, and verify (★) term by term. Identify exactly which step is the chain rule.

2. **(d² = 0 is Clairaut.)** For `g(x,y,z) = x²yz³`, compute `dg`, then `d(dg)`, writing every `dxⁱ∧dxʲ` term. Show the cancellation explicitly and name, for each cancelling pair, the two mixed partials that are equal by Clairaut.

3. **(grad/curl/div are one operator.)** On `ℝ³`, take `g = xyz`. Compute `dg` (grad) and then `d(dg)` (curl of grad), confirming `0`. Separately take the 1-form `ω = -y\,dx + x\,dy` (the rotation field) and compute `dω` (its curl as a 2-form). Is `ω` closed? exact? What does your answer say about `H^1`?

4. **(The circle obstructs the iso.)** On `ℝ² \ {0}` consider `ω = \dfrac{-y\,dx + x\,dy}{x²+y²}`. Show `dω = 0` (closed). Show that `ω` is *not* `dg` for any global smooth `g` (hint: integrate `ω` around the unit circle; what would `∮ dg` have to be?). Conclude `H^1_{dR}(ℝ²\{0\}) ≠ 0`, and connect this to "you cannot define a global single-valued angle." Which failure of `d` — injectivity or surjectivity — does this exhibit?

5. **(Pullback is contravariant — chase functoriality.)** Let `f : ℝ → ℝ²`, `f(t)=(t², t³)`, and `g : ℝ² → ℝ`, `g(u,v)=u+v`. For the 1-form `dg = du+dv` on `ℝ²`, compute `f*(dg)` and `(g∘f)' dt = d(g∘f)`, and check they agree. Then verify `(g∘f)* = f*∘g*` on `dw` for a coordinate `w` on the final `ℝ`, watching the composition order flip.

6. **(The parametricity boundary, by counterexample.)** Exhibit an ℝ-linear, *natural* family `e_M : Ω^k(M) → Ω^{k+1}(M)` that is **not** `d` — e.g. the zero map, or (sketch why) a nonzero scalar multiple `λd`. Conclude that naturality alone does not pin down `d`. Then state precisely which *additional* axiom of §II.7 rules out the zero map, and which rules out `2d`. (Moral: in `Hask` you would invoke Yoneda; here, KMS.)

7. **(Maxwell / gauge.)** With `A` a 1-form (the potential) and `F = dA`, verify `dF = 0` is automatic. Then show that replacing `A` by `A + dχ` leaves `F` unchanged, and name the single axiom responsible. Why is "gauge invariance" therefore *the same fact* as "curl of a grad is zero"?

8. **(Cartan, by hand.)** On `ℝ²` with `X = ∂/∂x` and the 2-form `ω = dx∧dy`, compute `ι_X ω`, then `d(ι_X ω)`, then `ι_X(dω)`, and assemble `L_X ω = d ι_X ω + ι_X d ω`. Check against the flow of `X` (translation in `x`): does `ω` change? What does your `L_X ω` say it should?

---

## VII. Read-next

- **Backward:** Lesson 0007 (*Lenses are natural transformations*) — re-read its closing caution about parametricity-vs-laws-vs-iso with this room in mind; the two are the same sentence. Lesson 0008 (*Basic notions of natural transformations*) — `det` and `ev` are the same proof technique as `d` (same formula on both sides, structure-preserving map sliding through).
- **Sideways:** Lesson 0004 (*Contravariant functors*) for the pullback's `contramap` skeleton.
- **Forward:** *Profunctor optics & `dimap`* (owed since 0004) — pullback is a contravariant `lmap`, and `d` is a transformation between two such profunctors; the variance bookkeeping is exactly `dimap (pullback f) id` across source vs. target degree. After that, **adjunctions** — Stokes' `⟨dω,c⟩=⟨ω,∂c⟩` is the cleanest first adjunction in geometry, and the `d`/`∂` transpose is the gateway to homological algebra.
- **Primary sources:** Kolář–Michor–Slovák, *Natural Operations in Differential Geometry* (the uniqueness/classification of `d`); Bott–Tu, *Differential Forms in Algebraic Topology* (de Rham, the Poincaré lemma via the Cartan homotopy operator); Spivak, *Calculus on Manifolds* (Stokes, the chain-rule-as-pullback at the most concrete altitude). For the FP thread, Wadler's *Theorems for Free!* remains the parametricity reference — and the standing invitation: bring me (the teacher) any element-chase that didn't close, and we'll chase it together.

*And remember the offer from NOTES: this lesson can be `runghc`-checked on play.haskell.org (this box has no GHC), or a NotebookLM audio-overview / hard-quiz can be generated against the Yukita notebook for a second voice on naturality.*
