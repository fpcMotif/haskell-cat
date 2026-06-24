# Worked solutions — Room 2, *The determinant* (`0008-deep/02-the-determinant.md`)

## Honest preamble: the literal "Problems" list is not in this checkout

I read the target file in full. **It has no "Problems" / "Arnold problems" section** — it ends at §11 *Read next*. Its companion `02-the-determinant.hs` has no problems list either (its closing block is a QuickCheck harness, not exercises).

Across `0008-deep/`, every room that *names* a problems section immediately defers to an external field. Room `09` restates its problems inline "for reading flow," revealing the fixed template these rooms share — an escalating set: *(1) pin variance and build a component; (2) discover a single instance is not faithful; (3) break the iso by dropping a hypothesis and locate where rigidity dies; (4) do a surjectivity/section collapse by hand; (5) dualize and feel contravariance bite; (6) a representability/uniqueness capstone* — plus the Haskell free-theorem exercise the series runs everywhere.

So the `problems` field for room 02 lives in structured metadata that **is absent from this repo** (the whole `0008-deep/` tree is git-untracked). Rather than refuse, I reconstruct the room-02 problem set from the Arnold-style seeds the lesson plants *explicitly* in its own prose — each item below quotes the sentence in the `.md` that seeds it — and solve every one rigorously. **Where I am reconstructing rather than transcribing, I say so.**

The grading spine, stated once and enforced throughout (House Rules 1–4 of the lesson): **the naturality square is FREE, the group-hom law `det(AB)=detA·detB` is EARNED, the iso is CONDITIONAL on `SK₁=0`.** Conflating any two is the trap.

---

## Problem 1 — Pin the variance; build the component; prove naturality with no element selected

**Restatement.** Name source category, target category, and the variance of both `GLₙ` and `𝔾ₘ`. Then prove `det : GLₙ ⇒ 𝔾ₘ` is natural — the square `φ(det_R A) = det_S(φ·A)` for *all* `A` at once — without choosing a single matrix. (Seed: §2 "Both functors are **covariant**"; §3 "A *general* proof of naturality — not one element".)

**Solution.**

*Categories and variance.* Source `𝐂𝐑𝐢𝐧𝐠` (commutative unital rings, morphisms = ring homs preserving `+,×,0,1`); target `𝐆𝐫𝐩`. Both functors `𝐂𝐑𝐢𝐧𝐠 → 𝐆𝐫𝐩` are **covariant**:

- `GLₙ`: on objects `R ↦ GLₙ(R)`; on `φ: R→S`, `GLₙ(φ)` acts **entrywise**, `(a_{ij}) ↦ (φ a_{ij})`. Covariant: `φ: R→S` gives `GLₙ(R) → GLₙ(S)`, a *push-forward*, no pullback. Well-defined into `GLₙ(S)` because `φ` is a ring hom: `AA⁻¹ = I ⟹ φ(A)φ(A⁻¹) = φ(I) = I`, so `φ(A)` is invertible.
- `𝔾ₘ = GL₁`: `R ↦ R^×`; on `φ`, restrict to units. Covariant; lands in `S^×` since `φ(u)φ(u⁻¹)=φ(1)=1`.

There is **no contravariant dual inside the transformation** (House Rule 1). The dual one *feels* lives on the representing rings (Problem 8), and `𝐂𝐑𝐢𝐧𝐠^op ≃ 𝐀𝐟𝐟𝐒𝐜𝐡` makes `GLₙ, 𝔾ₘ` affine group schemes — but the `det` square is covariant throughout.

*Component.* `det_R : GLₙ(R) → R^×`, `A ↦ det_R(A)` by the Leibniz polynomial (below). It lands in `R^×` because `det A · det A⁻¹ = det I = 1` — note this invokes Problem 6's multiplicativity (an *earned* fact, proved independently via `Λⁿ`, so the appeal is not circular).

*General naturality (Proof A — polynomiality).* Over any commutative ring,
$$\det_R(a_{ij}) = \sum_{\sigma\in S_n}\operatorname{sgn}(\sigma)\prod_{k=1}^n a_{k\,\sigma(k)} \in R.$$
This is **one fixed element `D ∈ ℤ[x₁₁,…,x_{nn}]`**, the same integer polynomial for every ring — a *polynomial law*. A ring hom `φ` preserves `+,×,1,−1` (hence signs), so it commutes with evaluation of any integer polynomial. Induct on the term structure of `D`:
- base: `φ(1)=1`, `φ(a_{ij}) = (φA)_{ij}`;
- step: `φ(x+y)=φx+φy`, `φ(xy)=φx·φy`.

Therefore
$$\varphi\!\Big(\sum_\sigma\operatorname{sgn}(\sigma)\prod_k a_{k\sigma(k)}\Big)=\sum_\sigma\operatorname{sgn}(\sigma)\prod_k\varphi(a_{k\sigma(k)})=\det_S(\varphi A).$$
The square commutes for **every `A` simultaneously**. No field, no invertibility used — only that `φ` is a ring hom. **Polynomiality *is* the naturality.** ∎

**Ledger.** Earned here — the *square*. NOT earned here — that each `det_R` is a *group* homomorphism (Problem 6), nor injectivity/iso (Problems 4–5). Do not let "the square is free" smuggle in the group law.

---

## Problem 2 — The sting: show a *single-target* analogue of `det` is **not** natural

**Restatement.** The lesson stresses `𝔾ₘ` is the **functor of units**, and warns that picking a *fixed, basis- or block-dependent* rank-one target breaks naturality — the exact analogue of Room 1's "the single dual `Id ⇒ (−)*` is **not** natural." Exhibit such a non-natural would-be `det` and locate the precise obstruction. *(Reconstructed item, modelled on the room's "show the analogue is NOT natural" sting. I solve three natural readings.)*

**Reading (a): the target is fixed, not functorial.** Suppose someone defines, for every ring, a scalar by *"the determinant computed in a fixed reference ring `R₀`"* — a map `GLₙ(R) → R₀^×` via some chosen embedding. The naturality square requires a *family of arrows of the target functor* `𝔾ₘ(φ): R^× → S^×` to close it. With a frozen `R₀` there is no `φ`-indexed vertical arrow on the right; the square is **ill-typed**, exactly as a "dual into a fixed space" is in Room 1. Obstruction: naturality is a statement *about every `φ`*; a constant target has no `𝔾ₘ(φ)` to commute with.

**Reading (b): a functorial-looking but choice-dependent scalar that is natural-as-sets but NOT a homomorphism.** Define
$$\mathrm{topleft}_R(A) := a_{11},$$
the `(1,1)` entry of `A`, viewed in `R` ("the determinant of the top-left `1×1` block"). This *is* compatible with base change entrywise — `φ(a_{11}) = (φA)_{11}` — so the **underlying-set square commutes**: `topleft` is a natural transformation `GLₙ ⇒ U` into the *forgetful* set functor `U(R)=R`. But it is **not** a natural transformation of *group*-valued functors `GLₙ ⇒ 𝔾ₘ`, for two independent reasons:

1. *It need not land in units.* Over `R=ℤ`, `A = [[0,1],[-1,0]] ∈ GL₂(ℤ)` (det `= 1`) has `a_{11}=0 ∉ ℤ^×`. So `topleft` does not even define a map into `𝔾ₘ`.
2. *It is not multiplicative.* Take, over `R=ℤ`,
$$B=\begin{pmatrix}1&1\\0&1\end{pmatrix},\quad C=\begin{pmatrix}1&0\\1&1\end{pmatrix},\qquad BC=\begin{pmatrix}2&1\\1&1\end{pmatrix}.$$
Both `B,C ∈ GL₂(ℤ)` (each det `= 1`). Then `topleft(B)=1`, `topleft(C)=1`, so `topleft(B)·topleft(C)=1`, but `topleft(BC) = (BC)_{11} = 2 ≠ 1`. The failure is structural: `(BC)_{11} = Σ_k B_{1k}C_{k1} = 1·1 + 1·1 = 2`, **not** `B_{11}C_{11} = 1`. A single off-diagonal term wrecks multiplicativity.

So `topleft` is natural *as a transformation of underlying sets* but **not** a natural transformation `GLₙ ⇒ 𝔾ₘ` of *group*-valued functors. This is exactly the obstruction Problem 6 isolates: the square is cheap; being a homomorphism is the content, and only the `Λⁿ`-derived `det` has it.

**Reading (c): the inner-product / basis-dependent scalar — the closest Room-1 analogue.** Over `R=ℝ`, define `g(A) := ⟨Ae₁, e₁⟩ = a_{11}` using the *chosen* standard inner product. A change of coordinates is conjugation: with `P = [[1,1],[0,1]] ∈ GL₂(ℝ)` and `A = [[2,0],[0,1]]`,
$$P^{-1}AP=\begin{pmatrix}1&-1\\0&1\end{pmatrix}\begin{pmatrix}2&0\\0&1\end{pmatrix}\begin{pmatrix}1&1\\0&1\end{pmatrix}=\begin{pmatrix}2&1\\0&1\end{pmatrix},$$
so `g(P⁻¹AP) = 2`, while a different `P` would give a different top-left entry — whereas `det(P⁻¹AP)=det A` always. So `g` depends on the coordinate choice and is **not** conjugation-invariant; `det` is the unique coordinate-free scalar because it is the action on `Λⁿ` (Problem 8 uniqueness), carrying *no* basis data beyond a global sign. This is Room 1's moral: the honest invariant requires *no choice*; the choice-dependent surrogate is the non-natural one.

**Verdict.** The legitimate `det` is natural because (i) its target is the *functor* `𝔾ₘ`, supplying `𝔾ₘ(φ)` to close every square, and (ii) it is the *functorial* scalar `Λⁿ`, hence a homomorphism landing in units. Any analogue that fixes the target, reads off a non-functorial piece of `A`, or fails to be multiplicative loses one of these and the square (or the homomorphism property) collapses at the point identified above.

---

## Problem 3 — Break the iso: the worked obstruction at `(n,k)=(2,𝔽₃)`

**Restatement.** Over a field, `det` realizes the abelianization `GLₙ(k)^{ab} ≅ k^×` for `n≥3` and for `n=2` with `|k|>3`. **Find where this iso fails** for `(2,𝔽₃)`, computing the discrepancy group exactly. (Seed: §6(iii) "The worked obstruction at `(2,𝔽₃)`".)

**Solution.** Keep two equalities scrupulously apart:

1. **`SLₙ(k) = Eₙ(k)`** (special-linear = generated by elementary matrices). This is **Gaussian elimination** and holds for **every** field and every `n` — a determinant-1 matrix row-reduces to `I` using only elementary transvections. *Never fails.*
2. **`Eₙ(k) = [GLₙ(k), GLₙ(k)]`** (Whitehead). This holds for `n≥3` over every field, and for `n=2` over every field **except `𝔽₂` and `𝔽₃`.** *This is where the exception lives.*

**The computation at `(2,𝔽₃)`.**
- `|GL₂(𝔽₃)| = (3²−1)(3²−3) = 8·6 = 48`.
- `det: GL₂(𝔽₃) ↠ 𝔽₃^× ≅ C₂`, so `|SL₂(𝔽₃)| = 48/2 = 24`.
- The commutator subgroup is `[GL₂(𝔽₃),GL₂(𝔽₃)] = Q₈`, the quaternion group of order **8** — a *proper* subgroup of `SL₂(𝔽₃)` (which has order 24). (Indeed `SL₂(𝔽₃) ≅ Q₈ ⋊ C₃`, the binary tetrahedral group `2T`.)
- Hence the abelianization has order
$$|GL_2(\mathbb F_3)^{ab}| = \frac{|GL_2(\mathbb F_3)|}{|[GL_2,GL_2]|} = \frac{48}{8} = 6,\qquad GL_2(\mathbb F_3)^{ab}\cong C_6.$$

**Where the iso dies.** `det` factors through the abelianization, `GL₂(𝔽₃)^{ab} → 𝔽₃^× = C₂`. But the source has order 6, the target order 2. The induced map is the quotient `C₆ ↠ C₂`, with **kernel `C₃`**. That `C₃` is exactly
$$SL_2(\mathbb F_3)/[GL_2(\mathbb F_3),GL_2(\mathbb F_3)] = SL_2(\mathbb F_3)/Q_8 \cong C_3,$$
the part `det` **kills** (it is inside `SL₂ = ker det`) but **abelianization does not**. So `det` does *not* realize the abelianization at `(2,𝔽₃)`. The slogan "`det` = abelianization over a field" is field-**and**-size-specific.

`(2,𝔽₂)` fails analogously and is the *only other* field exception: `GL₂(𝔽₂) ≅ S₃`, so `GL₂(𝔽₂)^{ab} ≅ C₂`, while `𝔽₂^× = 1`; again `det` is not the abelianization (here it is even trivial while the abelianization is `C₂`). For all other `(n,k)` both equalities hold and `det` *is* the abelianization. ∎

---

## Problem 4 — Surjectivity and the natural section, by hand; the short exact sequence of functors

**Restatement.** Show `det_R` is **onto** `R^×` for every `R`, exhibit a **natural section**, and assemble the short exact sequence of group-valued functors. (Seed: §6(i) "split epimorphism for every `R`"; §6(ii) the SES.)

**Solution.** For any unit `u ∈ R^×` put
$$s_R(u) := \mathrm{diag}(u,1,\dots,1) \in GL_n(R),\qquad \det_R\big(s_R(u)\big) = u\cdot 1\cdots 1 = u.$$
So `det_R ∘ s_R = id_{R^×}`: `det_R` is a **split epimorphism** for every `R`. (`s_R(u)` is invertible with inverse `diag(u⁻¹,1,…,1)`, so it genuinely lives in `GLₙ(R)`.)

*The section is natural.* For `φ: R→S`,
$$GL_n(\varphi)\big(s_R(u)\big) = \mathrm{diag}(\varphi u,1,\dots,1) = s_S\big(\varphi(u)\big),$$
i.e. `GLₙ(φ) ∘ s_R = s_S ∘ 𝔾ₘ(φ)` — the section square commutes. So `s: 𝔾ₘ ⇒ GLₙ` is a natural transformation splitting `det`. Note `det` is *not* a natural **iso**: the section is one-sided; `s_R ∘ det_R ≠ id` because the kernel is huge (Problem 5).

*Kernel is a functor.* `SLₙ(R) := ker(det_R)`; the kernel of a natural transformation of group-valued functors is itself a functor (functoriality of `ker` along the naturality square). Because `det` is natural, exactness holds at every `R` **simultaneously**:
$$1 \longrightarrow SL_n \longrightarrow GL_n \xrightarrow{\ \det\ } \mathbb G_m \longrightarrow 1.$$
A short exact sequence **of functors** `𝐂𝐑𝐢𝐧𝐠 → 𝐆𝐫𝐩`, split on the right by `s`. `SLₙ` is large — `[[1,1],[0,1]] ∈ SL₂(R)` is `≠ I` whenever `1 ≠ 0` in `R` (i.e. `R` is not the zero ring) — so `det_R` is wildly non-injective for `n≥2`: a non-mono component can never be an iso (Problem 5). ∎

---

## Problem 5 — Locate the iso exactly: `SK₁` is the obstruction

**Restatement.** Over a general ring, `det` is a *natural transformation* but only conditionally a *natural isomorphism*. Identify the precise obstruction and the class of rings on which `det` *is* an iso. (Seed: §6(iii) boxed formula `K₁(R) ≅ R^× ⊕ SK₁(R)`.)

**Solution.** Stabilize: `GL(R) = colim_n GLₙ(R)` and
$$K_1(R) := GL(R)^{ab} = GL(R)/[GL(R),GL(R)] = GL(R)/E(R),$$
where `E(R)=[GL(R),GL(R)]` by the **Whitehead lemma** (after stabilizing, every commutator of invertibles is a product of elementaries; conversely `E(R)` is perfect, `[E,E]=E`). `det` is multiplicative (Problem 6) and kills commutators, so it descends to `det: K₁(R) → R^×`. By Problem 4 it is split surjective with the *same* section `s`. Hence it splits (as abelian groups, `K₁` being abelian):
$$\boxed{\,SK_1(R) := \ker\big(\det: K_1(R)\to R^\times\big) = SL(R)/E(R),\qquad K_1(R)\cong R^\times \oplus SK_1(R).\,}$$

Therefore:
$$\det:\ K_1 \xrightarrow{\ \cong\ } \mathbb G_m \quad\Longleftrightarrow\quad SK_1(R)=0,$$
i.e. iff every stably-special-linear matrix is a product of elementaries. **`SK₁(R)` is the exact obstruction.**

- **`SK₁ = 0`** (so `det` is a genuine natural iso `K₁ ≅ 𝔾ₘ`) for: **fields, local rings, Euclidean domains and PIDs** (Gaussian elimination *is* reduction to elementaries), **semilocal rings, `ℤ` and rings of integers** (Bass–Milnor–Serre). E.g. `K₁(ℤ) ≅ ℤ^× = {±1}`.
- **`SK₁ ≠ 0`** in general: coordinate rings of certain affine varieties (Bass–Milnor–Serre), and some group rings `ℤ[G]` — where `SK₁` feeds the **Whitehead torsion** `Wh(G) = K₁(ℤ[G])/(±G)` of the `s`-cobordism theorem. There a special-linear matrix can fail to be a product of elementaries and **`det` cannot be inverted naturally.**

**Sharpest form (House Rule 2).** `det: GLₙ ⇒ 𝔾ₘ` is **always** a component-wise split-surjective natural transformation; it upgrades to a natural iso onto the abelianization `K₁ ≅ 𝔾ₘ` **exactly on rings with `SK₁=0`.** Note the *unstable* `SLₙ/Eₙ` at a fixed `n` may be nonzero even when stable `SK₁` vanishes — and even over a field the unstable abelianization at small `n` has the `(2,𝔽₂),(2,𝔽₃)` exceptions of Problem 3. ∎

---

## Problem 6 — Haskell: state exactly what parametricity gives, and discharge what it does not

**Restatement.** Give type-correct Haskell for `det` and base change, identify the *one* free theorem constrained parametricity yields, and prove (by hand) the things it does **not** give — chiefly `det(AB)=detA·detB`. (Seed: §7 "what parametricity does *not* give"; §9's typed audit.)

**Solution. The skeleton (self-contained; matches the module in `02-the-determinant.hs`):**

```haskell
{-# LANGUAGE ScopedTypeVariables #-}

import Data.List (transpose)

class CRing r where
  zero, one :: r
  add, mul  :: r -> r -> r
  neg       :: r -> r

newtype RingHom r s = RingHom { appHom :: r -> s }   -- INVARIANT: preserves +,*,0,1

newtype Matrix r = Matrix { rows :: [[r]] }

glMap :: RingHom r s -> Matrix r -> Matrix s          -- base change = apply φ entrywise
glMap (RingHom phi) (Matrix xss) = Matrix (map (map phi) xss)

det :: forall r. CRing r => Matrix r -> r             -- one integer-polynomial law, every ring
det (Matrix xss) = go xss
  where
    go :: [[r]] -> r
    go []        = one
    go [[x]]     = x
    go m@(r0:_)  = foldr add zero
                     [ sign j (mul (r0 !! j) (go (minor j m)))
                     | j <- [0 .. length r0 - 1] ]
    go _         = one
    sign :: Int -> r -> r
    sign j t     = if even j then t else neg t
    minor :: Int -> [[r]] -> [[r]]
    minor j m    = [ [ x | (i,x) <- zip [0..] row, i /= j ] | row <- drop 1 m ]

matMul :: CRing r => Matrix r -> Matrix r -> Matrix r  -- only to STATE multiplicativity
matMul (Matrix a) (Matrix b) =
  Matrix [ [ foldr add zero (zipWith mul row col) | col <- transpose b ] | row <- a ]
```

Type-check audit: `det` uses only `CRing` ops — no `Eq`, `Ord`, division — which is exactly what makes it a *polynomial law*. `go` is total via the `[]`, `[[x]]`, and fallback arms (the fallback is unreachable for square matrices but keeps the match exhaustive). `ScopedTypeVariables` plus the explicit `go :: [[r]] -> r` scope `r` into the helper. `sign j` realizes the first-row cofactor sign `(−1)^j`, and `minor j m` drops the first row and column `j` — the correct minor for first-row Laplace expansion, valid over any commutative ring. `transpose` comes from `Data.List`.

**The free theorem you DO get — and only this.** `det :: forall r. CRing r => Matrix r -> r` is *constrained*-polymorphic. By **constrained parametricity**, the free theorem ranges over **`CRing`-homomorphisms only** (not arbitrary functions `r→s`): for every lawful `φ :: RingHom r s`,
$$\texttt{appHom phi (det m) == det (glMap phi m)}.$$
That is **exactly the naturality square** of Problem 1 — "reduce mod p then det = det then reduce mod p" — obtained from the type with no induction. The quantifier over *homomorphisms* is load-bearing: a `φ` that fails to preserve `(*)` or `1` (a clamp, a rounding cast) **breaks** the theorem, just as a non-ring-map breaks naturality. (House Rule 4: say "over `CRing`-homomorphisms," never "for all functions.") This is why the §9 bug — substituting a lossy clamp `c:ℤ→ℤ` for `φ` — is impossible to type as a `RingHom`: the defect becomes a **type error at the seam**, not a runtime mismatch.

**The free theorems you do NOT get — each its own discharge:**

- **Multiplicativity `det (matMul a b) == mul (det a) (det b)`.** A statement about *one ring's* multiplication, not about base change — parametricity is silent. *Discharge:* functoriality of the top exterior power. `Λⁿ(R^n) ≅ R` is rank-one free; any `R`-linear `A` induces `ΛⁿA =` multiplication-by-`(det A)`; `Λⁿ` is a functor, so `Λⁿ(AB)=ΛⁿA∘ΛⁿB =` mult-by-`(detA·detB)`, whence `det(AB)=detA·detB`. Concretely this is **Cauchy–Binet**, proved by Laplace-expansion induction over the *generic* ring `ℤ[x_{ij},y_{ij}]` and transported everywhere by Problem 1's naturality. The `forall r` never hands you this.
- **Invertibility detection** `det a ∈ R^× ⇔ a` invertible — separate (`Λⁿ A` invertible ⇔ `det A ∈ R^×`). This is what lets `det` land in `𝔾ₘ=GL₁`, not merely `R`.
- **Functoriality of `GLₙ`** (`map id = id`, `map g . map f = map (g.f)`) — an **induction** on the list-of-lists, not free.
- **Uniqueness** of `det` as *the* normalized alternating multilinear `n`-form — a representability/Yoneda argument (Problem 8), not the type.
- **The `CRing`/`RingHom` laws themselves** — a lawless instance type-checks; lawfulness is an instance-level proof obligation the types never see.

**Verdict (the triple the math demanded, mirrored exactly):** *square free, group law earned, iso conditional.* Claiming "the type proves multiplicativity for free" is the precise over-claim House Rule 3 — and lesson 0007 — forbid. ∎

---

## Problem 7 — Dualize: the determinant cache is **contravariant**, and naturality does not license reuse

**Restatement.** In the multi-modulus service of §9, you memoize determinants in a cache keyed by the *source ring* `R`. Show this keying is contravariant in `R`, and prove that reusing an `R`-cache entry after moving to `S` is **not** licensed by the naturality square. (Seed: §9 "Variance caveat for the cache.")

**Solution.** The naturality law is the **forward** push:
$$\textbf{L1:}\quad \varphi(\det_R M) = \det_S(\varphi\cdot M)\quad\text{for every ring hom } \varphi:R\to S,$$
i.e. `det` pushes a *value* `R^× → S^×` along `𝔾ₘ(φ)`. Covariant, one-way.

Now consider the cache assignment `Cache(R) =` "table of determinants of `R`-matrices." A morphism `φ: R→S` does **not** give `Cache(R)→Cache(S)`; it gives a **pullback**
$$\mathrm{Cache}(\varphi):\ \mathrm{Cache}(S)\to\mathrm{Cache}(R),\qquad (\text{an } S\text{-keyed table})\mapsto(\text{restrict/precompose along }\varphi),$$
because to answer "what is the determinant of an `R`-matrix" you may consult an `S`-table by *first* mapping the `R`-matrix to `S` (precomposition with `φ`). Precomposition reverses arrows: `R↦Cache(R)` is a **contravariant** functor `𝐂𝐑𝐢𝐧𝐠 → 𝐒𝐞𝐭` (a presheaf), the Room-1 / Yoneda variance.

**Why reuse is illegal.** Reusing an entry stored under key `R` *after* you have moved your computation to `S` runs from `Cache(R)` **to** `Cache(S)` — *against* the only arrow `Cache(φ): Cache(S)→Cache(R)` that exists. L1 licenses pushing *values* forward (`R^×→S^×`); it says **nothing** about pulling *cache entries* back the wrong way. Formally: there is no natural map `Cache(R)→Cache(S)` to invoke, so the reuse has no commuting square to stand on; it is a stale-ring read. The fix is to **key the cache on the current ring** (or to push the *value* via L1 and re-key), never to reinterpret an `R`-keyed entry as an `S`-keyed one.

This is the *only* place the contravariant dual touches running code — exactly as §2's variance watch predicted: the dual lives on the "representing/indexing" side (cache keys, coordinate rings), never inside the covariant `det` square itself. ∎

---

## Problem 8 — Capstone (Yoneda): `Nat(GLₙ,𝔾ₘ)` is the units of the representing ring; `det` is forced

**Restatement.** Use representability to compute `Nat(GLₙ,𝔾ₘ)` and show `det` corresponds to a single distinguished element, recovering both its *existence as a natural transformation for free* and its *uniqueness among multiplicative coordinate-free scalars*. State precisely what Yoneda gives and what it does **not**. (Seed: §3 Proof B; §4 uniqueness; §11 CTFP §2.5 pointer.)

**Solution.** Both functors are representable on `𝐂𝐑𝐢𝐧𝐠`:
$$GL_n(R) \cong \mathrm{Hom}_{\mathbf{CRing}}\big(\underbrace{\mathbb Z[x_{ij},t]/(t\cdot\det(x_{ij})-1)}_{=:A_{GL_n}},\ R\big),\qquad \mathbb G_m(R)\cong\mathrm{Hom}_{\mathbf{CRing}}\big(\mathbb Z[u,u^{-1}],\ R\big).$$
(The extra generator `t` forces `t = det(x_{ij})⁻¹`, inverting the determinant so a map *out* picks exactly an invertible matrix.)

By the **Yoneda lemma** (Room 0006), natural transformations between representable *set-valued* functors correspond to ring homs **the other way** between the representing objects — *this is where the contravariant dual finally bites*:
$$\mathrm{Nat}(GL_n,\mathbb G_m)\ \cong\ \mathrm{Hom}_{\mathbf{CRing}}\big(\mathbb Z[u,u^{-1}],\ A_{GL_n}\big).$$
A ring hom **out of** `ℤ[u,u⁻¹]` is *exactly a choice of where the unit `u` goes* — i.e. an element of `A_{GL_n}^×`, the units of the representing ring. So
$$\boxed{\ \mathrm{Nat}(GL_n,\mathbb G_m)\ \cong\ A_{GL_n}^\times.\ }$$
The element `det(x_{ij})` is a unit of `A_{GL_n}` (its inverse is the generator `t`). The transformation `det` corresponds to the choice `u ↦ det(x_{ij})`.

**Existence is free.** Every map between representables is natural — so the naturality square (Problem 1) is *automatic* by Yoneda; this is the structural reason you did not have to do the element-chase. (Proof A is Proof B specialized.)

**Uniqueness, precisely.** The boxed iso is for the *underlying-set* Nat; it is large (all of `A_{GL_n}^×`). Restricting to natural transformations that are *group homomorphisms* (characters of `GLₙ`), these factor through the abelianization. Over a field, away from the Problem-3 exceptions, that abelianization is `𝔾ₘ` via `det`, so every such character is `det^k` for some `k ∈ ℤ`. In particular `det` is **the** normalized alternating multilinear `n`-form because `Λⁿ` is the *universal* such (representability of the top exterior power). So up to the integer power `det^k` (and the small exceptions), `det` is *the* coordinate-free scalar — no choice survives.

**Scope note (House Rule 3, again).** Yoneda here is for **set-valued** functors: it delivers naturality of the *underlying-set* transformation. That each component `det_R` is moreover a **group** homomorphism is the *separate* `Λⁿ`-functoriality fact (Problem 6), **not** part of what Yoneda hands you. Existence-and-naturality free; group-law earned; iso (Problem 5) conditional — the same triple, one last time. ∎

---

## Files

- Target read: `C:/Users/fenchem/haskell-cat/lessons/0008-deep/02-the-determinant.md` (no Problems section; ends at §11).
- Companion: `C:/Users/fenchem/haskell-cat/lessons/0008-deep/02-the-determinant.hs` (module `Determinant`; imports `transpose` from `Data.List`; QuickCheck harness, no problems list).
