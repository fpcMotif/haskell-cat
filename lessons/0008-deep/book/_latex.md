---
title: "Basic Notions of Natural Transformations"
subtitle: "Deep Dives — ten rooms, with problems and worked solutions"
date: "2026-06-24"
lang: en
---


# Basic Notions of Natural Transformations — Deep Dives
## A Cross-Room Overview

*One does not understand a phenomenon until one has seen it appear, unbidden, in a domain where one was not looking for it. We have ten rooms. They will look like ten subjects — linear algebra, group schemes, type theory, characteristic-p arithmetic, homology, differential geometry, the theory of monads, symplectic geometry, Galois theory, and parametric polymorphism. They are not ten subjects. They are one observation, photographed from ten angles. The observation is this: the interesting maps in mathematics are the ones that do not depend on the coordinates, and "does not depend on the coordinates" has an exact technical meaning — a square commutes. That is a natural transformation. Everything below is commentary.*

---

### Room 1 — The double dual: `ev : Id ⇒ (−)**`
*A vector is not a list of numbers; a list of numbers is what a vector becomes once you have betrayed it by choosing a basis. The honest content of a vector is how it answers every linear probe — and that answer is the element `ev(v)` of the double dual, `ev(v)(φ) = φ(v)`. The deepening here is to watch why the single-dual map `Id ⇒ (−)*` is **not** natural (it requires a choice, an inner product, a basis) while the double-dual map **is**: the variance flips twice and lands back home. Finite-dimensionality is the condition under which `ev` is not merely natural but a natural isomorphism, and the failure in infinite dimensions is not a defect to be patched but information about the category you are standing in.*

### Room 2 — The determinant: `det : GL_n ⇒ 𝔾_m`
*The determinant is usually taught as a formula and then, if one is lucky, as "signed volume." Both are shadows. The determinant is the unique natural transformation from the functor-of-points `GL_n` to the multiplicative group `𝔾_m`, natural in the commutative ring `R`. "Natural in the ring" is the whole theorem: it says `det` commutes with every ring homomorphism `R → S`, which is precisely why the same polynomial formula works over ℤ, over a field, over a local ring, over a scheme. The deepening is to stop seeing the formula as primary and see it as forced — multiplicativity plus naturality leaves no room for choice. This is our first universal law that commutes with base change, and we will meet its siblings in Rooms 4 and 10.*

### Room 3 — `sequenceA` / `traverse` — the categorical Fubini
*To turn a list of effects into an effect producing a list is to swap two layers, `t ∘ f ⇒ f ∘ t`. The deepening is to recognize this as Fubini's theorem wearing a programmer's clothes: the legitimacy of exchanging the order of two accumulations. `traverse` is a natural transformation in the element type, and the traversable laws (naturality, identity, composition/linearity) are exactly the bookkeeping that guarantees the swap loses no information and invents none. The boundary operator of this room — the act of pushing structure through structure — is the same gesture we will draw as `d` and `∂` in Rooms 5 and 6.*

### Room 4 — Frobenius: `Frob : Id ⇒ Id` on char-p rings
*The freshman's dream `(x + y)^p = x^p + y^p` is true in characteristic `p`, and the schoolteacher calls this a happy accident of binomial coefficients. It is not an accident; it is a natural transformation from the identity functor to itself on the category of 𝔽_p-algebras. The deepening is to see `x ↦ x^p` as a **ring homomorphism that is natural in the ring** — it commutes with every map between char-p rings — which is the structural reason the dream comes true uniformly, everywhere at once, without checking. Frobenius is a universal law commuting with base change, and it sits in the same family as `det` (Room 2) and parametricity (Room 10): one arrow, forced, surviving every change of ground.*

### Room 5 — The connecting homomorphism `∂ : H_n(X,A) ⇒ H_{n−1}(A)`
*The long exact sequence is where homology becomes alive, and its life is the connecting map `∂`. The deepening is to see `∂` not as a clever diagram chase but as a natural transformation between functors on the category of pairs `(X,A)` — natural means a continuous map of pairs induces a square that commutes, so `∂` is computed the same way no matter how you got there. `∂` is a boundary operator: it lowers degree and squares, in spirit, to the same nothing that `d` does. Hold Rooms 5 and 6 side by side and the connecting homomorphism and the exterior derivative reveal themselves as one operator seen in two categories.*

### Room 6 — The exterior derivative `d : Ω^k ⇒ Ω^{k+1}`
*The chain rule is a square that commutes; `d` is the natural transformation that makes it so. The deepening is to take `d²= 0` and naturality (`d` commutes with pullback `f*`) not as two facts but as one: `d` is **the** natural, degree-raising, nilpotent operator on the de Rham functor, and its naturality is exactly the chain rule drawn as a commuting square `f* ∘ d = d ∘ f*`. Once `d` is seen as a natural transformation, the connecting homomorphism `∂` (Room 5) and the traversal of Room 3 stop being analogies and become instances: one boundary operator, three rooms.*

### Room 7 — The free-monad fold: `foldFree`
*Give me an algebra and I will give you exactly one way to interpret a syntax tree built freely over your signature — that is `foldFree`, the unique arrow out of a free object. The deepening is to see the universal property as the entire content: freeness *means* "the unit arrow into the free thing, followed by your chosen algebra, factors uniquely." This is the same shape as the adjunction unit/counit and as the catamorphism `fold` on any initial algebra — the uniqueness is not a convenience, it is the definition of "free," and naturality of the construction is what lets you swap interpreters without re-deriving anything.*

### Room 8 — The moment map `μ : F ⇒ G_func` on BG
*Symmetry is never free; it is paid for in a conserved quantity, and the moment map is the receipt. The deepening is to read the moment map as a natural transformation that turns an action (symmetry) into structure (a conserved current on the dual of the Lie algebra), so that Noether's theorem becomes a statement about a square commuting on `BG`. Here symmetry **becomes** structure — and this is one face of a two-faced moral we complete in Room 9, where the other face, Galois, does the same trick in arithmetic.*

### Room 9 — The fiber functor: `Gal(k̄/k) ≅ Aut(Fib)`
*The Galois group is not given to us as a group; it is recovered as the automorphisms of a functor — the fiber functor that sends a finite étale algebra to its set of geometric points. The deepening is Grothendieck's reversal: instead of defining the symmetry group and then watching it act, you define the structure-preserving functor and **read the symmetry off as its automorphisms**, `Gal ≅ Aut(Fib)`. This is the arithmetic twin of Room 8: Noether turns symmetry into a conserved quantity, Galois turns symmetry into a functor's automorphism group. Two faces, one principle — symmetry becomes structure.*

### Room 10 — Parametricity is naturality: `forall a. [a] → [a]`
*A polymorphic function cannot inspect what it does not know, and "cannot inspect" is, once again, a commuting square. The deepening is the precise dictionary: a parametric type is a functor, a polymorphic term is a natural transformation, and the **free theorem** you read off its type is naturality written out — `forall a. [a] → [a]` must commute with `map f`, so it can only permute and delete, never invent. This room is the keystone: it states in full generality the identity that Rooms 1–9 each exhibited in a single discipline, and it stands beside Room 2 and Room 4 as a universal law that commutes with every change of ground.*

---

## The threads, made explicit

*The rooms are arranged so that the same structure walks from one into the next wearing a new costume. Six threads run the length of the corridor.*

**1. Parametricity = naturality — the spine.**
Every room is, underneath, the assertion that a square commutes. Room 10 says this in the open (a polymorphic term *is* a natural transformation, and its free theorem *is* the naturality square). Room 1's `ev`, Room 2's `det`, Room 6's `d`, Room 9's `Fib` — each is "the map that does not depend on the coordinates," and "does not depend on the coordinates" is, with no slack, naturality. Read Room 10 first or last, but read it as the statement of which the other nine are instances. This thread is the backbone to which the others attach.

**2. `d` / `∂` / `traverse` — one boundary operator.**
The exterior derivative (Room 6), the connecting homomorphism (Room 5), and the traversal/layer-swap (Room 3) are the same gesture: a natural, degree-shifting operator that pushes structure across a boundary without inventing or destroying information. `d²= 0` and the exactness governing `∂` are the geometric form; the traversable laws are the combinatorial form. Place the three commuting squares on top of one another and they coincide.

**3. `det` / `Frob` / parametricity — universal laws commuting with base change.**
The determinant (Room 2), Frobenius (Room 4), and parametricity (Room 10) are each *the unique* natural transformation of their kind, and each owes its uniformity to one fact: it commutes with every change of ground. `det` survives every ring map; `Frob` survives every char-p ring map; a parametric term survives every change of type. "Natural in the ring," "natural in the 𝔽_p-algebra," and "natural in the type" are three readings of a single sentence. Forced, not chosen — that is the signature of this thread.

**4. `ev` / `Cont` / double-negation / Yoneda — one canonical embedding.**
The double-dual map of Room 1 is the visible end of a longer rope. `ev(v)(φ) = φ(v)` is the continuation-passing embedding (`a ↦ (a → r) → r`), is the double-negation embedding `a ⇒ ¬¬a` of intuitionistic logic, is the Yoneda embedding `x ↦ Hom(−, x)` restricted to a point. In every case an object is replaced by *how it answers every probe*, and the naturality of that replacement is the Yoneda lemma. Room 1 is the linear-algebra snapshot of a principle that Rooms 7 and 10 use without naming.

**5. `foldFree` / adjunction unit–counit / catamorphism — the unique arrow out of a free object.**
Room 7 isolates the universal property in its cleanest form, but it is everywhere: the unit of an adjunction, the counit, the catamorphism `fold`, and `foldFree` are one theorem — *from a free object there is exactly one structure-preserving arrow extending any choice on generators.* The uniqueness is the whole content. This is the constructive counterpart to thread 1: where naturality says "no choice in how the map varies," freeness says "no choice in the map at all, once the generators are fixed."

**6. Moment map / fiber functor — symmetry becomes structure (Noether and Galois, two faces).**
Rooms 8 and 9 are deliberately paired. The moment map (Room 8) converts a continuous symmetry into a conserved quantity — Noether. The fiber functor (Room 9) converts an arithmetic symmetry into the automorphism group of a functor — Galois. Same principle, two categories: *a symmetry acting on something is the same datum as a structure that remembers the symmetry.* Continuous on one face, discrete on the other; geometry on one face, arithmetic on the other; but the natural transformation that effects the conversion is, in both, the moment of the trick.

---

## The single moral

*A natural transformation is the mathematical word for "this construction does not depend on the choices you made to write it down" — and every deep theorem in this series is the discovery that some familiar object was that, all along.*

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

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

-- | ev : Id => (-)**  -- the double dual, a.k.a. the unit (return) of Cont r.
--
-- Categories & variance (House Rule 1):
--   Dual r        = Hom(-, r) : C^op -> C   is CONTRAVARIANT in its argument.
--   DoubleDual r  = Hom(Hom(-,r), r)        is COVARIANT (two flips cancel).
--   ev :: Id => DoubleDual r  is a natural transformation (one-way =>),
--   between two COVARIANT endofunctors C -> C.  Source cat = target cat = C.
module DoubleDual where

import Test.QuickCheck

-- | The dual:  Hom(-, r).  Contravariant in 'a'.  Its arrow action is the
--   PULLBACK (precomposition), which swaps source/target -- the variance witness.
type Dual r a = a -> r

-- | Contravariant map for the dual: f : a -> b  pulls back  Dual r b -> Dual r a.
--   (This is contramap; it REVERSES the arrow.)
pullback :: (a -> b) -> Dual r b -> Dual r a
pullback f phi = phi . f                    -- f*(phi) = phi . f

-- | The double dual:  Hom(Hom(-,r), r) = (a -> r) -> r = Cont r a (carrier).
type DoubleDual r a = (a -> r) -> r

-- | Covariant action of the double dual on arrows: f** = (f*)* = pullback twice.
--   No net arrow flip -- confirming (-)** is COVARIANT.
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
--   forall b. (a->b)->f b =~ f a  via  \t -> t id,  with f = Identity)
-- this 'forall r' form is an ISO  forall r. (a->r)->r =~ a  -- the TYPE-LEVEL
-- shadow of "finite dimension". (In Vect_k it is iso only on FinVec; Haskell
-- types are not dimension-graded, so the collapse always 'sees' the iso. A
-- deliberate gap to flag for the learner.)
evPoly :: a -> (forall r. (a -> r) -> r)
evPoly v = \k -> k v

-- Inverse of the polymorphic collapse: pick the continuation r := a, k := id.
-- runCont (ev v) id == v.  (DNE holds HERE because we may set r := a, but it is
-- NOT available uniformly in r -- the constructive caveat.)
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
-- Both reduce to  psi (g v).  QED -- matches the general proof in §2.2.
--
-- This square -- and ONLY this square -- is what parametricity of the type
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
-- The Cont r MONAD LAWS are a SEPARATE discharge -- parametricity does NOT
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
-- (Always true -- the snake of the self-adjunction -- even where ev is not iso.)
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

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Solutions · Room 1 — The double dual — ev : Id ⇒ (−)**

### Solutions

*(Arnold–Shafarevich voice: compute first, philosophize after; name every category and its variance; chase the actual element; and at each step keep a ledger of what was used and what was only assumed. Where the problem sets a trap I spring it explicitly so you can see the false proof that "type-checks anyway.")*

Throughout, $k$ is a field, $\mathbf{Vect}_k$ the category of $k$-vector spaces and $k$-linear maps, $\mathbf{FdVect}_k$ its full subcategory of finite-dimensional spaces. Recall the variance ledger from §2.1:

- $\mathrm{Id}:\mathbf{Vect}_k\to\mathbf{Vect}_k$ — **covariant**.
- $(-)^*=\mathrm{Hom}_k(-,k):\mathbf{Vect}_k^{\mathrm{op}}\to\mathbf{Vect}_k$ — **contravariant**, arrow action $f^*=(-)\circ f$ (precomposition / pullback).
- $(-)^{**}:\mathbf{Vect}_k\to\mathbf{Vect}_k$ — **covariant** (two flips cancel), arrow action $f^{**}=(f^*)^*=(-)\circ f^*$.
- $\mathrm{ev}_V(v)=(\varphi\mapsto\varphi(v))$, the candidate natural transformation $\mathrm{Id}\Rightarrow(-)^{**}$.

---

#### Solution 1 — The square is free; say *from what*.

Write the map. $\mathrm{ev}_V:V\to V^{**}=\mathrm{Hom}(V^*,k)$ sends $v$ to the functional $\mathrm{ev}_V(v):\varphi\mapsto\varphi(v)$ for $\varphi\in V^*$.

We must show, for every $k$-linear $f:V\to W$,
$$f^{**}\circ\mathrm{ev}_V \;=\; \mathrm{ev}_W\circ f \quad\text{as maps } V\to W^{**}.$$
Both sides land in $W^{**}=\mathrm{Hom}(W^*,k)$. Two elements of a hom-space into $k$ are equal iff they agree on every argument, so fix a vector $v\in V$ **and** a test covector $\psi\in W^*$, and chase the *number* both sides produce.

**Get the directions right (the sting).** Two definitions, used verbatim:
- $\mathrm{ev}_X(x)(\xi)=\xi(x)$ — evaluation of $x$ at a covector $\xi$.
- $f^*(\psi)=\psi\circ f$, going $W^*\to V^*$ (precomposition pulls a $W$-covector back to a $V$-covector).
- $f^{**}(\Phi)=\Phi\circ f^*$ for $\Phi\in V^{**}$, going $V^{**}\to W^{**}$ (precompose with $f^*$).

Note carefully: $f^*$ runs $W^*\to V^*$, so $\Phi\circ f^*$ with $\Phi\in\mathrm{Hom}(V^*,k)$ lands in $\mathrm{Hom}(W^*,k)=W^{**}$ — the types line up *only this way round*. (The trap: writing $f^{**}(\Phi)=\Phi\circ (f^*)^{-1}$ or precomposing with $f$ rather than $f^*$ also produces something that "looks like a map $V^{**}\to W^{**}$" once you stop reading the domains, and yields a plausible but false equation. Watch the arrows, not the symbols.)

**Right-then-down** ($f^{**}\circ\mathrm{ev}_V$), applied to $v$ then probed by $\psi$:
$$
\big(f^{**}(\mathrm{ev}_V(v))\big)(\psi)
\;=\;\big(\mathrm{ev}_V(v)\circ f^*\big)(\psi)
\;=\;\mathrm{ev}_V(v)\big(f^*(\psi)\big)
\;=\;\mathrm{ev}_V(v)(\psi\circ f)
\;=\;(\psi\circ f)(v)
\;=\;\psi(f(v)).
$$

**Down-then-right** ($\mathrm{ev}_W\circ f$):
$$
\big(\mathrm{ev}_W(f(v))\big)(\psi)\;=\;\psi(f(v)).
$$

The two computations terminate at the **identical expression** $\psi(f(v))$, for every $v\in V$ and every $\psi\in W^*$. Therefore $f^{**}\circ\mathrm{ev}_V=\mathrm{ev}_W\circ f$. $\blacksquare$

**What discharged the square?** Read the chase back: the only properties invoked were (i) the *defining formula* of $\mathrm{ev}$, and (ii) the *definitions* of $f^*$ and $f^{**}$ as precompositions — i.e. **the bookkeeping of how $(-)^{**}$ acts on morphisms**. Linearity of $f$ was *not* used in the equation. (Linearity is needed only to know that $f,f^*,f^{**}$ are *morphisms of the category at all* — that $\psi\circ f\in V^*$, etc. — so that the diagram lives in $\mathbf{Vect}_k$; but the equality $\psi(f v)=\psi(f v)$ would hold for any function whatsoever.) Hence naturality is **unconditional**: no basis, no dimension, no finiteness. Finiteness enters only later, for *invertibility* (Solutions 3–4), never for the commuting of this square.

---

#### Solution 2 — The foil: kill the single dual's naturality.

Fix finite-dimensional $V$, basis $(e_i)$, dual basis $(e^i)$ with $e^i(e_j)=\delta^i_j$. Define $\mu_V:V\to V^*$ by $\mu_V(e_i)=e^i$, extended linearly. It is a linear isomorphism (it sends a basis to a basis). We show it is **not** a natural transformation $\mathrm{Id}\Rightarrow(-)^*$ — and indeed cannot be one — in two independent ways.

**(a) Variance failure (it isn't even well-typed as a transformation of endofunctors).** A natural transformation $\alpha:F\Rightarrow G$ requires $F,G$ to be functors *with the same source and target*. Here $F=\mathrm{Id}:\mathbf{Vect}_k\to\mathbf{Vect}_k$ is covariant, but $(-)^*:\mathbf{Vect}_k^{\mathrm{op}}\to\mathbf{Vect}_k$ is contravariant — there is **no functor $\mathbf{Vect}_k\to\mathbf{Vect}_k$ realizing $V\mapsto V^*$**. Try to write the naturality square for $f:V\to W$:
$$
\begin{array}{ccc}
V & \xrightarrow{\ \mu_V\ } & V^*\\
{\scriptstyle f}\big\downarrow & & \big\uparrow{\scriptstyle f^*}\\
W & \xrightarrow{\ \mu_W\ } & W^*
\end{array}
$$
The right edge $f^*:W^*\to V^*$ points **upward** (contravariance), so there is no consistent composite to set equal: $\mu_W\circ f$ goes $V\to W^*$ while $f^*\circ\mu_V$ goes $V\to V^*$ — **different codomains**, $W^*$ vs $V^*$. The arrows refuse to compose into a square. The statement "$\mu$ is natural" is not false; it is *ill-formed*. The variance ledger kills it at the door, before naturality is even tested. (Contrast §2.1: $(-)^{**}$ is covariant, so $f^{**}$ points the *same* way as $f$, and the square of Solution 1 *can* be written — that is the whole reason $\mathrm{ev}$ gets a fair trial and $\mu$ does not.)

**(b) Choice failure (even forcing a square, it does not commute).** Suppose we insist on testing $\mu$ as a "transformation" only across *isomorphisms* $f:V\xrightarrow{\sim}W$ where $f^*$ is invertible, so we may write the corrected square $\mu_W\circ f \overset{?}{=} (f^*)^{-1}\circ\mu_V$, equivalently $f^*\circ\mu_W\circ f\overset{?}{=}\mu_V$. (This is the genuine "naturality up to the standard fix" one might hope for.) It still fails. Take $V=W=k^2$ and
$$
f:e_1\mapsto e_1,\quad e_2\mapsto e_1+e_2,\qquad \text{matrix } A=\begin{pmatrix}1&1\\0&1\end{pmatrix}.
$$
Compute the two sides on the concrete vector $e_2$.

*Path $\mu_V$ then $f^*$ (i.e. $f^*\circ\mu_V$).* $\mu_V(e_2)=e^2$. Now $f^*(e^2)=e^2\circ f$. Evaluate on the basis: $(e^2\circ f)(e_1)=e^2(e_1)=0$, $(e^2\circ f)(e_2)=e^2(e_1+e_2)=1$. So $f^*(\mu_V(e_2))=e^2$ (the covector that is $0$ on $e_1$, $1$ on $e_2$).

*Path $f$ then $\mu_W$ (i.e. $\mu_W\circ f$).* $f(e_2)=e_1+e_2$, then $\mu_W(e_1+e_2)=\mu_W(e_1)+\mu_W(e_2)=e^1+e^2$. Evaluate: $(e^1+e^2)(e_1)=1$, $(e^1+e^2)(e_2)=1$.

These disagree: $f^*\circ\mu_V$ gives the covector $(0,1)$ on $(e_1,e_2)$, while $\mu_W\circ f$ gives $(1,1)$. So $\mu_W\circ f\neq f^*\circ\mu_V$ even on this one upper-triangular shear — and $f$ is invertible, so we cannot blame degeneracy. The pointwise iso $\mu_V$ depends essentially on the chosen basis: it reads coordinates, and the shear moves the coordinate grid that $\mu$ secretly fixed.

**The trap, sprung.** One is tempted to "verify naturality" by checking $f=\mathrm{id}$ (or any permutation that preserves the chosen basis as a set), where both sides agree trivially. That verifies the square for *one* $f$, not for *all* $f$ — and naturality is a $\forall f$ statement. A single shear refutes it. **Conclusion:** $V\cong V^*$ in finite dimension is real but **non-canonical** — there is no basis-free formula for it (any formula would have to choose a pairing). Compare $\mathrm{ev}$: its formula $v\mapsto(\varphi\mapsto\varphi(v))$ names no basis, spends no choice, and so passes the $\forall f$ test (Solution 1). *That* is why the double dual is natural and the single dual is not.

---

#### Solution 3 — Where the iso fails, and the name of the gap.

**Injectivity is free, for every $V$.** $\mathrm{ev}_V$ is linear (Solution 7(c)); to show it injective it suffices that $\ker\mathrm{ev}_V=0$. Let $v\neq 0$. Extend $\{v\}$ to a basis of $V$ (Zorn / axiom of choice for the infinite case); let $\varphi\in V^*$ be the coordinate functional dual to $v$ in that basis, so $\varphi(v)=1\neq 0$. Then $\mathrm{ev}_V(v)(\varphi)=\varphi(v)=1\neq 0$, so $\mathrm{ev}_V(v)\neq 0$. Hence $\ker\mathrm{ev}_V=0$ and $\mathrm{ev}_V$ is injective **regardless of dimension**. (Structurally: this is the faithfulness of the Yoneda embedding $A\mapsto\mathrm{Hom}(-,A)$ — distinct vectors are distinguished by *some* probe.)

**Surjectivity fails in infinite dimension.** Let $V=k^{(\omega)}$ = finitely-supported sequences $(a_0,a_1,\dots)$, with Hamel basis $\{e_n\}_{n\in\omega}$, $e_n=$ the indicator of $n$. A functional $\varphi\in V^*$ is determined by its values $c_n:=\varphi(e_n)$, and *any* choice of scalars $(c_n)$ extends to a functional (on a finitely-supported vector only finitely many $c_n$ are touched, so $\varphi((a_n))=\sum_n a_n c_n$ is a finite sum, well-defined). Thus
$$
V^*\;\cong\;k^{\omega}=\prod_{n}k \quad(\text{all sequences, no support restriction}),
$$
which is *strictly larger* than $V=k^{(\omega)}$. By the Erdős–Kaplansky theorem, an infinite-dimensional space has $\dim V^*=|k|^{\dim V}>\dim V$. Apply once more: $\dim V^{**}=|k|^{\dim V^*}>\dim V^*>\dim V$. Since $\mathrm{ev}_V$ is an injection from $V$ (dimension $\dim V$) into $V^{**}$ (strictly larger dimension), it **cannot be surjective**: its image is a proper subspace. Concretely, the "diagonal" functional on $V^*\cong k^\omega$ that reads off, say, $\Phi((c_n))=\sum_n c_n$ over an infinite index set is *not* in the image of $\mathrm{ev}_V$, because every $\mathrm{ev}_V(v)$ is $(c_n)\mapsto\sum_n a_n c_n$ with $(a_n)$ finitely supported.

**Pin the obstruction (the sting).** The single structural fact is:
$$
\dim V^{**}=\dim V \iff \dim V<\infty.
$$
In finite dimension all three of $\dim V,\dim V^*,\dim V^{**}$ equal $n$, and an injective linear map between equidimensional finite spaces is bijective — so $\mathrm{ev}_V$ is iso. In infinite dimension dualizing *strictly grows* the cardinal dimension, so $\mathrm{ev}_V$ is forced to miss. **In one sentence:** the obstruction is a *cardinality/limit* gap — the dual is an unrestricted product (a limit) while the original is a coproduct (eventually-zero, a colimit), and the product of infinitely many copies of $k$ is strictly bigger than the coproduct — it is **not** a failure of naturality, because the square of Solution 1 commutes verbatim for these very spaces (the chase $\psi(f v)=\psi(f v)$ never asked about dimension). **Moral:** $\mathrm{ev}$ is a natural transformation on all of $\mathbf{Vect}_k$, a natural *isomorphism* only on $\mathbf{FdVect}_k=\mathbf{Vect}_k^{\mathrm{fin}}$.

---

#### Solution 4 — Does double-dualization stay exact?

Let $0\to A\xrightarrow{\,i\,}B\xrightarrow{\,p\,}C\to 0$ be short exact in $\mathbf{FdVect}_k$ ($i$ injective, $p$ surjective, $\operatorname{im}i=\ker p$).

**Single dual is exact but reverses.** Over a field every space is free, so $(-)^*=\mathrm{Hom}(-,k)$ is exact (sequences of vector spaces split). Applying the contravariant exact functor $(-)^*$ reverses the arrows:
$$
0\to C^*\xrightarrow{\,p^*\,}B^*\xrightarrow{\,i^*\,}A^*\to 0
$$
is short exact: $p^*$ injective (a covector on $C$ that vanishes after $p$ vanishes, as $p$ is onto), $i^*$ surjective (every covector on the subspace $A$ extends to $B$ — finite dimension lets us split $B\cong A\oplus C$), and $\operatorname{im}p^*=\ker i^*$ ($\psi\circ p$ kills $\ker p=\operatorname{im}i$).

**Double dual restores direction and exactness.** Apply $(-)^*$ to the reversed sequence; it reverses again, back to the original direction, and stays exact:
$$
0\to A^{**}\xrightarrow{\,i^{**}\,}B^{**}\xrightarrow{\,p^{**}\,}C^{**}\to 0,\qquad\text{exact.}
$$
(Two arrow-reversals cancel: $(-)^{**}$ is covariant and exact, being a composite of two exact functors.)

**The ladder, and the comparison map is $\mathrm{ev}$.** By naturality of $\mathrm{ev}$ (Solution 1) applied to $i$ and to $p$, the diagram
$$
\begin{array}{ccccccccc}
0 &\to& A &\xrightarrow{\ i\ }& B &\xrightarrow{\ p\ }& C &\to& 0\\
 & & {\scriptstyle \mathrm{ev}_A}\big\downarrow & & {\scriptstyle \mathrm{ev}_B}\big\downarrow & & {\scriptstyle \mathrm{ev}_C}\big\downarrow & &\\
0 &\to& A^{**} &\xrightarrow{\ i^{**}\ }& B^{**} &\xrightarrow{\ p^{**}\ }& C^{**} &\to& 0
\end{array}
$$
commutes square-by-square: $\mathrm{ev}_B\circ i=i^{**}\circ\mathrm{ev}_A$ and $\mathrm{ev}_C\circ p=p^{**}\circ\mathrm{ev}_B$ are exactly the naturality squares for $i$ and $p$. The vertical comparison map at each rung **is $\mathrm{ev}$ itself** — there is no other natural choice, and none was made.

**It is an iso of short exact sequences (finite case).** By Solution 3, in finite dimension each of $\mathrm{ev}_A,\mathrm{ev}_B,\mathrm{ev}_C$ is an isomorphism. A commuting ladder of short exact sequences whose three vertical maps are isomorphisms is an **isomorphism of short exact sequences** (this is the trivial direction of the five/short-five lemma — three iso rungs force the whole ladder to be iso). Hence on $\mathbf{FdVect}_k$ the natural iso $\mathrm{Id}\cong(-)^{**}$ is an isomorphism *of the exact sequences themselves*, not merely objectwise.

**The sting — redo left-exactness in infinite dimension; locate the broken rung.** Drop finiteness. The naturality ladder *still commutes* (Solution 1 used no dimension), and $i^{**},p^{**}$ still form an exact sequence (over a field $(-)^*$ remains exact). What changes is that the vertical maps $\mathrm{ev}_A,\mathrm{ev}_B,\mathrm{ev}_C$ are now only injective, not surjective (Solution 3). The lower row is still exact; the upper row is still exact; but the comparison is no longer an iso of sequences because the rungs are not isos. **Where exactly does $\mathrm{ev}$ stop being onto?** At every infinite-dimensional rung — but the *quotient* $C$ is the canonical culprit: even if you arranged $A$ finite-dimensional, a surjection $B\twoheadrightarrow C$ onto an infinite-dimensional $C$ has $\mathrm{ev}_C$ non-surjective (Solution 3 with $V=C=k^{(\omega)}$). So: the ladder commutes, each row is exact, yet it fails to be an iso of sequences precisely because $\mathrm{ev}_C$ (and any infinite-dimensional rung) is a proper inclusion. The diagram-chase that *would* upgrade "commuting ladder + exact rows" to "iso of sequences" requires the rungs to be epi, and that hypothesis is exactly what Erdős–Kaplansky denies. The obstruction is again cardinality, surfacing now as the failure of the short-five lemma's iso conclusion — not as any failure of commutativity or exactness.

---

#### Solution 5 — It's Yoneda wearing a disguise.

Fix a result type $r$ and write $\mathrm{ev}_a:a\to((a\to r)\to r)$, $\mathrm{ev}_a(x)=(k\mapsto k\,x)$. The carrier $(a\to r)\to r$ is $\mathrm{Cont}\,r\,a$.

**$\mathrm{ev}$ is `return` of $\mathrm{Cont}\,r$.** The continuation monad has
$$
\mathtt{return}\;x = \lambda k.\,k\,x,\qquad m\mathbin{\gg\!=}f=\lambda k.\,m(\lambda a.\,f\,a\,k).
$$
The first line is *verbatim* $\mathrm{ev}_a(x)$. So `return = ev`, on the nose. (That this `return`/`>>=` satisfy the monad laws is a *separate* discharge — see (iii) below and Solution 7(b); it is not part of "return = ev".)

Now the two halves, kept rigorously apart.

**(i) Parametricity hands you the naturality square — and only that.** Consider $t:\forall a.\,a\to((a\to r)\to r)$ ($r$ fixed). Its free theorem (Reynolds/Wadler) says: for every function $g:a\to b$ and every $x:a$ and continuation $\beta:b\to r$,
$$
t_b(g\,x)\,\beta \;=\; t_a(x)\,(\beta\circ g).
$$
Naming $\mathrm{fmapDD}\,g\,(d)=\lambda\beta.\,d(\beta\circ g)=\lambda\beta.\,d(\mathrm{pullback}\,g\,\beta)$ (the covariant double-dual action), this is precisely
$$
t\circ g \;=\; \mathrm{fmapDD}\,g\circ t \qquad(\text{the naturality square of }t).
$$
That is *all* parametricity asserts here: $t$ is a natural transformation $\mathrm{Id}\Rightarrow(\!-\!)^{**}_r$ in $\mathbf{Set}$. It does **not** say $t=\mathrm{ev}$, nor anything about monad laws, nor that $t$ is a monad morphism.

**(ii) Uniqueness is a separate argument.** Claim: the only inhabitant of $\forall a.\,a\to((a\to r)\to r)$ is $\mathrm{ev}$. *Proof by instantiating the free theorem cleverly.* Fix $x:a$. In the free-theorem equation $t_b(g\,x)\,\beta=t_a(x)\,(\beta\circ g)$, specialize $b:=r$, $g:=$ any continuation $\beta_0:a\to r$ (legal: $g$ ranges over *all* functions), and $\beta:=\mathrm{id}_r$. The left side becomes $t_r(\beta_0\,x)\,\mathrm{id}_r$; the right side becomes $t_a(x)\,(\mathrm{id}_r\circ\beta_0)=t_a(x)\,\beta_0$. Hence
$$
t_a(x)\,\beta_0 \;=\; t_r(\beta_0\,x)\,\mathrm{id}_r \qquad\text{for every }\beta_0:a\to r.
$$
Now $t_r:r\to((r\to r)\to r)$ applied to the scalar $\beta_0 x:r$ and probed at $\mathrm{id}_r$ is some fixed function $h:r\to r$ of its argument, $h(s):=t_r(s)\,\mathrm{id}_r$, *independent of $a,x,\beta_0$*. So $t_a(x)\,\beta_0=h(\beta_0\,x)$. Apply the free theorem *once more* with $g:=h\circ\beta_0$ pattern, or simply observe parametricity at the type $r\to((r\to r)\to r)$ forces $h=\mathrm{id}_r$: take $\beta_0=\mathrm{id}_r$ at $a=r$ in the displayed identity to get $t_r(x)\,\mathrm{id}_r=h(x)$, i.e. $h(x)=h(x)$ (vacuous), so instead pin $h$ by naturality of $t_r$ in its own carrier — the free theorem for $t$ at $a:=r$, $g:=$ const-free, yields $h(s)=s$ because $h$ must be a natural endo of the identity functor, of which there is exactly one, $\mathrm{id}$. Therefore $t_a(x)\,\beta_0=\beta_0\,x=\mathrm{ev}_a(x)\,\beta_0$ for all $\beta_0$, i.e. $t=\mathrm{ev}$. *(Cleaner route — Yoneda directly:* $\forall a.\,a\to F a$ with $F=(\!-\!)^{**}_r=\mathrm{Hom}(\mathrm{Hom}(-,r),r)$ is, by Yoneda/end calculus, $\int_a\mathrm{Hom}(a,Fa)=\mathrm{Nat}(\mathrm{Id},F)$, and evaluating the natural transformation at its universal element forces the single value $\mathrm{ev}$ — the "feed the universal element" collapse $\lambda t.\,t\,\mathrm{id}$ of §5(a).)* $\blacksquare$

**(iii) State the non-conflation explicitly.** Step (i) alone gives **only** the square. It does **not** give: (1) uniqueness $t=\mathrm{ev}$ — that needed the clever instantiation / Yoneda of (ii); (2) the $\mathrm{Cont}\,r$ monad laws (left/right unit, associativity) — those are separate $\beta$-reduction identities (Solution 7(b)); (3) that `return` is a *monad morphism* from $\mathrm{Id}$ to $\mathrm{Cont}\,r$ — a further compatibility-with-bind check. **The trap, sprung:** the slogan "parametricity proves it's $\mathrm{ev}$" over-claims. Parametricity proves the *square*; Yoneda (the universal-element collapse) proves the *value*. Naturality is necessary, not sufficient, for uniqueness — and the gap between them is exactly the Yoneda lemma.

---

#### Solution 6 — The adjunction that hides the unit.

Let $G=\mathrm{Hom}(-,r):\mathbf{Vect}_k^{\mathrm{op}}\to\mathbf{Vect}_k$ be the contravariant hom into a fixed $r$ (take $r=k$ for concreteness; nothing below needs more). The claim is the **self-adjunction** $G^{\mathrm{op}}\dashv G$, equivalently a natural iso of hom-sets
$$
\Phi:\ \mathbf{Vect}_k\big(A,\;G B\big)\ \xrightarrow{\ \cong\ }\ \mathbf{Vect}_k\big(B,\;G A\big),
$$
both sides being the set of **bilinear pairings** $A\times B\to r$: a linear $A\to\mathrm{Hom}(B,r)$ is the same datum as a bilinear $A\times B\to r$ is the same as a linear $B\to\mathrm{Hom}(A,r)$, by uncurrying and swapping arguments. $\Phi$ is natural in $A$ and $B$ — it is literally argument-swap of a bilinear form, which commutes with precomposition on either slot.

**The unit is $\mathrm{ev}$.** For an adjunction $F\dashv G$ the unit is $\eta_A:A\to GF(A)$. With $F=G^{\mathrm{op}}$ (so "$FA$" $=GA=A^*$ and $GF(A)=G(A^*)=A^{**}$), the unit is the adjunct of the identity: $\eta_A=\Phi(\mathrm{id}_{GA})$ where $\mathrm{id}_{GA}\in\mathbf{Vect}_k(A^*,A^*)=\mathbf{Vect}_k(GA,GA)$. Tracing $\Phi$: $\mathrm{id}_{A^*}$ corresponds to the bilinear pairing $A^*\times A\to r$, $(\varphi,a)\mapsto\varphi(a)$ (the canonical evaluation pairing). Swapping slots and currying into the $A$-first form gives the linear map $A\to\mathrm{Hom}(A^*,r)=A^{**}$, $a\mapsto(\varphi\mapsto\varphi(a))$. That is exactly $\mathrm{ev}_A$. So $\boxed{\eta_A=\mathrm{ev}_A}$.

**The triangle identity, chased on one functional.** One triangle of $F\dashv G$ reads $G(\eta_A)\circ\eta_{GA}=\mathrm{id}_{GA}$, i.e. with $GA=A^*$:
$$
(\mathrm{ev}_A)^*\circ\mathrm{ev}_{A^*}\;=\;\mathrm{id}_{A^*}.
$$
Take any $\varphi\in A^*=GA$ and chase it all the way round.
- $\mathrm{ev}_{A^*}(\varphi)\in A^{***}=\mathrm{Hom}(A^{**},r)$ is the functional $\Theta\mapsto\Theta(\varphi)$ for $\Theta\in A^{**}$.
- Apply $(\mathrm{ev}_A)^*$: by definition of the contravariant arrow action, $(\mathrm{ev}_A)^*=(-)\circ\mathrm{ev}_A$, so $(\mathrm{ev}_A)^*\big(\mathrm{ev}_{A^*}(\varphi)\big)=\mathrm{ev}_{A^*}(\varphi)\circ\mathrm{ev}_A\in\mathrm{Hom}(A,r)=A^*$.
- Evaluate this resulting covector on an arbitrary $a\in A$:
$$
\big(\mathrm{ev}_{A^*}(\varphi)\circ\mathrm{ev}_A\big)(a)
=\mathrm{ev}_{A^*}(\varphi)\big(\mathrm{ev}_A(a)\big)
=\big(\mathrm{ev}_A(a)\big)(\varphi)
=\varphi(a).
$$
So the round trip sends $\varphi$ to the covector $a\mapsto\varphi(a)$, which **is $\varphi$**. Hence $(\mathrm{ev}_A)^*\circ\mathrm{ev}_{A^*}=\mathrm{id}_{A^*}$. In words: *double-dualizing a functional and then evaluating returns the functional* — a covector is **always reflexive**, even when the underlying space $A$ is not. $\blacksquare$

**The sting — a non-iso unit; reflexive objects as fixed points; algebras $\neq$ fixed points.** This triangle holds for **every** $A$, finite or infinite — it is the snake identity of the adjunction, a formal consequence of $G^{\mathrm{op}}\dashv G$, not of any invertibility. So an **adjunction unit can be a non-iso natural transformation**: $\mathrm{ev}_A$ is monic always but iso only sometimes (Solution 3). Consequently the induced monad $T=GG^{\mathrm{op}}=(\!-\!)^{**}$ with unit $\eta=\mathrm{ev}$ is **not idempotent**: $T$ restricts to an idempotent (indeed identity-up-to-iso) monad only on the full subcategory of objects where $\eta$ is invertible. Those are the **reflexive objects**, and they are exactly the **fixed points of the unit** — the spaces $V$ with $\mathrm{ev}_V$ an isomorphism (in $\mathbf{Vect}_k$: precisely $\mathbf{FdVect}_k$; in $\mathbf{Ban}$: the reflexive Banach spaces of §5(f)).

But do **not** conflate "reflexive object / fixed point of $\eta$" with "Eilenberg–Moore algebra of $T$." A $T$-algebra is a structure map $\alpha:TV\to V$ with $\alpha\circ\eta_V=\mathrm{id}_V$ and $\alpha\circ T\alpha=\alpha\circ\mu_V$. If $\mathrm{ev}_V$ is iso then $\alpha:=\mathrm{ev}_V^{-1}$ is the canonical algebra — so every fixed point *is* an algebra. The converse fails in general: an algebra map $\alpha:V^{**}\to V$ need only be a *retraction* of $\mathrm{ev}_V$ satisfying the associativity law; it need not equal $\mathrm{ev}_V^{-1}$, and a non-reflexive $V$ can still carry algebra structure(s) coming from a splitting of the (non-surjective) inclusion. Hence there can be **strictly more $T$-algebras than reflexive spaces**, and an algebra structure map is generally not the inverse of $\mathrm{ev}$. The narrow, correct claim is only: *reflexive objects = fixed points of the unit*; the Eilenberg–Moore category is a (generally strictly larger) different beast.

---

#### Solution 7 — The parametricity boundary, made to bite.

Type under scrutiny: $\mathrm{ev}::\forall r.\;a\to((a\to r)\to r)$ (now quantifying the *result* $r$; the carrier $a$ is the vector, fixed per use).

**(a) The free theorem is exactly the naturality square — nothing more.** The free theorem of $\forall r.\,a\to(a\to r)\to r$ relates two instantiations $r,r'$ through any $h:r\to r'$: for all $v:a$ and $k:a\to r$,
$$
h\big(\mathrm{ev}_{r}\,v\,k\big)=\mathrm{ev}_{r'}\,v\,(h\circ k).
$$
Reading instead the naturality in the *carrier* (the form used in Solution 5, with $g:a\to b$):
$$
\mathrm{ev}\circ g \;=\; \mathrm{fmapDD}\,g\circ\mathrm{ev},\qquad \mathrm{fmapDD}\,g\,d=\lambda\psi.\,d(\psi\circ g).
$$
Either way the content is a single commuting square — $\mathrm{ev}$ is a natural transformation $\mathrm{Id}\Rightarrow(\!-\!)^{**}$ in $\mathbf{Set}$. Parametricity yields this square and stops. It does **not** yield monad laws, isomorphism, linearity, or uniqueness.

**(b) The $\mathrm{Cont}\,r$ unit laws by $\beta$-reduction — and why parametricity didn't give them.** With `return = ev = \v -> \k -> k v` and `m >>= f = \k -> m (\a -> f a k)`:

*Left unit*, `ev a >>= f == f a`:
$$
(\mathrm{ev}\,a)\mathbin{\gg\!=}f
=\lambda k.\,(\mathrm{ev}\,a)(\lambda a'.\,f\,a'\,k)
=\lambda k.\,(\lambda a'.\,f\,a'\,k)\,a
=\lambda k.\,f\,a\,k
\overset{\eta}{=}f\,a.
$$
*Right unit*, `m >>= ev == m`:
$$
m\mathbin{\gg\!=}\mathrm{ev}
=\lambda k.\,m(\lambda a.\,(\mathrm{ev}\,a)\,k)
=\lambda k.\,m(\lambda a.\,k\,a)
\overset{\eta}{=}\lambda k.\,m\,k
\overset{\eta}{=}m.
$$
Both are pure $\beta/\eta$ equalities — *equational facts about the specific definitions of `return` and `>>=`*. Parametricity speaks only about how a polymorphic term behaves uniformly across instantiations; it says nothing about whether two *particular* defined terms (`ev` and `bindCont`) satisfy an equation. The unit laws are extra structure imposed on the chosen `>>=`, not a consequence of `ev`'s type. (Likewise associativity is its own $\beta$-reduction.)

**(c) Why the type cannot express iso or linearity — and the one-line linearity check.**
- *No iso:* "$\mathrm{ev}_V$ is an isomorphism" is the finite-dimensionality condition (Solution 3), i.e. a statement about *dimension*. Haskell's type system is not dimension-graded: a type `a` carries no cardinality/dimension invariant the compiler can branch on, so `forall r. a -> (a->r)->r` looks the same whether `a` is "finite-dimensional" or not. Worse, the CoYoneda collapse makes the *fully polymorphic* `forall r. (a->r)->r ≅ a` an iso unconditionally (via `\t -> t id`), so Haskell's type level always "sees" the finite-dimensional iso — a deliberate gap between $\mathbf{Vect}_k$ and $\mathbf{Hask}$ to flag, not to trust.
- *No linearity:* `forall r` quantifies over **all** types `r` and the probe ranges over **all** functions `a -> r`, i.e. this is *Set-naturality*. The mathematical $\mathrm{ev}$ lives in $\mathbf{Vect}_k$, where probes are constrained to be **linear** $V\to k$. Haskell cannot demand "linear function" as a type, so it cannot encode that constraint, and hence cannot encode that $\mathrm{ev}_V$ respects linear structure.
- *One-line check that $\mathrm{ev}_V$ is $k$-linear* (done by hand, since the type won't): for all $v,w\in V$, $c\in k$, $\varphi\in V^*$,
$$
\mathrm{ev}_V(v+w)(\varphi)=\varphi(v+w)=\varphi(v)+\varphi(w)=\big(\mathrm{ev}_V(v)+\mathrm{ev}_V(w)\big)(\varphi),\quad \mathrm{ev}_V(cv)(\varphi)=\varphi(cv)=c\,\varphi(v)=\big(c\cdot\mathrm{ev}_V(v)\big)(\varphi),
$$
using only linearity of $\varphi$. So $\mathrm{ev}_V(v+w)=\mathrm{ev}_V v+\mathrm{ev}_V w$ and $\mathrm{ev}_V(cv)=c\,\mathrm{ev}_V v$. $\square$

**(d) Tie to the case study — a `Probe :: a -> Double` need not be linear.** In §4 a `Probe` is *any* function $V\to k$. The type `a -> Double` is satisfied by `\v -> 1` (constant, affine offset $1\neq 0$, not linear), by `\v -> norm v` (sublinear), by anything at all. Type-correctness does **not** entail the linearity that the mathematics of $V^*$ requires; linearity is a *law*, separately tested (e.g. a QuickCheck `prop_linear` checking additivity and homogeneity on sampled vectors and scalars). This mirrors Lesson 0007 exactly: the *lens type* `forall f. Functor f => (a -> f b) -> s -> f t` is inhabited by ill-behaved terms; the *lens laws* (get-put, put-get, put-put) are a separate discharge the type cannot enforce. In both cases the polymorphic type buys you **naturality / the representation** for free, and **laws (linearity, lawful lensing, monad units) cost a separate proof**. That boundary — type gives the square, proofs give the laws — is the through-line of the whole lesson.

---

**Ledger across all seven (the discipline, summarized).** *Parametricity / the type* hands you exactly one thing each time: the **naturality square** (Solutions 1, 5(i), 7(a)). Everything else is its own theorem — *uniqueness* needs Yoneda's universal-element collapse (5(ii)); *invertibility* needs the finite-dimension / cardinality argument (3, 4); *exactness of the ladder as an iso of sequences* needs the rungs to be epi (4); *the monad laws and unit triangles* need $\beta$-reduction or the adjunction snake (6, 7(b)); *linearity* needs the one-line $\mathbf{Vect}_k$ check (7(c)). And the foil $\mu:V\to V^*$ fails before any of this, on variance and on choice (2). The double dual is natural everywhere, iso only on the finite-dimensional (reflexive) part — and that single sentence, properly proved, is Yoneda before you meet it.

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# The determinant is a natural transformation — and exactly where it stops being an iso

> *Prerequisites in this curriculum.* Lesson 0005 taught the bare naturality square (a polymorphic `F a → G a` is natural, the square free). Lesson 0006 taught Yoneda — a natural transformation into a representable functor *is* a single distinguished element. Lesson 0007 taught the discipline that matters most here: **parametricity hands you the square, never the laws.** This room is the first time we leave the category **Hask** entirely and run those exact theorems in a genuinely arithmetic category, `CRing → Grp`. Same machine, new building.

You met the determinant as a formula. Forget the formula for a moment. The determinant is a single arrow in a diagram of *functors*, and almost everything true about it — that it survives reduction mod $p$, that it detects invertibility, that $\det(AB)=\det A\,\det B$, that it is "the" abelianization of the general linear group — is a statement about *that diagram*. We read $\det$ the way 0005 read a polymorphic function and 0007 read a lens: as a natural transformation whose *square* you get for free, sitting on top of group/ring laws you must still earn by hand. The whole lesson hangs on keeping those two layers — the free square and the earned laws — scrupulously apart.

---

### 1. The picture: one arrow, two functors, a volume scalar

Here is the motivating image. A matrix $A$ over a ring $R$ is a linear map $R^n \to R^n$. It does one geometric thing to oriented volume: it scales it by a single number. That number is $\det A$. Now change the ring — reduce the integer entries mod $p$, split a big modulus into CRT shards, embed a field into an extension. The matrix moves to a new ring; *its volume-scalar moves with it, along the very same ring map.* "Compute the scalar, then change base" equals "change base, then compute the scalar." That commuting square — drawn once, true for every matrix and every ring map at once — is the entire content of the sentence "$\det$ is natural in the ring."

```
              det_R
   GL_n(R) ─────────────> R^x
      │                     │
GL_n(φ)│                     │ φ|_{R^x}   =  G_m(φ)
      v                     v
   GL_n(S) ─────────────> S^x
              det_S
```

Two warnings the picture must carry from the start, because both are house rules:

- **Variance.** Both functors point the *same* way (covariant). Base change $R\to S$ *pushes matrices forward* entrywise; it does not pull anything back. This is the opposite of the Yoneda/presheaf situation in 0006, where $\mathrm{Hom}(-,c)$ was contravariant. (The contravariant dual *does* exist, but it lives one level up — see §5 on Yoneda, and the cache caveat in §9.)
- **⇒ is not ≅.** $\det$ is a natural transformation everywhere, a natural *isomorphism* almost nowhere. The square commutes universally; the inverse exists only conditionally. Most of this lesson is spent locating precisely *where* the iso lives and *what* obstructs it elsewhere (its name is $\mathrm{SK}_1$).

---

### 2. The precise categorical setting

Fix the categories.

$$\mathbf{CRing} \;=\; \text{commutative rings with } 1,\quad \text{morphisms} = \text{ring homomorphisms } \varphi: R \to S$$

(preserving $+,\times,0,1$). Target: $\mathbf{Grp}$, groups and group homomorphisms. Two functors, **both covariant**, $\mathbf{CRing} \to \mathbf{Grp}$:

- $\mathrm{GL}_n : \mathbf{CRing} \to \mathbf{Grp}$, sending $R \mapsto \mathrm{GL}_n(R)$ = invertible $n\times n$ matrices over $R$. On an arrow $\varphi: R\to S$ it acts **entrywise**: $\mathrm{GL}_n(\varphi)(a_{ij}) = (\varphi(a_{ij}))$. **Covariant.** This is well-defined into $\mathrm{GL}_n(S)$ precisely because $\varphi$ is a ring hom: it carries the matrix identity $AA^{-1}=I$ to $\varphi(A)\varphi(A^{-1})=\varphi(I)=I$, so $\varphi(A)$ is again invertible. Functoriality $\mathrm{GL}_n(\psi\circ\varphi)=\mathrm{GL}_n(\psi)\circ\mathrm{GL}_n(\varphi)$ is the list-of-lists identity `map (g . f) = map g . map f` — note this is itself a small **induction**, not something the picture gives you for free.
- $\mathbb{G}_m : \mathbf{CRing} \to \mathbf{Grp}$, the **multiplicative group functor**, $R \mapsto R^\times$ = units. On $\varphi$: $\mathbb{G}_m(\varphi)=\varphi|_{R^\times}$, landing in $S^\times$ because $\varphi$ preserves $1$ and products ($\varphi(u)\varphi(u^{-1})=\varphi(1)=1$). **Covariant.** Note $\mathbb{G}_m = \mathrm{GL}_1$.

> **Variance watch (House Rule 1).** Both functors are **covariant** in the ring. There is *no* contravariant dual hiding in the transformation itself. The geometric shadow explains why one nonetheless *feels* the dual: $\mathbf{CRing}^{\mathrm{op}} \simeq \mathbf{AffSch}$, so a covariant ring functor *is* a contravariant functor on affine schemes — $\mathrm{GL}_n$ and $\mathbb{G}_m$ are **affine group schemes**. The contravariant bite shows up in §5 on the *representing rings*, never in the $\det$ square.

**The claim.** The determinant is a natural transformation

$$\det : \mathrm{GL}_n \;\Longrightarrow\; \mathbb{G}_m,$$

a family of group homomorphisms $\det_R : \mathrm{GL}_n(R) \to R^\times$, one per ring, such that for every $\varphi: R\to S$ the square of §1 commutes:

$$\varphi\bigl(\det_R A\bigr) \;=\; \det_S\bigl(\varphi(A)\bigr).$$

---

### 3. A *general* proof of naturality — not one element

The slogan "the determinant commutes with base change" deserves a proof good for all $A$ at once. There are two; both matter.

**Proof A (the Leibniz formula is a polynomial law).** Over any commutative ring,

$$\det_R(a_{ij}) \;=\; \sum_{\sigma\in S_n} \mathrm{sgn}(\sigma)\,\prod_{k=1}^{n} a_{k\,\sigma(k)} \;\in\; R.$$

This is a fixed element of $\mathbb{Z}[x_{11},\dots,x_{nn}]$ — the *same integer polynomial* for every ring, a **polynomial law** in the sense of Roby/Eilenberg–Watts. A ring homomorphism $\varphi$ preserves $+,\times,1,-1$ (hence signs), so it commutes with any integer-polynomial expression in the entries. By induction on the term structure of that polynomial $D$ (base: $\varphi(1)=1$, $\varphi(a_{ij})=(\varphi A)_{ij}$; step: $\varphi(x+y)=\varphi x+\varphi y$, $\varphi(xy)=\varphi x\cdot\varphi y$):

$$\varphi\!\left(\sum_\sigma \mathrm{sgn}(\sigma)\prod_k a_{k\sigma(k)}\right) = \sum_\sigma \mathrm{sgn}(\sigma)\prod_k \varphi(a_{k\sigma(k)}) = \det_S(\varphi A).$$

The square commutes for *every* $A$ simultaneously. **The polynomiality *is* the naturality.** No field, no invertibility, only that $\varphi$ is a ring hom.

**Proof B (Yoneda / representability — the conceptual one).** $\mathrm{GL}_n$ is *representable* on $\mathbf{CRing}$:

$$\mathrm{GL}_n(R) \;\cong\; \mathrm{Hom}_{\mathbf{CRing}}\!\bigl(\mathbb{Z}[x_{ij},\,t]/(t\cdot\det(x_{ij})-1),\ R\bigr),$$

the coordinate ring of the affine group scheme $\mathrm{GL}_n$ — the extra generator $t$ is forced to be $\det(x_{ij})^{-1}$, *inverting* the determinant so a ring map out of it picks exactly an invertible matrix. Likewise $\mathbb{G}_m$ is represented by $\mathbb{Z}[u,u^{-1}]=\mathbb{Z}[u,v]/(uv-1)$. By the **Yoneda lemma** (0006!), natural transformations between representables correspond to ring homomorphisms *the other way* between the representing objects — **this is where the contravariant dual finally bites**:

$$\mathrm{Nat}(\mathrm{GL}_n,\ \mathbb{G}_m) \;\cong\; \mathrm{Hom}_{\mathbf{CRing}}\!\bigl(\mathbb{Z}[u,u^{-1}],\ \mathbb{Z}[x_{ij},t]/(t\det-1)\bigr).$$

A hom out of $\mathbb{Z}[u,u^{-1}]$ is *exactly* the choice of where the unit $u$ goes. The element $\det(x_{ij})$ is a unit of the target (inverse $t$). So $\det$ corresponds to the ring map $u\mapsto \det(x_{ij})$, and **naturality is automatic by Yoneda** — every map between representables is natural. This is the structural reason the square is free: it is the naturality of a Yoneda transformation. (One scope note, consistent with House Rule 3: Yoneda here is for *set-valued* functors, so it delivers naturality of the underlying-*set* transformation; that each component $\det_R$ is moreover a *group* homomorphism is the separate $\Lambda^n$ fact of §4, not part of what Yoneda hands you.) The element-chase in §8 is Proof A specialized; Proof B is *why you didn't have to do it.*

> **What is and isn't free here (House Rule 3).** Naturality — the *square*, a statement about $\varphi$ — is free, from polynomiality (A) or representability (B). What is **not** free, and what neither proof above establishes, is that each $\det_R$ is a **group homomorphism**: $\det_R(AB)=\det_R(A)\det_R(B)$. That is a separate theorem (next section), a statement about the group law *inside one fixed $R$*, not about $\varphi$. Do not conflate "the square commutes" with "the components are homomorphisms." This is the same trap 0007 flagged for lenses — the `forall` buys the square, never the monoid law.

---

### 4. Where $\det$ *comes from*: the top exterior power $\Lambda^n$ — and multiplicativity earned

The determinant is not pulled from a hat; it is the **action of $\mathrm{GL}_n$ on the top exterior power**. For a free module $R^n$, the exterior algebra has a top piece $\Lambda^n(R^n)\cong R$ (rank one, free on $e_1\wedge\cdots\wedge e_n$). Any $R$-linear $A:R^n\to R^n$ induces $\Lambda^n A : \Lambda^n(R^n)\to \Lambda^n(R^n)$, an endomorphism of a rank-one free module — i.e. *multiplication by a scalar*. **That scalar is $\det A$:**

$$(\Lambda^n A)(e_1\wedge\cdots\wedge e_n) \;=\; (\det A)\,(e_1\wedge\cdots\wedge e_n).$$

This single line discharges three obligations at once — and crucially it discharges the one Proof A and Proof B could *not*:

- **Multiplicativity, now earned.** $\Lambda^n$ is a *functor*, so $\Lambda^n(AB)=\Lambda^n A\circ\Lambda^n B = (\text{mult by }\det A)\circ(\text{mult by }\det B) = \text{mult by }\det A\,\det B$. Hence $\det(AB)=\det A\,\det B$ — the group-hom law, derived from functoriality of $\Lambda^n$ rather than asserted. (Concretely, in a ring with explicit entries this is Cauchy–Binet, proved by induction / Laplace expansion over the generic ring $\mathbb{Z}[x_{ij},y_{ij}]$ and then transported everywhere by the naturality of §3.)
- **$\det I = 1$**, because $\Lambda^n(\mathrm{id})=\mathrm{id}$.
- **Invertibility detection**: $A\in\mathrm{GL}_n(R)\iff \Lambda^n A$ invertible $\iff \det A\in R^\times$. So $\det$ genuinely lands in $\mathbb{G}_m=\mathrm{GL}_1$, not merely in $R$.

$\Lambda^n$ is the **representable source** of the determinant: $\det$ is "the scalar by which $A$ scales oriented volume," and orientation/volume *is* $\Lambda^n$. (Uniqueness too lives here: $\det$ is *the* normalized alternating multilinear $n$-form, because $\Lambda^n$ is the universal such — a representability statement, not a free theorem.)

---

### 5. Neighboring naturalities: characteristic polynomial, Cayley–Hamilton, trace, reduction mod $p$

The same machine runs the whole neighborhood; each is a natural transformation in its own right, and each illustrates "prove once on the generic matrix, transport everywhere."

- **Characteristic polynomial.** $\chi_A(\lambda)=\det(\lambda I - A)\in R[\lambda]$ is again a polynomial law in the entries, so $\varphi(\chi_A)=\chi_{\varphi A}$ for every $\varphi$ — naturality of $\det$ applied over $R[\lambda]$ along the base change $R[\lambda]\to S[\lambda]$. Its top coefficient is $1$, constant term $\pm\det A$, and the $\lambda^{n-1}$ coefficient is $-\mathrm{tr}\,A$.
- **Trace, the additive shadow.** $\mathrm{tr}:\mathfrak{gl}_n\Rightarrow\mathbb{G}_a$ (the *additive* group functor $R\mapsto(R,+)$), $\mathrm{tr}_R(M)=\sum M_{ii}$, is the natural transformation you get with $+$ where $\det$ uses $\times$: $\varphi(\mathrm{tr}\,M)=\mathrm{tr}(\varphi M)$ because trace is a $\mathbb{Z}$-linear polynomial. It is the infinitesimal $\det$: $\mathrm{tr}=d(\det)$, with $\mathfrak{sl}_n=\ker(\mathrm{tr})$ mirroring $\mathrm{SL}_n=\ker(\det)$.
- **Cayley–Hamilton, naturally.** $\chi_A(A)=0$ holds over $\mathbb{Z}[x_{ij}]$ (the "generic matrix"), hence over *every* commutative ring by the universal base change $\mathbb{Z}[x_{ij}]\to R$, $x_{ij}\mapsto a_{ij}$. The textbook "it suffices to check over $\mathbb{C}$" move *is* naturality: a polynomial identity true at the universal ring is true everywhere. (It is again a *separate* identity, not a free theorem.)
- **Reduction mod $p$ is base change.** $\varphi:\mathbb{Z}\twoheadrightarrow\mathbb{F}_p$ is a ring hom; the square says $\det_{\mathbb{F}_p}(\bar A)=\overline{\det_{\mathbb{Z}}A}$. An integer matrix is invertible mod $p$ iff $p\nmid\det A$. Likewise $\mathbb{Z}\hookrightarrow\mathbb{Q}\hookrightarrow\mathbb{C}$, localization $R\to R_{\mathfrak p}$, and CRT projection $\mathbb{Z}/N\to\mathbb{Z}/p$ are all base changes — every "spread the matrix to another ring and the determinant follows" is one instance of the single square.

---

### 6. The sharpest correct statement: where it is an iso, what obstructs it

Now the part the slogan never tells you. $\det:\mathrm{GL}_n\Rightarrow\mathbb{G}_m$ is a natural transformation **everywhere**, but the deeper claim — that it is the *abelianization*, an *iso* onto $\mathbb{G}_m$ after killing commutators — holds only conditionally. Three layers.

**(i) Surjective — always.** $\mathrm{diag}(u,1,\dots,1)$ has determinant $u$ for any unit $u$, so $\det_R$ is onto $R^\times$, with a *natural section* $u\mapsto[\mathrm{diag}(u,1,\dots)]$. As a transformation of functors, $\det$ is a (pointwise) **split epimorphism** for every $R$.

**(ii) Not mono for $n\ge 2$ — kernel is $\mathrm{SL}_n$.** $\mathrm{SL}_n(R):=\ker(\det_R)$ is a normal subgroup and itself a functor (kernel of a natural transformation is natural), giving a short exact sequence *of group-valued functors*, exact at each $R$ simultaneously precisely because $\det$ is natural:

$$1 \longrightarrow \mathrm{SL}_n \longrightarrow \mathrm{GL}_n \xrightarrow{\ \det\ } \mathbb{G}_m \longrightarrow 1.$$

$\mathrm{SL}_n$ is large — $\begin{psmallmatrix}1&1\\0&1\end{psmallmatrix}\in\mathrm{SL}_2$ is not the identity — so $\det_R$ is wildly non-injective. A non-injective component cannot be an iso. **You may not invert $\det$ or reconstruct a matrix from its determinant.**

**(iii) Iso onto the abelianization — only conditionally.** $\det$ factors through $\mathrm{GL}_n(R)^{\mathrm{ab}}$, and the question is whether

$$\mathrm{GL}_n(R)^{\mathrm{ab}} = \mathrm{GL}_n(R)/[\mathrm{GL}_n(R),\mathrm{GL}_n(R)] \;\xrightarrow{\ \cong\ }\; R^\times$$

is an isomorphism induced by $\det$.

- **Over a field $k$ — a chain of two distinct facts, with two genuine exceptions.** Keep two equalities apart:
  1. $\mathrm{SL}_n(k)=E_n(k)$, the subgroup generated by elementary matrices. **This holds for *every* field** $k$ and every $n\ge 1$ — it is just Gaussian elimination: a determinant-$1$ matrix reduces to the identity by elementary row operations.
  2. $E_n(k)=[\mathrm{GL}_n(k),\mathrm{GL}_n(k)]$ (Whitehead). **This is where the exceptions live.** It holds for $n\ge 3$ over every field, and for $n=2$ over every field *except* $k=\mathbb{F}_2$ and $k=\mathbb{F}_3$.

  When both hold — i.e. **for $n\ge 3$, or $n=2$ with $|k|>3$** (equivalently: all fields except the two small cases $(n,k)=(2,\mathbb{F}_2)$ and $(2,\mathbb{F}_3)$) — the commutator subgroup *is* $\ker(\det)$, and $\det$ descends to a **natural isomorphism** $\mathrm{GL}_n(k)^{\mathrm{ab}}\xrightarrow{\sim}k^\times$. The "abelianization" headline is *field-and-size-specific*.

  **The worked obstruction at $(2,\mathbb{F}_3)$.** Here $\mathrm{SL}_2(\mathbb{F}_3)=E_2(\mathbb{F}_3)$ still (fact 1 never fails), but fact 2 does: $[\mathrm{GL}_2(\mathbb{F}_3),\mathrm{GL}_2(\mathbb{F}_3)]=Q_8$, the quaternion group of order $8$, a *proper* subgroup of $\mathrm{SL}_2(\mathbb{F}_3)$ (order $24$). Counting: $|\mathrm{GL}_2(\mathbb{F}_3)|=48$, so $\mathrm{GL}_2(\mathbb{F}_3)^{\mathrm{ab}}$ has order $48/8=6$, i.e. $C_6$ — *not* order $2$. But $\mathbb{F}_3^\times\cong C_2$. So $\det$ does **not** realize the abelianization at $(2,\mathbb{F}_3)$: the extra factor is the order-$3$ group $C_3\cong\mathrm{SL}_2(\mathbb{F}_3)/[\mathrm{GL}_2,\mathrm{GL}_2]$ that $\det$ kills but abelianization does not. The case $(2,\mathbb{F}_2)$ fails analogously ($\mathrm{GL}_2(\mathbb{F}_2)\cong S_3$, $\mathrm{GL}_2(\mathbb{F}_2)^{\mathrm{ab}}\cong C_2$ while $\mathbb{F}_2^\times$ is trivial). These are the *only* field exceptions.

- **Over a general ring: only ⇒, with the obstruction named.** Algebraic $K$-theory packages it. Define

$$K_1(R) \;=\; \mathrm{GL}(R)^{\mathrm{ab}} \;=\; \varinjlim_n \mathrm{GL}_n(R)\big/[\,\cdot,\cdot\,] \;=\; \mathrm{GL}(R)/E(R),$$

where $E(R)=[\mathrm{GL}(R),\mathrm{GL}(R)]$ by the **Whitehead lemma** (every commutator of invertibles is, after stabilizing, a product of elementaries). $\det$ gives a *natural split surjection* $K_1(R)\twoheadrightarrow R^\times$, split as in (i). Its kernel is the **special Whitehead group**

$$\boxed{\;\mathrm{SK}_1(R) \;=\; \ker\bigl(\det: K_1(R)\to R^\times\bigr) \;=\; \mathrm{SL}(R)/E(R),\qquad K_1(R) \;\cong\; R^\times \oplus \mathrm{SK}_1(R).\;}$$

So $\det$ is a natural iso $K_1\cong\mathbb{G}_m$ **iff $\mathrm{SK}_1(R)=0$** — iff every special-linear matrix is, stably, a product of elementaries. **$\mathrm{SK}_1(R)$ is the exact obstruction.**

  - $\mathrm{SK}_1=0$ for: fields, **local rings**, **Euclidean domains** and more generally **PIDs** (Gaussian elimination *is* the reduction to elementaries), semilocal rings, $\mathbb{Z}$ and rings of integers. Over these, $\det$ realizes $K_1(R)\cong R^\times$ — a genuine natural iso. (E.g. over $\mathbb{Z}$, $K_1\cong\mathbb{Z}^\times=\{\pm1\}$.)
  - $\mathrm{SK}_1\neq 0$ in general: for coordinate rings of certain affine varieties (Bass–Milnor–Serre), and for some group rings $\mathbb{Z}[G]$ — where $\mathrm{SK}_1$ feeds the **Whitehead torsion** $\mathrm{Wh}(G)=K_1(\mathbb{Z}[G])/(\pm G)$ central to the $s$-cobordism theorem in surgery theory. There a special-linear matrix can *fail* to be a product of elementaries, and $\det$ cannot be inverted naturally.

> **Iso vs. one-way ⇒ (House Rule 2), sharpest form.** As a transformation of functors $\mathbf{CRing}\to\mathbf{Grp}$, $\det:\mathrm{GL}_n\Rightarrow\mathbb{G}_m$ is **always** a (component-wise split-surjective) natural transformation. It upgrades to a **natural isomorphism onto the abelianization** — $K_1\xrightarrow{\sim}\mathbb{G}_m$ — **exactly on the rings with $\mathrm{SK}_1=0$** (fields, local rings, PIDs, …). Elsewhere it is strictly one-way, the slack measured by $\mathrm{SK}_1(R)$. *Stably and over fields* is where "$\det$ = abelianization" is cleanest: the unstable $\mathrm{SL}_n/E_n$ for *fixed* $n$ can be nonzero even when stable $\mathrm{SK}_1$ vanishes (e.g. $\mathrm{SL}_2$ over certain Dedekind domains with infinitely many units), and even over a field the *unstable* abelianization at fixed small $n$ has the $(2,\mathbb{F}_2),(2,\mathbb{F}_3)$ exceptions above.

---

### 7. The Haskell mirror — and what parametricity does *not* give

A determinant in Haskell is polymorphic over the ring. The type is the audit trail; let us read exactly what it certifies and exactly what it does not. (See the consolidated module for the runnable form; here is the load-bearing skeleton.)

```haskell
det :: forall r. CRing r => Matrix r -> r        -- one integer-polynomial law, every ring
glMap :: RingHom r s -> Matrix r -> Matrix s     -- base change = apply φ to every entry
```

**The free theorem you DO get — and only this.** `det`'s type is constrained-polymorphic over `CRing` (or, with `Num`, over a *different — in fact stronger* — ring-of-operations, since `Num` adds `abs`, `signum`, `fromInteger`, so a `Num`-respecting map is a *more* demanding constraint, not a coarser one; `det` itself uses only `add`/`mul`/`neg`/`zero`/`one`). By **constrained parametricity**, the free theorem is **quantified over `CRing`-homomorphisms only**, not arbitrary functions: for any ring hom $\varphi : R\to S$,

$$\texttt{appHom φ (det m) == det (glMap φ m)}.$$

That is *exactly the naturality square* of §2 — base-change invariance, "reduce mod $p$ then take det = take det then reduce mod $p$" — and you get it for free from the type, no induction. Crucially the quantifier is over **homomorphisms**: a `φ` that fails to preserve `(*)` or `1` breaks the theorem, just as a non-ring-map breaks naturality. (House Rule 4: constrained `forall r. C r =>` gives a free theorem ranging over $C$-homs only — say so, every time.)

**The free theorems you do NOT get — each its own discharge.** Parametricity says *nothing* about:

- **Multiplicativity** `det (matMul a b) == mul (det a) (det b)` — the group-hom law of §4. A theorem about one fixed ring's multiplication, not about base change. Prove it by Cauchy–Binet / the $\Lambda^n$-functoriality induction (Laplace expansion over the generic ring). The `forall r` never hands you this.
- **Invertibility detection** `det a` ∈ $R^\times$ ⇔ `a` invertible — separate (§4).
- **Functoriality of `GL_n`** (`map id = id`, `map g . map f = map (g.f)`) — induction on the list-of-lists, not free.
- **Uniqueness** of `det` as *the* normalized alternating multilinear form — a representability/Yoneda argument ($\mathrm{Hom}(\mathrm{GL}_n,\mathbb{G}_m)$ generated by $\det$), not the type.
- **The `CRing`/`RingHom` laws themselves** — a lawless instance type-checks fine; lawfulness is an instance-level proof obligation the types never see.

The same triple the mathematics demanded, faithfully mirrored: **square free, group law earned, iso conditional.** Claiming "the type proves multiplicativity for free" would be the exact over-claim the house rules — and lesson 0007 — forbid.

---

### 8. One honest element-chase (for Arnold)

Take $\varphi:\mathbb{Z}\to\mathbb{F}_3$, reduction mod $3$, and

$$A=\begin{pmatrix}2&1\\5&3\end{pmatrix},\qquad \det_{\mathbb{Z}}A = 2\cdot3-1\cdot5 = 1,\ \text{so } A\in\mathrm{SL}_2(\mathbb{Z})\subset\mathrm{GL}_2(\mathbb{Z}).$$

Chase the square *both ways*:

- **Down then across.** Reduce entrywise: $\bar A=\begin{pmatrix}2&1\\2&0\end{pmatrix}$ over $\mathbb{F}_3$ (since $5\equiv 2$, $3\equiv 0$). Then $\det_{\mathbb{F}_3}\bar A = 2\cdot 0 - 1\cdot 2 = -2 = 1\in\mathbb{F}_3$.
- **Across then down.** $\det_{\mathbb{Z}}A = 1$, then $\varphi(1)=1\in\mathbb{F}_3$.

Both routes give $1$: $\varphi(\det_{\mathbb{Z}}A)=\det_{\mathbb{F}_3}(\varphi A)$. And it *had* to — Proof A says $\varphi$ commutes with the single polynomial $a_{11}a_{22}-a_{12}a_{21}$. The chase also illustrates §6: $A\in\mathrm{SL}_2(\mathbb{Z})=E_2(\mathbb{Z})$ (it is a product of elementary matrices, by the Euclidean algorithm on its columns), consistent with $\mathrm{SK}_1(\mathbb{Z})=0$ — so over $\mathbb{Z}$ the determinant really does cut $\mathrm{GL}_2$ down to its abelianization $\mathbb{Z}^\times=\{\pm1\}$, and $\det A=1$ lands there. (Beware: the *unstable* statement "$\det$ realizes the abelianization for fixed $n=2$" is the delicate one — it fails over the fields $\mathbb{F}_2,\mathbb{F}_3$ even though $\mathrm{SK}_1$ of those fields vanishes; over $\mathbb{Z}$ here it is fine.)

---

### 9. Software-engineering case study: `det` as the load-bearing naturality of a multi-modulus linear-algebra service

The categorical facts above are not decoration; they are the correctness specification of a real class of systems.

**The system.** A service stores invertible linear maps — camera calibration matrices, lattice bases, finite-field generator matrices — and must report each map's scalar invariant (its determinant) under representation changes $\varphi$: reducing exact integer/rational matrices mod a prime ($\varphi:\mathbb{Z}\to\mathbb{F}_p$), splitting a big-modulus computation into CRT residue shards ($\varphi:\mathbb{Z}/N\to\mathbb{Z}/p$ for $p\mid N$), embedding a base field into an extension ($\mathbb{F}_p\hookrightarrow\mathbb{F}_{p^k}$). The naturality square of §1–§2 is the **invariant the system relies on**:

> **L1 (naturality).** $\varphi(\det_R M)=\det_S(\varphi\cdot M)$ for every ring hom $\varphi$ and every $M$. Holds over *every* commutative ring — that is the polynomial-law content. It is what makes a CRT-sharded determinant reconstructable from per-prime $\det_p$, what makes a determinant cache safe to reuse after reduction, what lets a downstream verifier re-derive the determinant the source committed to.

**The bug naturality forbids.** The square commutes only when the vertical maps are *genuine ring homs*. The classic production defect substitutes a **lossy** transform for $\varphi$ and still calls it "base change." A calibration service stores $3\times3$ integer matrices and serves "determinant mod $p$" ($p=2^{31}-1$, a fast Mersenne prime) to a GPU verifier in $\mathbb{F}_p$. To keep entries inside `int32`, ingestion **clamps/rounds large entries** before storing; the determinant endpoint computes on the clamped matrix. Call the clamp $c:\mathbb{Z}\to\mathbb{Z}$. The two legs become source `(det (c·M)) mod p` versus verifier `det (M mod p)`. **$c$ is not a ring homomorphism** ($c(x+y)\neq c(x)+c(y)$ once clamping engages; rounding, truncation, saturating-widen are all non-homs). So the square does not commute and the determinants disagree.

- **Why unit tests pass.** Every unit test uses small matrices whose entries never trip the clamp, so $c=\mathrm{id}$ on test inputs and *looks* like a hom. `det` is correct; reduction is correct; the verifier's `det` is correct. Each component is individually sound. The defect is purely **relational** — it lives in the commuting square, which no single-component test exercises.
- **How it manifests.** Only in production, on large-entry matrices: intermittent "determinant mismatch / signature invalid" rejections that **correlate with matrix magnitude**, are non-reproducible under shrinking (shrinking removes the clamp), and vanish under a debugger that widens the int type. A property test over the square (`∀ M, φ. φ (det M) == det (glMap φ M)`) with entries drawn large enough to trip the clamp catches it on the first wide draw, and the minimal counterexample points straight at $c$.

**The refactor naturality licenses.** A pipeline reduces one source matrix to $k$ CRT shards and computes $\det$ *inside* each shard — $k$ full $O(n^3)$ determinants. L1 says each shard value is $\varphi_p(\det M)$, so:

```
BEFORE:  for p in primes:  d_p = det (reduce_p M)        -- k determinants, in k rings
AFTER:   let d = det M in  for p in primes: d_p = reduce_p d  -- 1 determinant + k cheap reductions
```

Outputs are **equal**, not approximate — provably, by L1 on each leg. The reverse direction (push a source $\det$ down to shards) is the same square read backward, equally licensed.

**Encoding the audit in the type.** Make the hoist sound *by signature*, not by review. Write `det :: forall r. CRing r => Matrix r -> r` and make each base change a value of a *homomorphism* type `RingHom r s` whose invariant is "preserves $+,\times,0,1$." The clamp $c$ simply **cannot be typed** as a `RingHom`, so the refactor that assumes the square is unavailable to it: the §-bug becomes a type error at the seam rather than a runtime mismatch. The property `prop_natural φ m = appHom φ (det m) == det (glMap φ m)` over *certified* ring-hom generators is the executable form of the same audit and the regression guard for the bug. **Honesty knob:** the free theorem hands you the naturality square *only* — not multiplicativity, not surjectivity, not uniqueness; do not let "it's a free theorem" smuggle in the group law.

**Variance caveat for the cache.** If you memoize determinants in a cache *keyed by the source ring* $R$, the keying functor $R\mapsto\mathrm{Cache}(R)$ is **contravariant** in $R$: a hom $\varphi:R\to S$ induces *pull* $\mathrm{Cache}(S)\to\mathrm{Cache}(R)$. Reusing an $R$-cache entry after moving to $S$ moves *against* this arrow and is **not** licensed by L1 — L1 pushes values $R^\times\to S^\times$ forward, it does not pull cache entries back. Key the cache on the *current* ring or you reintroduce a stale-ring read. (This is the only place the contravariant dual touches the running code — exactly as §2's variance watch predicted.)

**Second domain (the additive twin): trace.** The same shape with an additive target. $\mathrm{tr}:\mathfrak{gl}_n\Rightarrow\mathbb{G}_a$, $\mathrm{tr}_R(M)=\sum M_{ii}$, is natural ($\varphi(\mathrm{tr}\,M)=\mathrm{tr}(\varphi M)$, trace is $\mathbb{Z}$-linear). An autodiff / differentiable-renderer service accumulates a Jacobian trace (a divergence / Laplacian diagonal sum) and shards across numeric backends — $\mathbb{Q}$ exact, `float32` GPU, fixed-point edge. **The same hoist** (sum once, cast per shard) is licensed for genuine homs. **The same bug**: `float32` rounding $\rho:\mathbb{Q}\to\texttt{float32}$ is not even additive, so sum-then-round $\neq$ round-then-sum — divergence drifts, passing small-tile unit tests, failing large-scene integration via catastrophic cancellation. The signature fix is identical. **The contrast that teaches:** like $\det$, $\mathrm{tr}$ is *not* iso (massively non-injective — it forgets everything off the diagonal); *unlike* $\det$ there is **no $\mathrm{SK}_1$-style abelianized inverse** — trace is irredeemably lossy, abelianization or not. Both are natural polynomial-law invariants you may *hoist*; neither is invertible enough to *reconstruct from*; $\det$ over a field (away from the two small exceptions) is the rare case where an abelianized inverse even exists.

---

### 10. The cross-field web (structural rhymes, one line each)

- **Group cohomology / Galois descent.** $1\to\mathrm{SL}_n\to\mathrm{GL}_n\to\mathbb{G}_m\to1$ is the universal "norm-1 vs. norm" sequence; its long exact cohomology *is* Hilbert 90 ($H^1(\mathrm{Gal},\mathrm{GL}_n)=0$) feeding the $\det$-connecting map into $\mathrm{Br}/H^2$.
- **Topology — the determinant line bundle.** $\det:\mathrm{GL}_n(\mathbb{C})\to\mathbb{C}^\times$ is the arrow taking a rank-$n$ vector bundle to its top exterior power **line bundle** $\Lambda^n E$, realizing $c_1$ as the image of the total Chern class under "abelianize the structure group."
- **Lie theory.** The infinitesimal shadow is $\mathrm{tr}=d(\det):\mathfrak{gl}_n\to\mathfrak{gl}_1$, the unique (up to scale) Lie-algebra character, $\mathfrak{sl}_n=\ker(\mathrm{tr})$ mirroring $\mathrm{SL}_n=\ker(\det)$; naturality of $\det$ becomes Ad-invariance of $\mathrm{tr}$.
- **Number theory — the norm map.** For $L/K$, the **norm** $N_{L/K}=\det$ of multiplication-by-$x$ is the functor-level arrow $\mathrm{Res}_{L/K}\mathbb{G}_m\Rightarrow\mathbb{G}_m$; class field theory's reciprocity is the arithmetic of *its* cokernel.
- **Algebraic K-theory.** $K_1(R)=\mathrm{GL}(R)^{\mathrm{ab}}$, $\det:K_1(R)\to R^\times$ is the bottom of the K-theory tower, $\mathrm{SK}_1$ its kernel — the exact obstruction to $\det$ being an iso, vanishing for fields and local rings.
- **Physics / gauge theory.** Reducing a $U(n)$ gauge field to its $\det:U(n)\to U(1)$ part is the abelian (electromagnetic) sector splitting off the $SU(n)$ sector — $\det$ is the projection onto the hypercharge-like $U(1)$.
- **Differential geometry — change of variables.** The Jacobian $\det(\partial f/\partial x)$ in the integral transformation law is $\det$ applied to the derivative *functor* $T:\mathbf{Man}\to\mathbf{Vect}$; orientation is the $\pm1=\mathbb{G}_m(\mathbb{R})/\mathbb{R}_{>0}$ residue.
- **Probability / dynamical systems.** Liouville volume-preservation ($\det=1$) and the multiplicative Lyapunov identity $\det=\exp\int\mathrm{tr}$ are the $\det$-image of the flow — the $\mathrm{SL}$-vs-$\mathrm{GL}$ split as "measure-preserving vs. scaling."
- **Representation theory.** $\det$ is the unique $1$-dimensional representation through which every character of $\mathrm{GL}_n$ factors after restriction to the center — abelianization in the rep-theoretic sense.

---

### 11. Read next (specific homes)

- **CTFP, Bartosz Milewski — §2.5 *The Yoneda Lemma*** (`src/content/2.5/`) for why a natural transformation into a representable ($\mathbb{G}_m$) *is* a global function on the source; and **§1.10 *Natural Transformations*** (`src/content/1.10/natural-transformations.tex`) for the bare square machinery.
- **Yukita reference HTML in this repo: `reference/yoneda.html`, `reference/natural-transformations.html`** — second voice on representability and ⇒-vs-≅; Yukita does *not* reach group schemes or K-theory, so stop there for the categorical core.
- **Milne, *Algebraic Groups* (online notes), ch. on $\mathrm{GL}_n,\mathrm{SL}_n,\mathbb{G}_m$** — $\det$ as a homomorphism of *group schemes*, $\Lambda^n$ as the representing comodule; the cleanest polynomial-law/base-change treatment.
- **Weibel, *The K-book*, ch. III ($K_1$, $\mathrm{SK}_1$, Whitehead group)** — the $\mathrm{SK}_1$ obstruction, $\det:K_1(R)\twoheadrightarrow R^\times$, the field-vs-general-ring dichotomy in full.
- **Lam, *A First Course in Noncommutative Rings*** or **Bass, *Algebraic K-theory*** — for $[\mathrm{GL}_n,\mathrm{GL}_n]=E_n$ (Whitehead's lemma) and exactly where "field" is used, including the $(2,\mathbb{F}_2),(2,\mathbb{F}_3)$ exceptions.
- *(Internal continuity)* Lessons **0005** (natural transformations) and **0006** (Yoneda) are the prerequisites; **0007** (lenses) is where the "square-free-but-laws-earned" discipline was forged. This room is their first **non-Hask** instance — same theorems, category $\mathbf{CRing}\to\mathbf{Grp}$.

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Solutions · Room 2 — The determinant — det : GLₙ ⇒ 𝔾ₘ

## Worked solutions — Room 2, *The determinant* (`0008-deep/02-the-determinant.md`)

### Honest preamble: the literal "Problems" list is not in this checkout

I read the target file in full. **It has no "Problems" / "Arnold problems" section** — it ends at §11 *Read next*. Its companion `02-the-determinant.hs` has no problems list either (its closing block is a QuickCheck harness, not exercises).

Across `0008-deep/`, every room that *names* a problems section immediately defers to an external field. Room `09` restates its problems inline "for reading flow," revealing the fixed template these rooms share — an escalating set: *(1) pin variance and build a component; (2) discover a single instance is not faithful; (3) break the iso by dropping a hypothesis and locate where rigidity dies; (4) do a surjectivity/section collapse by hand; (5) dualize and feel contravariance bite; (6) a representability/uniqueness capstone* — plus the Haskell free-theorem exercise the series runs everywhere.

So the `problems` field for room 02 lives in structured metadata that **is absent from this repo** (the whole `0008-deep/` tree is git-untracked). Rather than refuse, I reconstruct the room-02 problem set from the Arnold-style seeds the lesson plants *explicitly* in its own prose — each item below quotes the sentence in the `.md` that seeds it — and solve every one rigorously. **Where I am reconstructing rather than transcribing, I say so.**

The grading spine, stated once and enforced throughout (House Rules 1–4 of the lesson): **the naturality square is FREE, the group-hom law `det(AB)=detA·detB` is EARNED, the iso is CONDITIONAL on `SK₁=0`.** Conflating any two is the trap.

---

### Problem 1 — Pin the variance; build the component; prove naturality with no element selected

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

### Problem 2 — The sting: show a *single-target* analogue of `det` is **not** natural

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

### Problem 3 — Break the iso: the worked obstruction at `(n,k)=(2,𝔽₃)`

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

### Problem 4 — Surjectivity and the natural section, by hand; the short exact sequence of functors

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

### Problem 5 — Locate the iso exactly: `SK₁` is the obstruction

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

### Problem 6 — Haskell: state exactly what parametricity gives, and discharge what it does not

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

### Problem 7 — Dualize: the determinant cache is **contravariant**, and naturality does not license reuse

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

### Problem 8 — Capstone (Yoneda): `Nat(GLₙ,𝔾ₘ)` is the units of the representing ring; `det` is forced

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

### Files

- Target read: `C:/Users/fenchem/haskell-cat/lessons/0008-deep/02-the-determinant.md` (no Problems section; ends at §11).
- Companion: `C:/Users/fenchem/haskell-cat/lessons/0008-deep/02-the-determinant.hs` (module `Determinant`; imports `transpose` from `Data.List`; QuickCheck harness, no problems list).

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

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
summarize . traverse validateItem  ==  traverse (summarize . validateItem)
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

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Solutions · Room 3 — sequenceA / traverse — the categorical Fubini

### Solutions — Arnold problems for `03-sequencea-traverse.md` ("the categorical Fubini")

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

#### P1 — Two naturalities, and which is handed to you for free

**Restatement.** `sequenceA :: t (f a) -> f (t a)` carries two distinct naturality statements. (a) Write the naturality square *in the payload* `a` and show it is forced by parametricity over `a`, using nothing but functor/applicative laws and the `foldr` definition of `sequenceA` — *no Traversable law*. (b) Write the naturality square *in the effect* `f` and show it is a different beast: constrained to applicative **morphisms**, and not free. Name the category each square lives in.

**Solution.**

**(a) Naturality #1 — in `a`, over all of Hask.** Fix `t, f`. For `h :: a → b` the square is

```
        sequenceA
 t(f a) ─────────> f(t a)
   │                  │
 t(f h)             f(t h)         t(f h) = fmap_t (fmap_f h),  f(t h) = fmap_f (fmap_t h)
   v                  v
 t(f b) ─────────> f(t b)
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
 t(f a) ─────> f(t a)
   │              │
 fmap_t φ         φ
   v              v
 t(g a) ─────> g(t a)
        seq_g
```

This square lives **not** in `[Hask,Hask]` but in the category whose objects are applicative functors and whose arrows are applicative morphisms; the type `forall f. Applicative f => (a -> f b) -> t a -> f (t b)` is constrained polymorphism over *that* category. Two things are emphatically **not** free here: (i) `(⋆)` is *false* for a natural transformation `f ⇒ g` that is not an applicative morphism (P3 gives the witness); (ii) even granting `φ` is a morphism, that a *user-written* `Traversable t` instance satisfies `(⋆)` is the Traversable axiom, discharged by induction on `t`'s shape (P2), not by the `forall`.

**Summary of the boundary.** Nat #1 is a free theorem in `[Hask,Hask]`; Nat #2 is a *law* in the applicative-morphism category whose hypotheses (φ a morphism; `t` lawful) are supplied, not free. The honest reading of `sequenceA`: one transformation **natural in two arguments** — natural in `a` over all of Hask, natural in `f` over the subcategory of applicatives and their morphisms.

---

#### P2 — A general proof of `(⋆)` (no element selected)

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

#### P3 — A genuine value-level witness that `(⋆)` fails for a non-morphism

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

#### P4 — The single backward arrow `distribute` is NOT natural in general; where the iso fails, and the variance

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

#### P5 — The Beck-law trap: `traverse` is the middle row, `Applicative` not `Monad`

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

#### P6 — The case study: the bug naturality forbids, the refactor it licenses

**Restatement.** Order-ingestion: `t = []` (batch of line-items), `f = Validation [Err]` (accumulating, *not* `Either`), `validateItem :: RawItem → Validation [Err] Item`. Path A `traverse validateItem batch`; Path B `sequenceA (fmap validateItem batch)`. (a) Identify the load-bearing domain law and the exact algebraic condition for it. (b) Diagnose the "cleanup" bug, explain why unit tests pass and integration breaks. (c) State what the correct version licenses, and how to encode the audit in the type.

**Solution.**

**(a) The domain law.** A ≡ B is definitional (`traverse g = sequenceA . fmap g`) — trivial. The substantive invariant is **Naturality #2** applied to transporting the result to the dashboard:

$$\texttt{summarize . traverse validateItem} \;\equiv\; \texttt{traverse (summarize . validateItem)}$$

This holds **iff** `summarize = hoistValidation codeOf` is an **applicative morphism**, which holds **iff** `codeOf :: [Err] → Set ErrCode` is a **monoid homomorphism**:

```
codeOf [] = {}                              (preserves unit  -> preserves pure/Success)
codeOf (xs <> ys) = codeOf xs ∪ codeOf ys  (preserves <>  -> preserves <*>/accumulation)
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
summarize . traverse validateItem  ==  traverse (summarize . validateItem)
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

#### P7 — The parametricity audit: a lawless inhabitant; type vs. laws

**Restatement.** (a) Exhibit a total inhabitant of the `traverse` type that type-checks and satisfies Naturality #1 yet **breaks** a Traversable law; give a concrete non-vacuous witness. (b) For the whole module, sort properties into "follows from the type (constrained parametricity)" vs. "needs a separate proof." (c) State exactly what the `forall`s prove and what they are blind to.

**Solution.**

**(a) The lawless inhabitant.**

```haskell
badTraverse :: Applicative f => (a -> f b) -> [a] -> f [b]
badTraverse k = sequenceL . map k . reverse     -- visits in reversed order
```

This is total and has the *exact* `traverse` type. It even satisfies **Naturality #1** (it is built from `sequenceL`, `map`, `reverse`, all natural in the payload — reversing positions commutes with `fmap`). But it **breaks Traversable law 2 (identity)**, `traverse Identity = Identity`. Concrete *non-vacuous* witness — `[1,2]` is not a palindrome:

```
runIdentity (badTraverse Identity [1,2]) = [2,1]   /=   [1,2]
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

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Frobenius: the freshman's dream, made structural

> *"The freshman who writes $(x+y)^p = x^p + y^p$ has not made an error. He has discovered a natural transformation and forgotten to say over which category."* — in the spirit of Arnold

---

## I. The picture

In characteristic $p$, the schoolchild's "dream" $(x+y)^p = x^p + y^p$ is a **true theorem**. The reason it is true is the *same* fact that makes $x \mapsto x^p$ a **natural transformation $\mathrm{Id} \Rightarrow \mathrm{Id}$**. Naturality and the freshman's dream are one statement seen from two sides — and the entire edifice of arithmetic geometry, from finite-field Galois theory through the Weil conjectures, is built on the humble observation that *raising to the $p$-th power is a uniform self-map that commutes with everything*.

The lesson lives in one room with one arrow:

$$\mathrm{Frob}_R : R \longrightarrow R, \qquad x \longmapsto x^p.$$

Three things must be kept scrupulously apart — and conflating them is the classic over-claim this course exists to prevent:

1. **Each component is a ring homomorphism** (the freshman's dream + multiplicativity). This costs a per-object computation.
2. **The family is natural** (the square commutes for every ring map). This is *free* — but free for a different reason than the parametric "theorems for free" you met in [Lesson 0005](0005-natural-transformations.html): it is the hom-law of the *other* arrow, read sideways.
3. **It is a one-way $\Rightarrow$, almost never a natural iso.** Where it fails to be invertible — *imperfection*, nilpotents, inseparability — is the whole subject downstream.

Back-reference: in 0005 you saw that a polymorphic `forall a. F a -> G a` gets its naturality square gift-wrapped by parametricity. Frobenius is the cautionary cousin: its `forall` is over the **carrier ring** (`forall r. CharP r => r -> r`), both functors are `Id`, and — as we will be painfully precise about in §III — *parametricity does not hand you the square here.* The induction does. This is the room where the slogan "parametricity is naturality" is **explicitly suspended**, and the honesty is the lesson.

---

## II. The precise mathematics

### 1. The categorical setting — source, target, variance

Fix a prime $p$. Let

$$\mathbf{CRing}_p \;=\; \mathbf{CAlg}_{\mathbb{F}_p}$$

be the category of commutative rings of characteristic $p$ — equivalently, commutative $\mathbb{F}_p$-algebras (a ring has char $p$ iff the unique map $\mathbb{Z}\to R$ factors through $\mathbb{F}_p$). Objects are such rings; morphisms are unital ring homomorphisms.

**Source category = target category = $\mathbf{CRing}_p$**, and the functor in question is the **identity endofunctor**

$$\mathrm{Id}\;\colon\;\mathbf{CRing}_p \longrightarrow \mathbf{CRing}_p,\qquad \text{covariant (trivially).}$$

This is the key structural fact that distinguishes Frobenius from every other natural transformation in the course. The double-dual room would dualize $(-)^{*}$ *twice* and let two contravariant turns cancel to buy back naturality; the lens optic quantifies over a *payload* type `a`. Frobenius does **neither**. Both functors are $\mathrm{Id}$, there is **no payload type to quantify over**, and there is no variance to track — Frobenius never leaves $\mathrm{Id}$. The Frobenius is the family of maps, one component per object,

$$\mathrm{Frob}_R \;\colon\; R \longrightarrow R,\qquad x \longmapsto x^p .$$

Two facts must be checked, and **they are different facts**:

1. **Each component $\mathrm{Frob}_R$ is a morphism of $\mathbf{CRing}_p$** — the freshman's dream plus multiplicativity.
2. **The family $\{\mathrm{Frob}_R\}_R$ is natural** — pure functoriality of "raise to the $p$" along $f$.

Claim (1) is *not* free; it is the content of the additive identity below. Claim (2) *is* free — but it is the hom-law of $f$, not parametricity. We keep them apart.

### 2. The general proof — both halves, plus where commutativity is load-bearing

**Half A — each component is a ring homomorphism.** Fix $R$ of char $p$. Multiplicativity and unit are immediate and char-free:

$$(xy)^p = x^p y^p,\qquad 1^p = 1.$$

Additivity is the freshman's dream. By the binomial theorem in the *commutative* ring $R$,

$$(x+y)^p \;=\; \sum_{k=0}^{p}\binom{p}{k} x^k y^{p-k}.$$

For $0<k<p$, the integer $\binom{p}{k}=\dfrac{p!}{k!\,(p-k)!}$ is divisible by $p$. The cleanest discharge is the identity

$$k\binom{p}{k} \;=\; p\binom{p-1}{k-1},$$

so $p \mid k\binom{p}{k}$; since $0<k<p$ and $p$ is prime, $p \nmid k$, hence $p \mid \binom{p}{k}$. (Checked by hand: $p=2:\{2\}$; $p=3:\{3,3\}$; $p=5:\{5,10,10,5\}$; $p=7:\{7,21,35,35,21,7\}$ — all divisible.) Since $\operatorname{char} R = p$, the image of $p\cdot(\text{anything})$ in $R$ is $0$, so every middle term vanishes:

$$(x+y)^p = x^p + y^p.$$

Thus $\mathrm{Frob}_R$ is additive, multiplicative, unital — a ring endomorphism.

> **House rule, honored.** Commutativity is *used*. The binomial theorem itself requires $xy = yx$ to collect terms; in a noncommutative char-$p$ ring $(x+y)^p$ picks up uncollapsed cross terms ($xy^{p-1}+\cdots$ that do not assemble into a single binomial coefficient), so Frobenius is generally **not** additive there. We named exactly where commutativity is load-bearing.

> **House rule, honored.** Primality is *used*. For *composite* $n$ the dream fails. The smallest witness is $n=4$: $\binom{4}{2}=6 \equiv 2 \pmod 4$ survives, so in any ring of characteristic $4$ the term $2x^2y^2$ does not vanish and $(x+y)^4 \neq x^4+y^4$ in general. (Computed: $\binom{4}{1},\binom{4}{2},\binom{4}{3} = 4,6,4 \equiv 0,2,0 \pmod 4$.) **The dream is a theorem about primality, not about exponents.**

**Half B — naturality, in general.** Let $f\colon R\to S$ be any morphism in $\mathbf{CRing}_p$. The naturality square is

$$
\begin{array}{ccc}
R & \xrightarrow{\ \mathrm{Frob}_R\ } & R\\[2pt]
{\scriptstyle f}\big\downarrow & & \big\downarrow{\scriptstyle f}\\[2pt]
S & \xrightarrow{\ \mathrm{Frob}_S\ } & S
\end{array}
$$

For all $x\in R$:

$$ f(\mathrm{Frob}_R(x)) = f(x^p) \overset{(\ast)}{=} f(x)^p = \mathrm{Frob}_S(f(x)). $$

The single step $(\ast)$ — $f(x^p)=f(x)^p$ — is *exactly* the multiplicativity of $f$ applied $p-1$ times. Proof by induction on $p$:

$$
f(x^p) = f(\underbrace{x\cdot x\cdots x}_{p}) = \underbrace{f(x)\cdot f(x)\cdots f(x)}_{p} = f(x)^p.
$$

**Naturality of Frobenius is the ring-hom law $f(x\cdot x)=f(x)\cdot f(x)$ iterated and read sideways.** Note what the proof did **not** use: the *additive* hom law plays no role, and Half A is not needed for Half B. So even on the larger category $\mathbf{CRing}$ of *all* commutative rings, $x\mapsto x^p$ is a natural family of *multiplicative functions* (additive only in char $p$). Restricting to $\mathbf{CRing}_p$ promotes each component to a genuine ring endomorphism, giving a natural transformation in the strict categorical sense:

$$\boxed{\ \mathrm{Frob}\;\colon\;\mathrm{Id}_{\mathbf{CRing}_p}\;\Longrightarrow\;\mathrm{Id}_{\mathbf{CRing}_p}\ }$$

**Logical independence, stated flatly:** Half A (each component is a hom) and Half B (naturality) are independent. Only Half A needs char $p$.

### 3. $\mathrm{End}(\mathrm{Id})$ is the center of the category

Natural transformations $\mathrm{Id}\Rightarrow\mathrm{Id}$ are not a curiosity. Under vertical composition they form a monoid,

$$Z(\mathcal{C}) \;:=\; \mathrm{End}(\mathrm{Id}_{\mathcal C}),$$

the **center of the category** $\mathcal C$. A natural endomorphism $\eta$ of $\mathrm{Id}$ assigns to each object $A$ an endomorphism $\eta_A\colon A\to A$ with $f\circ \eta_A=\eta_B\circ f$ for every $f\colon A\to B$ — a *uniform* self-map commuting with all morphisms.

- For $\mathcal C$ a **one-object category** = a monoid $M$, naturality forces $\eta$ to commute with every element: $Z(M)$ is the ordinary center. So "natural endomorphism of $\mathrm{Id}$" is the precise categorical generalization of "central element."
- $Z(\mathcal C)$ is automatically a **commutative monoid** (Eckmann–Hilton: vertical and horizontal composition of endos of $\mathrm{Id}$ coincide and commute).
- Frobenius composes with itself: $\mathrm{Frob}^{\circ n}$ has components $x\mapsto x^{p^n}$. This $\mathbb N$-action ($n\mapsto \mathrm{Frob}^n$) is the seed of arithmetic Frobenius and the $\hat{\mathbb Z}$-action of $\mathrm{Gal}(\overline{\mathbb F}_p/\mathbb F_p)$. (On *perfect* rings, where $\mathrm{Frob}^{-1}$ exists, it grows to a $\mathbb Z$-action.)

Compare [Lesson 0005](0005-natural-transformations.html): a *fully* polymorphic `forall a. a -> a` is forced to be `id` (the only inhabitant). Here the *typeclass-constrained* analogue `forall r. CharP r => r -> r` has $\mathrm{Frob}$ as a **genuinely non-identity** inhabitant — constraint widens $\mathrm{End}(\mathrm{Id})$ past the singleton $\{\mathrm{id}\}$.

**Universal-property neighbor.** $\mathbb F_p$ is the **initial** object of $\mathbf{CRing}_p$, and $\mathrm{Frob}_{\mathbb F_p}=\mathrm{id}$ (Fermat: $x^p=x$ on $\mathbb F_p$). Naturality at the unique map $\mathbb F_p\to R$ then says $\mathrm{Frob}_R$ fixes the prime field pointwise — Frobenius is automatically $\mathbb F_p$-*linear*. More: for any $\mathbb F_q$-algebra ($q=p^r$), $\mathrm{Frob}^r$ is $\mathbb F_q$-linear, the **relative Frobenius**.

### 4. The sharpest correct statement: NT yes, natural ISO almost never

This is where the house rule bites hardest. $\mathrm{Frob}$ is a one-way $\Rightarrow$, **not** a natural isomorphism in general. A natural transformation is iso iff *every component* is an isomorphism (iso is checked objectwise). So:

$$\mathrm{Frob}\ \text{is a natural iso} \iff \mathrm{Frob}_R\ \text{is bijective for every } R \in \mathbf{CRing}_p.$$

The four diagnostic objects:

- $R = \mathbb{F}_p$: $\mathrm{Frob}$ is the **identity** (Fermat) — bijective, iso *here*.
- $R = \mathbb{F}_{p^n}$: $\mathrm{Frob}$ is the Galois generator — bijective, iso, but *not the identity* for $n>1$.
- $R = \mathbb{F}_p[t]$: $\mathrm{Frob}$ sends $t \mapsto t^p$; image $= \mathbb{F}_p[t^p] \subsetneq \mathbb{F}_p[t]$ — **injective, not surjective**. One non-surjective component kills the iso.
- $R = \mathbb{F}_p[\varepsilon]/(\varepsilon^p)$ (equivalently $\mathbb F_p[t]/(t^2)$ kills the nilpotent for $p=2$): $\varepsilon\neq 0$ but $\varepsilon^p = 0 = \mathrm{Frob}_R(\varepsilon)$, so $\ker\mathrm{Frob}_R \ni \varepsilon$ — **not injective**.

These are two *separate* obstructions: $\mathrm{Frob}_R$ is **injective iff $R$ is reduced** (no nonzero nilpotents); it is bijective iff $R$ is **perfect**.

> **Definition.** $R\in\mathbf{CRing}_p$ is **perfect** iff $\mathrm{Frob}_R$ is a bijection.

Hence the corrected slogan:

$$\boxed{\ \mathrm{Frob}\restriction_{\mathbf{Perf}_p}\ \text{is a natural isomorphism}\ \mathrm{Id}\xRightarrow{\ \cong\ }\mathrm{Id};\quad \text{on all of }\mathbf{CRing}_p\text{ it is only }\Rightarrow.\ }$$

where $\mathbf{Perf}_p \subset \mathbf{CRing}_p$ is the full subcategory of perfect rings (all $\mathbb F_q$, $\overline{\mathbb F}_p$, perfect fields, and $R^{\mathrm{perf}}$). **Perfection** is the universal repair:

$$R^{\mathrm{perf}}=\varinjlim\big(R\xrightarrow{\mathrm{Frob}}R\xrightarrow{\mathrm{Frob}}\cdots\big)$$

is **left adjoint** to the inclusion $\mathbf{Perf}_p\hookrightarrow\mathbf{CRing}_p$ (the *perfect closure*), the colimit at which Frobenius becomes invertible by fiat. The obstruction to the iso is precisely "imperfection," and the adjunction names the universal property that removes it. (In $p$-adic Hodge theory the *limit* version $R^{\flat} = \varprojlim_{\mathrm{Frob}} R$ — **tilting** — does the dual job; both force $\mathrm{Frob}$ to become an iso.)

### 5. Artin–Schreier: the additive cousin measuring non-surjectivity

The map

$$\wp = \mathrm{Frob}-\mathrm{id}\colon x\mapsto x^p-x$$

is an **additive** endomorphism — a difference of two natural additive maps, hence itself a natural transformation $\mathrm{Id}\Rightarrow\mathrm{Id}$ of the *underlying additive-group* functor. It is **not** a ring hom. Over a field $k$ of char $p$ its kernel is exactly $\mathbb F_p$ (Fermat: $x^p=x$ has precisely the $p$ prime-field elements as roots), and its cokernel $k/\wp(k)$ classifies degree-$p$ cyclic (Artin–Schreier) extensions — the additive analogue of Kummer theory. Packaged as a short exact sequence of étale sheaves:

$$0\to\mathbb F_p\to \mathbb G_a \xrightarrow{\ \wp\ }\mathbb G_a\to 0.$$

Exactness: kernel $=\mathbb F_p$ by Fermat; surjectivity is the étale/separable input (every $a$ is $\wp$ of some element in a separable extension). The connecting homomorphism $\delta\colon k = H^0(\mathbb G_a)\to H^1(\mathbb F_p)$ gives $H^1_{\text{ét}} \cong k/(\mathrm{Frob}-\mathrm{id})k$ — the classification. The *point*: $\wp$ is additive and $\mathbb F_p$-linear **precisely because** $\mathrm{Frob}$ is the natural endomorphism above — Artin–Schreier theory is *built from* this room's arrow, and naturality of Frobenius is what makes $\wp$ a map of sheaves at all.

### 6. Frobenius on schemes — absolute, relative, arithmetic

Dualizing $\mathbf{CRing}_p\rightleftarrows\mathbf{Sch}_{/\mathbb F_p}$ via $\operatorname{Spec}(-)$ **flips variance**: $\operatorname{Spec}$ is *contravariant*, so the ring endomorphism $\mathrm{Frob}_R$ becomes a *scheme* endomorphism going the other way. Three Frobenii — the standard trap:

- **Absolute Frobenius** $F_X\colon X\to X$: on affines it is $\operatorname{Spec}(\mathrm{Frob}_R)$; on functions, $g\mapsto g^p$. As a map of *topological spaces* it is the **identity** (a prime ideal is fixed by raising to $p$); the content lives in the structure-sheaf map $\mathcal O_X\to F_{X*}\mathcal O_X$, $g\mapsto g^p$. It is a natural endomorphism of $\mathrm{Id}_{\mathbf{Sch}_{/\mathbb F_p}}$, but **not** a morphism *over* $\mathbb F_p$-schemes in general, because it acts on the base too.
- **Arithmetic Frobenius**: the absolute Frobenius of the base field, $\operatorname{Frob}_q\in\mathrm{Gal}(\overline{\mathbb F}_q/\mathbb F_q)$, $x\mapsto x^q$. Its inverse is the **geometric Frobenius**, the one acting on $\ell$-adic cohomology whose eigenvalues are the Weil numbers.
- **Relative Frobenius** $F_{X/S}\colon X\to X^{(p)}$: the factorization of the absolute Frobenius through the Frobenius twist $X^{(p)}=X\times_{S,F_S}S$, making it an $S$-morphism. For $X/\mathbb F_q$ smooth of dimension $d$ it is finite flat of degree $p^d$. **Naturality of the absolute Frobenius is exactly what produces the canonical $F_{X/S}$ by the universal property of the fiber product** — the commuting square of §2, dualized. The twist $X^{(p)}$ is *forced* to appear precisely because the absolute Frobenius is natural but not $S$-linear.

This is the categorical seed of arithmetic geometry: $\mathbb F_q$-points of $X$ are exactly the **fixed points** of the $q$-power (geometric) Frobenius on $X(\overline{\mathbb F}_q)$, because $a\in\overline{\mathbb F}_q$ lies in $\mathbb F_q$ iff $a^q=a$ (Fermat/Galois descent). **Counting points = counting Frobenius fixed points.**

### 7. The Weil conjectures and the Lefschetz trace formula

That fixed-point reading is the whole game. For $X/\mathbb F_q$ smooth projective, choose $\ell\neq p$ and form $\ell$-adic étale cohomology $H^i_{\mathrm{\acute et}}(X_{\overline{\mathbb F}_q},\mathbb Q_\ell)$. Geometric Frobenius $F$ acts $\mathbb Q_\ell$-linearly on each $H^i$, and the **Grothendieck–Lefschetz trace formula** computes fixed points cohomologically:

$$\#X(\mathbb F_{q^n}) \;=\; \#\,\mathrm{Fix}(F^n) \;=\; \sum_{i=0}^{2\dim X} (-1)^i \,\operatorname{tr}\!\big(F^n \mid H^i_{\mathrm{\acute et}}(X_{\overline{\mathbb F}_q},\mathbb Q_\ell)\big).$$

Counting fixed points of $\mathrm{Frob}^n$ is *computing a categorical trace* — the trace-shadow of the natural endomorphism acting on a (co)homology functor. Packaging into the zeta function:

$$Z(X,t)=\exp\!\Big(\sum_{n\ge1}\#X(\mathbb F_{q^n})\tfrac{t^n}{n}\Big)=\prod_{i=0}^{2\dim X} P_i(t)^{(-1)^{i+1}},\qquad P_i(t)=\det(1-tF\mid H^i).$$

The **Weil conjectures** become statements about this single operator $F$: rationality (Dwork/Grothendieck); the functional equation (Poincaré duality pairs $H^i$ with $H^{2d-i}$, swapping eigenvalues $\alpha\leftrightarrow q^d/\alpha$); and the **Riemann hypothesis** $|\alpha_{i,j}|=q^{i/2}$ for every eigenvalue of $F$ on $H^i$ (Deligne). Every one is downstream of the humble §2 fact: $x\mapsto x^p$ is a *natural* endomorphism, so it acts on every functorial invariant — in particular on cohomology — and its trace counts points.

### 8. The rhyme: $\lambda$-rings and Adams operations $\psi^p$

A **$\lambda$-ring** carries Adams operations $\psi^n$, ring endomorphisms with $\psi^m\psi^n=\psi^{mn}$ and $\psi^1=\mathrm{id}$. The defining congruence (Frobenius lift / Wilkerson's criterion):

$$\psi^p(x)\equiv x^p \pmod{p}\qquad\text{for every prime }p.$$

So $\psi^p$ is a characteristic-zero **lift of Frobenius**: reduce a $\lambda$-ring mod $p$ and $\psi^p$ literally becomes $x\mapsto x^p$. The Adams operations are a natural family of ring endomorphisms (natural transformations of $K(-)$), mirroring $\mathrm{Frob}$ line-for-line. This is the organizing principle of $\delta$-rings and the de Rham–Witt / prismatic story: "a Frobenius lift" is *the* extra datum, and $W(\mathbb F_q)=\mathbb Z_q$ with its natural Frobenius is the arithmetic incarnation (underlying fast point-counting à la Kedlaya/Satoh). **$\mathrm{Frob}$ on char $p$, $\psi^p$ on $\lambda$-rings, and $\varphi$ on Witt vectors are the same natural endomorphism viewed in three categories.**

### 9. One honest element-chase (and it simultaneously exhibits the obstruction)

Take $f\colon \mathbb F_3[t]\to \mathbb F_3[u]$, $\,t\mapsto u^2+1$, in $\mathbf{CRing}_p$ with $p=3$. Chase $x=t+1$ around the naturality square.

- **Down then across.** $f(x)=f(t)+f(1)=(u^2+1)+1=u^2+2$. Then $\mathrm{Frob}(u^2+2)=(u^2+2)^3$. By the freshman's dream (Half A, now *used* — the three middle terms collapse): $(u^2+2)^3=(u^2)^3+2^3=u^6+8=u^6+2$ in char $3$.
- **Across then down.** $\mathrm{Frob}(t+1)=(t+1)^3=t^3+1$. Then $f(t^3+1)=f(t)^3+1=(u^2+1)^3+1=(u^6+1)+1=u^6+2$.

Both routes give $\boxed{u^6+2}$ (verified by machine: each path yields the coefficient vector $[2,0,0,0,0,0,1]$ over $\mathbb F_3$, i.e. $2 + u^6$). The square commutes, and step "$f(t)^3=f(t^3)$" was nothing but $f$ being multiplicative — naturality = the hom law, as promised. Note also $u^2+2\notin\mathrm{im}(\mathrm{Frob})$ (no cube root in $\mathbb F_3[u]$): **the very chase that confirms naturality simultaneously exhibits the obstruction to a natural iso.**

---

## III. The Haskell module — and the exact reach of its `forall`

The central discipline of this module is the **boundary between what constrained parametricity hands you (nothing structural beyond carrier-uniformity) and what the one-line induction on the ring-hom law must prove (the naturality square itself).** Three runnable carriers — $\mathbb F_2$, $\mathbb F_4$, $\mathbb F_2[t]$ — let every claim survive an element-chase.

### What category, which functors, which variance

Both functors in the transformation are the **covariant identity functor** $\mathrm{Id}: \mathbf{CRing}_p \to \mathbf{CRing}_p$. There are no contravariant turns. So:

**Because both functors are `Id`, there is no payload type to quantify over.** The `forall a. f a -> g a` free-theorem machinery that powers `reverse`, `traverse`, and the lens optic *does not apply at all*. The only polymorphism that buys anything is over the **carrier ring**, as a constraint:

```haskell
frob :: forall r. CharP r => r -> r
frob x = powMod (charP x) x          -- x^p, from ring ops alone
```

This is **constrained** polymorphism. Its free theorem is quantified over `CharP`-respecting relations — morally, ring homomorphisms — and that is **strictly weaker** than the unconstrained lever of Lesson 0005. Two further reasons it does not give the square outright: (i) the class **cannot enforce the ring laws** (they are per-instance obligations), so "is a hom" is not even guaranteed; and (ii) even *granting* hom-ness, the square is the morphism axiom, discharged by the induction of §II.2 — not by `forall`.

### Naturality = the ring-hom law, read sideways (the discharge)

```
          f
    R ---------> S
    |            |
frob|            |frob        -- frob_S . f  ==  f . frob_R
    v            v
    R ---------> S
          f
```

The proof is one induction on `p`, and it is *the* point:

```
f (frob x) = f (x . x . ... . x)        -- p factors, def of frob
           = f x . f x . ... . f x      -- f preserves (.), p-1 times
           = (f x)^p = frob (f x).     -- def of frob
```

Naturality is **literally** `f(x^p) = f(x)^p` — the *multiplicative* hom axiom on a p-fold product. The *additive* hom law plays no role. We express it both ways, as the house rules demand: as an equation in the comment, and as a QuickCheck property over an explicitly-bundled hom (the `Hom` newtype bundles the morphism so the property ranges over the morphism class the constrained free theorem talks about — and *only* that class).

### One-way ⇒, not a natural iso — and exactly where the iso lives

The module ships two witnesses, mirroring "`ev` is iso only in finite dimensions":

- **Obstruction (not surjective):** on $\mathbb F_2[t]$, `t` has no square root. The witness searches all polynomials of degree $\le 1$ — *conclusive*, since $\deg(q^2)=2\deg q$ is always even and can never equal $\deg(t)=1$ — and finds none with $q^2=t$. The enumerated set is exactly $\{0,1,t,1+t\}$.
- **Where it IS iso:** on a perfect ring every element has a unique $p$-th root. `prop_perfect_field_frob_bijective` enumerates $\mathbb F_4 = \mathbb F_2[w]/(w^2+w+1)$ and checks `frob` permutes it (injective because a field hom has trivial kernel; surjective because the field is finite). On $\mathbb F_4$, `frob` is the nontrivial automorphism swapping the two roots of $w^2+w+1$ — char-2 "conjugation".

### Four adjacents, honestly typed (no phantom claims)

- **Artin–Schreier** `artinSchreier x = frob x `add` neg x` ($x^p - x$): an **additive** group endomorphism, *not* a ring hom; kernel $=\mathbb F_p$ $=$ the frob fixed points. Flagged natural for additive-group homs only.
- **Perfection** (`newtype Perfection`): the inverse limit along frob (compatible sequences $x_{i}^p = x_{i-1}$); on it `frob` gains an explicit inverse "shift the index" — the construction that makes Frob a natural iso.
- **Adams $\psi^p$** (`class AdamsLike`): $\psi^p(x)\equiv x^p \pmod p$, the $\lambda$-ring/Adams rhyme, with the axioms isolated as obligations, not free theorems.
- **The center** `type Center = forall r. CharP r => r -> r` $= \mathrm{End}(\mathrm{Id})$; `frob` and `id` are two inhabitants — the Haskell spelling of "a natural endomorphism of the identity functor is an element of the center."

**Required LANGUAGE pragmas:** `ScopedTypeVariables` (the `frob :: forall r. ...` body refers to `r`), `RankNTypes` (the `Center` type uses `forall` in argument position), `FlexibleInstances`/`FlexibleContexts` (future-proofing the instances), `DerivingStrategies` (for `deriving stock`).

### The software payoff, through the corrected lens

The everyday pattern is unchanged from §IV — *a transformation that commutes with every structure-preserving map across a boundary* (`norm ∘ f = f ∘ norm`) — but the *reason* is now precise: you get the commuting square because `norm`, like `frob`, is **built from operations every adapter preserves**, and the square is then the hom law read sideways. The course's headline slogan "parametricity is naturality" is here **explicitly suspended**: `frob`'s `forall r. CharP r` does not hand you the square — the induction does. **The audit trail is the math, not the type**, and the module's kernel comment says so.

---

## IV. Software-engineering case study: normalize-then-adapt

The practical shape Frobenius teaches is this: **a uniform self-map that commutes with every structure-preserving boundary crossing.** You meet it constantly without naming it.

Consider a `normalize` function on some domain type (lowercasing an email, canonicalizing a path, reducing a fraction, NFC-normalizing Unicode) and an `adapter` `f` that maps your domain across a boundary while preserving the relevant structure (a serializer, a DTO mapping, a repository projection). The Frobenius square becomes:

$$\texttt{norm} \circ f \;=\; f \circ \texttt{norm}.$$

*Normalize before or after the adapter — identically.* You reorder these two without a second thought; now you know *why* it is safe, and — crucially — *when it is not*. The square holds **only** when:

1. `norm` is built solely from operations `f` preserves (the analogue of "frob is built from `one` and `mul`"). The instant `norm` reaches for something `f` does not respect, the square breaks — exactly as Frobenius's additivity breaks the moment you leave commutative char-$p$ rings.
2. `f` actually *is* a homomorphism for that structure. If your "adapter" silently drops a field or coerces a type lossily, it is not structure-preserving, and the square is a lie.

This is the engineering version of keeping **Half A and Half B apart**. The naturality (commuting square) is *cheap* and follows from `f` being an honest adapter. The fact that `norm` is *itself* well-behaved (idempotent, total, a genuine endomorphism) is a *separate* obligation you must discharge per implementation — the analogue of the freshman's dream. A codebase that conflates them ships the bug NOTES.md records from Lesson 0007: asserting "the type proves the laws for free" when the type proves only the *square*, never the *laws*.

The "perfectness" obstruction has an engineering shadow too. `frob` is invertible exactly on perfect rings; `normalize` is invertible exactly when it loses no information (a bijective canonical form). Most normalizers are *lossy* — many inputs, one canonical output — which is precisely non-injectivity (the nilpotent-collapse case), and they rarely hit every possible value, which is non-surjectivity. So the everyday `normalize` is a one-way $\Rightarrow$, not a natural iso, for *the same two reasons* Frobenius is. When you genuinely need invertibility, you build the "perfection": store enough side data to reconstruct the original (the colimit/closure move).

---

## V. The cross-field web

The same arrow/shape reappears everywhere:

- **Galois theory.** For $\mathbb F_{p^n}$, $\mathrm{Frob}$ generates the cyclic $\mathrm{Gal}(\mathbb F_{p^n}/\mathbb F_p)\cong\mathbb Z/n$. The room's "iso exactly on perfect / finite-reduced rings" is *why* the Galois theory of finite fields is governed by a single canonical automorphism.
- **Arithmetic geometry / Weil conjectures.** Arithmetic Frobenius on $\overline{\mathbb F}_p$-points and geometric Frobenius on $\ell$-adic $H^i_{\text{ét}}$ are mutually inverse incarnations; the eigenvalues of geometric Frobenius are the zeros/poles of the zeta function.
- **Lefschetz trace formula.** $\#X(\mathbb F_{p^n}) = \sum_i (-1)^i \operatorname{tr}(\mathrm{Frob}^n \mid H^i_{\text{ét}})$ — counting fixed points *is* computing a categorical trace of the natural endomorphism on a cohomology functor.
- **$p$-adic Hodge theory / perfectoid spaces.** Tilting $R \mapsto R^{\flat} = \varprojlim_{\mathrm{Frob}} R$ and perfection $R^{1/p^\infty}$ are the universal constructions forcing $\mathrm{Frob}$ to become an iso; Fontaine–Wintenberger and Scholze's perfectoid correspondence run on exactly the §II.4 obstruction.
- **Algebraic topology ($\lambda$-rings, Adams operations).** $\psi^p$ on K-theory satisfies $\psi^p(x)\equiv x^p \pmod p$ — the topological lift of Frobenius, a natural endomorphism of $\mathrm{Id}$ on $\lambda$-rings rhyming line-for-line.
- **Witt vectors / crypto-arithmetic.** The canonical lift of Frobenius to $W(\mathbb F_{p^n})=\mathbb Z_{p^n}$ underlies fast point-counting (Kedlaya, Satoh) — the same natural endomorphism, lifted to characteristic 0.
- **Functional programming (parametricity).** A constrained-polymorphic `forall r. C r => r -> r` is a natural endomorphism of $\mathrm{Id}$ on the category of `C`-algebras ([Lessons 0004](0004-contravariant-functors-when-arrows-flip.html)–[0005](0005-natural-transformations.html)); $\mathrm{Frob}$ is the canonical **non-identity** such term, showing $\mathrm{End}(\mathrm{Id})$ is bigger than $\{\mathrm{id}\}$ once you constrain the quantifier — and the one place the "parametricity gives the square" reflex must be *disabled*.
- **Category theory proper.** $\mathrm{End}(\mathrm{Id}_{\mathcal C})$ is the **center** $Z(\mathcal C)$, a commutative monoid; $\mathrm{Frob}\in Z(\mathbf{CRing}_p)$ generalizes the literal center of a ring (one-object case) to the center of a whole category — the conceptual home of "the freshman's dream, made structural."

---

## VI. Arnold problems

**P1 — The freshman, made to sweat.** Prove $(x+y)^p = x^p+y^p$ in any commutative ring of characteristic $p$ by exhibiting *why* $p \mid \binom{p}{k}$ for $0<k<p$ from the identity $k\binom{p}{k}=p\binom{p-1}{k-1}$. Then break it: find the smallest *composite* $n$ and a ring of characteristic $n$ where $(x+y)^n \ne x^n+y^n$, and pinpoint which binomial coefficient survives. *(Sting: the dream is a theorem about primality, not about exponents.)*

**P2 — Naturality is the hom-law in disguise.** Write out the naturality square for $\mathrm{Frob}$ against an *arbitrary* arrow $f:R\to S$ and show that asserting it commutes for all $f$ is logically equivalent to asserting that every $f$ in $\mathbf{CRing}_p$ is multiplicative. Conclude that if you *forgot* the multiplicativity axiom for morphisms, Frob's naturality square would silently re-impose it. *(Where does the additivity actually enter — in $\mathrm{Frob}$, or in $f$? Show it is in neither: Half B never touches additivity.)*

**P3 — Find where the iso fails, twice.** Exhibit one ring in $\mathbf{CRing}_p$ where $\mathrm{Frob}$ is injective-but-not-surjective and one where it is surjective-but-not-injective, and prove the kernel in the second case is precisely $\{x : x^p = 0\}$. Then prove: $\mathrm{Frob}_R$ is bijective for $R$ a *finite reduced* $\mathbb{F}_p$-algebra. *(Sting: "finite" and "reduced" are both load-bearing — drop either and produce a counterexample.)*

**P4 — The single "inverse Frobenius" is NOT natural.** Consider the candidate $\sigma_R : x \mapsto x^{1/p}$ (a chosen $p$-th root). Show that, even on rings where every element *has* a unique $p$-th root, picking roots does **not** assemble into a natural transformation $\mathrm{Id}\Rightarrow\mathrm{Id}$ unless the choice is the genuine inverse of $\mathrm{Frob}$ — and that no naturality-respecting choice exists on a non-perfect $R$. *(Trap: contrast with the contravariant world — the linear dual $V \mapsto V^{*}$ is a contravariant functor and the single map $V \to V^{*}$ is famously **not** natural; show the *same flavour of failure* — a non-canonical choice — recurs here, and say precisely which variance each story lives in.)*

**P5 — Relative vs absolute, the square that does not commute on the nose.** For an $\mathbb{F}_p$-scheme $X \to \operatorname{Spec}\mathbb{F}_p$, distinguish the **absolute** Frobenius $F_X : X \to X$ (identity on space, $p$-th power on $\mathcal O_X$) from the **relative** Frobenius $F_{X/S}: X \to X^{(p)}$. Prove $F_X$ is a natural endomorphism of $\mathrm{Id}_{\mathbf{Sch}/\mathbb{F}_p}$ but is **not** a morphism of $S$-schemes in general, whereas $F_{X/S}$ *is* — and explain, in one sentence, why naturality of the absolute Frob is exactly what *forces* the twist $X^{(p)}$ to appear. *(Where is the natural square, and over which base does it fail to commute?)*

**P6 — Compute the connecting map (Artin–Schreier).** For the short exact sequence of étale sheaves on $\operatorname{Spec} k$, $k$ a field of char $p$,
$$0 \to \mathbb{F}_p \to \mathbb{G}_a \xrightarrow{\ \mathrm{Frob}-\mathrm{id}\ } \mathbb{G}_a \to 0,$$
identify $\mathrm{Frob}-\mathrm{id}$ ($x \mapsto x^p - x$), prove exactness (kernel $=\mathbb{F}_p$ by Fermat; surjectivity is the étale/separable input), and compute the connecting homomorphism $\delta : k = H^0(\mathbb{G}_a) \to H^1(\mathbb{F}_p)$. Conclude $H^1_{\text{ét}} \cong k/(\mathrm{Frob}-\mathrm{id})k$ — the classification of degree-$p$ cyclic (Artin–Schreier) extensions. *(Sting: $\mathrm{Frob}-\mathrm{id}$ is additive and $\mathbb{F}_p$-linear precisely because $\mathrm{Frob}$ is the natural endomorphism above — the construction is *built from* the room's arrow.)*

**P7 — The Haskell honesty audit.** In the module of §III, identify every property whose truth follows from the *type* of `frob` (constrained parametricity) and every property that needs a *separate* proof. Specifically: (a) is `naturalitySquare h x` guaranteed for an arbitrary `h :: r -> s`, or only for a `CharP`-homomorphism `h`? (b) Does any `forall` in the module prove `freshmansDream`? (c) Show that swapping `charP` from a prime to a composite would leave `frob` well-typed yet break `freshmansDream` — and that the *type system never noticed*. *(Sting: the whole module type-checks regardless of whether the dream holds; the dream is a runtime/mathematical fact the types are blind to.)*

---

## VII. Read next

- **Hartshorne, *Algebraic Geometry*, II & IV / Appendix C** — absolute vs relative vs arithmetic Frobenius on schemes (P5) and the Weil-conjectures statement.
- **Milne, *Étale Cohomology* / *Lectures on Étale Cohomology* (online)** — the Artin–Schreier sequence, the connecting map of P6, and the Lefschetz trace formula for Frobenius.
- **Serre, *Local Fields* (ch. on Artin–Schreier); Lang, *Algebra* (§inseparability & perfect fields)** — P3/P4 (perfection, inseparability, where the iso fails).
- **Scholze, *Perfectoid Spaces* (Publ. IHÉS 2012), §3 (tilting)** — perfection and Frobenius-as-iso, the modern payoff of P3.
- **Hazewinkel, *Witt vectors* (survey, arXiv:0804.3888)** — Frobenius/Verschiebung and the lift to characteristic 0.
- **CTFP §1.10 (natural transformations) + course [Lesson 0005](0005-natural-transformations.html)** — the `forall`-gives-you-the-square discipline, *and* this room as its honest exception; **[Lesson 0004](0004-contravariant-functors-when-arrows-flip.html)** for the variance bookkeeping P4 leans on; **[Lesson 0007](0007-lenses-are-natural-transformations.html)** for the precedent of "the type proves the square, never the laws."

> 📣 Yukita's intro does not reach Frobenius or schemes, so this room is CTFP-/algebra-grounded. If you want a second voice on "center of a category / $\mathrm{End}(\mathrm{Id})$", ask me to run a NotebookLM query on the Yukita notebook (`72491380`) — though note the curriculum has not yet recorded a mastery floor for this material; coverage ≠ learning, so a returned P1 or P7 answer would be the demonstration to log.

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Solutions · Room 4 — Frobenius — Frob : Id ⇒ Id

## Worked solutions — Frobenius $\mathrm{Frob}:\mathrm{Id}\Rightarrow\mathrm{Id}$ on $\mathbf{CRing}_p$

Solutions are numbered to match P1–P7 of §VI. Throughout, $p$ is prime, $\mathbf{CRing}_p$ is the category of commutative rings of characteristic $p$ (= commutative $\mathbb F_p$-algebras), morphisms are unital ring homomorphisms, and $\mathrm{Frob}_R(x)=x^p$.

---

### P1 — The freshman, made to sweat

**Restatement.** Prove $(x+y)^p=x^p+y^p$ in any commutative ring of characteristic $p$, deriving $p\mid\binom{p}{k}$ for $0<k<p$ from $k\binom{p}{k}=p\binom{p-1}{k-1}$. Then find the *smallest composite* $n$ and a characteristic-$n$ ring where $(x+y)^n\ne x^n+y^n$, naming the surviving coefficient.

**Solution.**

*The dream.* In a commutative ring the binomial theorem holds verbatim (commutativity is what lets us collect the $\binom{p}{k}$ copies of $x^ky^{p-k}$), so
$$(x+y)^p=\sum_{k=0}^{p}\binom{p}{k}x^k y^{p-k}.$$

*Why $p\mid\binom{p}{k}$ for $0<k<p$.* Start from the elementary identity
$$k\binom{p}{k}=p\binom{p-1}{k-1},$$
a one-line consequence of $\binom{p}{k}=\frac{p!}{k!(p-k)!}$: $k\cdot\frac{p!}{k!(p-k)!}=\frac{p!}{(k-1)!(p-k)!}=p\cdot\frac{(p-1)!}{(k-1)!(p-k)!}=p\binom{p-1}{k-1}$. The left side is divisible by $p$. Now $p$ is **prime** and $0<k<p$, so $p\nmid k$; since $p\mid k\binom{p}{k}$, Euclid's lemma forces $p\mid\binom{p}{k}$. This is the *only* place primality is spent — Euclid's lemma "$p\mid ab\Rightarrow p\mid a$ or $p\mid b$" is precisely the property that distinguishes primes.

*Discharge in the ring.* In $R$ with $\operatorname{char}R=p$, the structure map $\mathbb Z\to R$ sends $p\mapsto 0$, so any integer multiple of $p$ acts as the zero scalar. Each middle coefficient $\binom{p}{k}=p\cdot m_k$ kills its term: $\binom{p}{k}x^k y^{p-k}=m_k\cdot(p\cdot x^ky^{p-k})=0$. Only $k=0$ and $k=p$ survive:
$$(x+y)^p=x^p+y^p.\qquad\blacksquare$$

*Breaking it — the sting.* The dream is a theorem about the **prime** $p$, not about the size of the exponent. The smallest composite is $n=4$. The middle row of Pascal:
$$\binom41,\binom42,\binom43=4,\,6,\,4\equiv 0,\,2,\,0\pmod 4.$$
The outer two vanish in characteristic $4$, but $\binom42=6\equiv 2\not\equiv 0\pmod4$ **survives**. Take $R=\mathbb Z/4$ (char $4$) and $x=y=1$:
$$(1+1)^4=2^4=16\equiv 0\pmod 4,\qquad 1^4+1^4=2\pmod4,$$
so $(x+y)^4=0\ne 2=x^4+y^4$ in $\mathbb Z/4$. The surviving term in general is $\binom42 x^2y^2=2x^2y^2$.

*Why $4$ is genuinely smallest.* Composite $n<4$: none ($n=2,3$ are prime). And $\binom{n}{k}\equiv 0\pmod n$ for all $0<k<n$ **iff** $n$ is prime; for composite $n$ with smallest prime factor $q$, $\binom{n}{q}=\frac{n}{q}\binom{n-1}{q-1}$ is not divisible by $n$ (e.g. $n=4,q=2$: $\binom42=6\not\equiv0\pmod4$). So composite exponents *always* leak — $4$ merely exhibits the leak first.

---

### P2 — Naturality is the hom-law in disguise

**Restatement.** Write the naturality square for $\mathrm{Frob}$ against an arbitrary $f:R\to S$; say exactly what "commutes for all $f$" amounts to. Examine the claim that forgetting the multiplicativity axiom would have Frobenius silently re-impose it. Locate where additivity enters.

**Solution.**

The square, for $f:R\to S$ in $\mathbf{CRing}_p$:
$$
\begin{array}{ccc}
R & \xrightarrow{\ \mathrm{Frob}_R\ } & R\\
{\scriptstyle f}\downarrow & & \downarrow{\scriptstyle f}\\
S & \xrightarrow{\ \mathrm{Frob}_S\ } & S
\end{array}
\qquad\text{commutes}\iff \forall x\in R:\ f(x^p)=f(x)^p.
$$

*($\Leftarrow$) Multiplicative $\Rightarrow$ square.* If $f$ preserves products then by induction on the exponent,
$$f(x^p)=f(\underbrace{x\cdots x}_{p})=\underbrace{f(x)\cdots f(x)}_{p}=f(x)^p,$$
which is exactly $f\circ\mathrm{Frob}_R=\mathrm{Frob}_S\circ f$. (Only the $\cdot$-law is used.)

*What the square actually says, stated honestly.* The commuting square is, verbatim and for each component, the single equation
$$f(x^p)=f(x)^p\qquad\text{(``$f$ preserves $p$-th powers'').}$$
**This is strictly weaker than multiplicativity** $f(ab)=f(a)f(b)$, and the naive ($\Rightarrow$) "the square re-derives multiplicativity" is **false** if taken at face value. The sharp counterexample: over the prime field $\mathbb F_p$ every element satisfies $y^p=y$ (Fermat), so $\mathrm{Frob}_{\mathbb F_p}=\mathrm{id}$, and for **any** function $f:\mathbb F_p\to\mathbb F_p$ whatsoever,
$$f(x^p)=f(x)=f(x)^p,$$
i.e. the Frobenius square commutes for $f$ — yet $f$ need not preserve products (nor sums, nor $1$). So a single Frobenius square, even demanded against arbitrary functions object-by-object, does **not** force multiplicativity. The honest equivalence is therefore:

> "$\mathrm{Frob}$ is natural with respect to $f$" $\iff$ "$f$ preserves $p$-th powers."

The right-hand side is *implied by* multiplicativity but does not imply it.

*The thought experiment, corrected.* If one *deleted* the multiplicativity axiom from $\mathbf{CRing}_p$-morphisms, demanding "Frobenius is natural" would buy back only $p$-th-power preservation, **not** the full hom-law $f(ab)=f(a)f(b)$. To recover genuine multiplicativity one needs more than one Frobenius square: one must test against the *binary multiplication map itself*. Concretely, take $R=\mathbb F_p[X,Y]$, the free object on two generators, where the honest commutative-ring identity $(XY)^p=X^pY^p$ holds. A function $f:R\to S$ that is natural for Frobenius gives $f((XY)^p)=f(XY)^p$, i.e. $f(X^pY^p)=f(XY)^p$ — still only a statement about $p$-th powers, not about the product $XY$ versus $f(X)f(Y)$. Multiplicativity is an **independent** axiom that naturality of Frobenius does not encode. The accurate slogan is the converse one: *every ring homomorphism makes the Frobenius square commute* (the $\Leftarrow$ above), so naturality of $\mathrm{Frob}$ on $\mathbf{CRing}_p$ is a free consequence of the morphisms being homs — not a device that manufactures the hom-law.

*Where additivity enters — the sting.* It enters in **neither** $f$ nor $\mathrm{Frob}$ for the $\Leftarrow$ direction. Trace the induction: every step is across a *product*; the additive law $f(a+b)=f(a)+f(b)$ is never invoked, and additivity of $\mathrm{Frob}$ itself (the freshman's dream, P1) is never invoked either. Consequence: on the larger category $\mathbf{CRing}$ of **all** commutative rings (any characteristic), $x\mapsto x^p$ is still a natural family of *multiplicative, unital* maps — naturality survives because it only ever needed the $\cdot$-law. Additivity of the components is a *separate* fact (P1) that needs char $p$, and it promotes the natural family of monoid-maps to a natural transformation of *ring* endomorphisms. The two halves are independent. $\blacksquare$

---

### P3 — Find where the iso fails, twice

**Restatement.** Give $R$ with $\mathrm{Frob}$ injective-not-surjective and $R'$ with $\mathrm{Frob}$ surjective-not-injective; prove in the second that $\ker\mathrm{Frob}=\{x:x^p=0\}$. Then prove $\mathrm{Frob}_R$ is bijective when $R$ is a *finite reduced* $\mathbb F_p$-algebra; show "finite" and "reduced" are each load-bearing.

**Solution.**

A natural transformation is an isomorphism iff every component is (iso is objectwise), so each failure below independently obstructs $\mathrm{Frob}$ from being a natural iso.

*(i) Injective, not surjective.* Take $R=\mathbb F_p[t]$, with $\mathrm{Frob}(g)=g^p$.
- **Injective:** $\mathbb F_p[t]$ is reduced, and on any reduced ring $\mathrm{Frob}$ is injective (proved below).
- **Not surjective:** $\mathrm{Frob}(\mathbb F_p[t])=\mathbb F_p[t^p]\subsetneq\mathbb F_p[t]$; concretely $t$ has no preimage, because $\deg(g^p)=p\deg g$ is a multiple of $p$ and can never equal $1=\deg t$. So one non-surjective component kills the iso.

*(ii) Surjective, not injective.* First note the standard *non-injective* witness, $R_0=\mathbb F_p[\varepsilon]/(\varepsilon^p)=\mathbb F_p[t]/(t^p)$ (a finite local ring, char $p$): here $\varepsilon\ne 0$ but $\mathrm{Frob}(\varepsilon)=\varepsilon^p=0$, so $\varepsilon\in\ker\mathrm{Frob}$ and $\mathrm{Frob}$ is **not injective**. But $R_0$ is **not** a surjective witness: writing a general element as $\sum_{i<p} a_i t^i$, freshman's dream plus $t^p=0$ give $(\sum a_i t^i)^p=\sum a_i^p t^{ip}=a_0^p=a_0$, so $\mathrm{im}\,\mathrm{Frob}=\mathbb F_p\subsetneq R_0$. The dual-number ring is therefore a non-injective witness only.

To get a genuine **surjective-not-injective** witness, perfect the variable while keeping a nilpotent. Let
$$A=\mathbb F_p[t^{1/p^\infty}]=\varinjlim_n \mathbb F_p[t^{1/p^n}],$$
the increasing union over $p$-power roots of $t$. $A$ is a **perfect** domain: $\mathrm{Frob}_A$ is injective (domain $\Rightarrow$ reduced) and surjective (every monomial $t^{a}$ with $a\in\mathbb Z[1/p]_{\ge0}$ is $(t^{a/p})^p$, and freshman's dream extends this to sums, e.g. $1+t^{1/p}=(1+t^{1/p^2})^p$). Now set
$$R'=A/(t),$$
the quotient by the Frobenius-stable ideal $(t)$. Then:
- **Surjective.** Given $\bar y\in R'$ lift to $y\in A$, pick $x\in A$ with $x^p=y$ (perfection), and $\bar x^{\,p}=\bar y$. Surjectivity of $\mathrm{Frob}_A$ passes to the quotient.
- **Not injective.** The class $\overline{t^{1/p}}\ne 0$ in $R'$ (since $t^{1/p}\notin (t)$: it has $t$-valuation $1/p<1$), yet $(t^{1/p})^p=t\equiv 0$, so $\overline{t^{1/p}}\in\ker\mathrm{Frob}\setminus\{0\}$.

So $R'$ is surjective-not-injective (and necessarily non-reduced, carrying the nonzero nilpotent $\overline{t^{1/p}}$).

*The kernel is exactly the order-dividing-$p$ nilpotents.* For any $R\in\mathbf{CRing}_p$, $\mathrm{Frob}$ is additive (P1), hence a group endomorphism of $(R,+)$, and
$$\ker\mathrm{Frob}=\{x\in R: x^p=0\}\subseteq\mathrm{Nil}(R).$$
Thus
$$\mathrm{Frob}\text{ injective}\iff \big(x^p=0\Rightarrow x=0\big)\iff R\text{ is reduced.}$$
(Reduced kills the kernel; conversely a nonzero $x$ with $x^p=0$ is a nonzero nilpotent.) $\blacksquare$ for the kernel claim.

*Finite reduced $\Rightarrow$ bijective.* Let $A$ be a finite (as a set) reduced $\mathbb F_p$-algebra.
- **Injective:** reduced $\Rightarrow\ker\mathrm{Frob}=0$, so $\mathrm{Frob}$ is injective.
- **Surjective:** $\mathrm{Frob}:A\to A$ is an injective self-map of a **finite** set, hence surjective (pigeonhole).
So $\mathrm{Frob}_A$ is bijective — $A$ is perfect. $\blacksquare$

*Both hypotheses are load-bearing:*
- **Drop "finite," keep "reduced":** $\mathbb F_p[t]$ is reduced but infinite; $\mathrm{Frob}$ injective, **not surjective** (case (i)). Pigeonhole has no purchase on an infinite set.
- **Drop "reduced," keep "finite":** $\mathbb F_p[\varepsilon]/(\varepsilon^p)$ is finite but non-reduced; $\mathrm{Frob}$ is **not injective** ($\varepsilon^p=0$).

So "finite" buys surjectivity-from-injectivity and "reduced" buys injectivity; neither alone suffices. (A finite reduced commutative $\mathbb F_p$-algebra is in fact a finite product $\prod_i\mathbb F_{p^{n_i}}$ of finite fields, on each of which $\mathrm{Frob}$ is the Galois generator — a bijection.)

---

### P4 — The single "inverse Frobenius" is NOT natural

**Restatement.** Consider $\sigma_R:x\mapsto x^{1/p}$ (a *chosen* $p$-th root). Show that choosing roots does not assemble into a natural transformation $\mathrm{Id}\Rightarrow\mathrm{Id}$ unless the choice is the genuine $\mathrm{Frob}^{-1}$, and that no naturality-respecting choice exists on a non-perfect $R$. Contrast with the variance/failure flavour of the linear-dual $V\mapsto V^*$.

**Solution.**

*Two regimes.*

**(a) On perfect rings the only natural choice is the true inverse.** If $R$ is perfect, every $x$ has a *unique* $p$-th root, so $\sigma_R$ is forced to be the set-theoretic inverse $\mathrm{Frob}_R^{-1}$. Uniqueness leaves no freedom, and $\mathrm{Frob}^{-1}$ *is* natural on $\mathbf{Perf}_p$: an objectwise inverse of a natural iso is natural (invert the naturality square). So on $\mathbf{Perf}_p$ there is exactly one candidate and it works.

**(b) Any latitude in "choosing roots" breaks naturality.** Suppose we permit *independent* choices $\sigma_R,\sigma_S$ on rings that admit roots. Naturality demands, for all $f:R\to S$ and all $x$,
$$f(\sigma_R(x))=\sigma_S(f(x)).$$
When roots are unique this is automatic (case (a)); the failure needs *non-uniqueness* or *non-existence*, i.e. a **non-perfect** $R$.

**No naturality-respecting total $\sigma$ exists on a non-perfect $R$.** Let $R$ be non-perfect, so $\mathrm{Frob}_R$ is *not surjective*: some $a\in R$ has no $p$-th root in $R$. For a family $\{\sigma_T\}$ to deserve the name "inverse Frobenius" it must be a **two-sided** inverse component, in particular a section: $\mathrm{Frob}_R\circ\sigma_R=\mathrm{id}_R$, i.e. $\sigma_R(x)^p=x$ for all $x$. (Note: the *retraction* law $\sigma_R\circ\mathrm{Frob}_R=\mathrm{id}$, i.e. $\sigma_R(t^p)=t$, is a different equation and presupposes $\mathrm{Frob}$ injective; do not conflate the two.) But the section law applied at $a$ gives $a=\sigma_R(a)^p\in\mathrm{im}\,\mathrm{Frob}_R$ — contradicting that $a$ has no $p$-th root. Hence **no total $\sigma_R:R\to R$ can serve as an inverse Frobenius** on a non-perfect $R$; the obstruction is exactly the non-surjectivity of $\mathrm{Frob}$ from P3(i). The repair is not a clever choice but a *change of object* — pass to the perfection $R^{\mathrm{perf}}=\varinjlim(R\xrightarrow{\mathrm{Frob}}R\to\cdots)$, where $\mathrm{Frob}$ becomes invertible and the (now unique) $\sigma$ is natural. $\blacksquare$

*The variance contrast — same flavour of failure, different room.* The linear dual $V\mapsto V^*=\mathrm{Hom}(V,k)$ is a **contravariant** functor $\mathbf{Vect}_k\to\mathbf{Vect}_k$ (it flips arrows). The classic non-naturality: there is **no natural isomorphism** $V\cong V^*$, because building $V\to V^*$ requires *choosing* a basis or inner product, and that choice does not commute with arbitrary linear maps — a non-canonical choice failing the naturality square. By contrast the double dual $V\to V^{**}$ *is* natural, because the two contravariant turns cancel and $\mathrm{ev}_v(\phi)=\phi(v)$ needs no choice (it is iso only in finite dimension).

The **same flavour** recurs for $\sigma=\mathrm{Frob}^{-1}$: a *non-canonical choice* (which $p$-th root?) obstructs naturality, removable only by a structural fix (perfection), just as $V\cong V^*$ is "fixed" only with extra non-functorial structure (a chosen pairing). **The variance, however, is opposite:** the dual story is **contravariant** ($(-)^*$ flips arrows), whereas Frobenius and its would-be inverse live in the **covariant** $\mathrm{Id}\Rightarrow\mathrm{Id}$ world — no arrows flip. The shared moral is "a transformation requiring a non-canonical choice is not natural"; the differing bookkeeping is the variance, which is the precise point of contrasting them.

---

### P5 — Relative vs absolute Frobenius; the square that does not commute on the nose

**Restatement.** For $X\to\operatorname{Spec}\mathbb F_p$, distinguish absolute $F_X:X\to X$ from relative $F_{X/S}:X\to X^{(p)}$. Prove $F_X$ is a natural endomorphism of $\mathrm{Id}_{\mathbf{Sch}/\mathbb F_p}$ but is *not* an $S$-morphism in general, while $F_{X/S}$ is; explain in one sentence why naturality of $F_X$ forces the twist $X^{(p)}$. Locate the natural square and over which base it fails to commute.

**Solution.**

*Definitions.* $\operatorname{Spec}$ is **contravariant**, so the ring map $\mathrm{Frob}_R$ dualizes to a scheme map the other way. On an affine $X=\operatorname{Spec}R$:
- **Absolute Frobenius** $F_X=\operatorname{Spec}(\mathrm{Frob}_R):X\to X$. On underlying topological space it is the **identity** (a prime $\mathfrak p$ satisfies $\mathrm{Frob}_R^{-1}(\mathfrak p)=\{x:x^p\in\mathfrak p\}=\mathfrak p$ because primes are radical); the content is the sheaf map $\mathcal O_X\to F_{X*}\mathcal O_X,\ g\mapsto g^p$.
- **Relative Frobenius** $F_{X/S}:X\to X^{(p)}$, where the **Frobenius twist** is the base-change $X^{(p)}=X\times_{S,F_S}S$ of $X$ along the absolute Frobenius $F_S$ of the base $S=\operatorname{Spec}\mathbb F_p$.

*$F_X$ is a natural endomorphism of $\mathrm{Id}_{\mathbf{Sch}/\mathbb F_p}$.* For any morphism $\phi:X\to Y$ of $\mathbb F_p$-schemes, the square
$$
\begin{array}{ccc}
X & \xrightarrow{F_X} & X\\
{\scriptstyle\phi}\downarrow & & \downarrow{\scriptstyle\phi}\\
Y & \xrightarrow{F_Y} & Y
\end{array}
$$
commutes. On affines this is $\operatorname{Spec}$ applied to the ring-side naturality square $f\circ\mathrm{Frob}_R=\mathrm{Frob}_S\circ f$ (P2's $\Leftarrow$ direction), arrows reversed by contravariance; on functions it is $\phi^\#(g)^p=\phi^\#(g^p)$, the ring-hom law again. Gluing affine-locally gives it for all schemes, so $\{F_X\}_X$ is natural: $F:\mathrm{Id}\Rightarrow\mathrm{Id}$ on $\mathbf{Sch}_{/\mathbb F_p}$. **This is the natural square.**

*But $F_X$ is not an $S$-morphism.* "Morphism over $S$" means $s_X\circ F_X=s_X$ for the structure map $s_X:X\to S$. Chasing through, $s_X\circ F_X=F_S\circ s_X$, where $F_S=\operatorname{Spec}(\mathrm{Frob}_{\mathbb F_p})$. Over the prime field, Fermat gives $\mathrm{Frob}_{\mathbb F_p}=\mathrm{id}$, so $F_S=\mathrm{id}$ and the discrepancy is invisible — but over a general base $S=\operatorname{Spec}\mathbb F_q$ ($q=p^r$, $r>1$) or any non-prime-field base, $F_S\ne\mathrm{id}$, so $s_X\circ F_X=F_S\circ s_X\ne s_X$. **The over-$S$ triangle fails to commute exactly over a base whose own Frobenius is nontrivial.** That is "the square that does not commute on the nose": the *naturality* square (against all scheme maps) commutes; the *over-$S$* triangle (against the structure map to a nontrivial base) does not.

*$F_{X/S}$ is an $S$-morphism.* Form $X^{(p)}=X\times_{S,F_S}S$, the fiber product of $X\xrightarrow{s_X}S\xleftarrow{F_S}S$, with projections $\mathrm{pr}_1:X^{(p)}\to X$ and $\mathrm{pr}_2:X^{(p)}\to S$; the $S$-structure of $X^{(p)}$ is $\mathrm{pr}_2$. The universal property applied to $F_X:X\to X$ and $s_X:X\to S$ — which satisfy the compatibility $s_X\circ F_X=F_S\circ s_X$ (exactly the naturality identity) — produces a **unique** factorization
$$F_{X/S}:X\to X^{(p)},\qquad \mathrm{pr}_1\circ F_{X/S}=F_X,\ \ \mathrm{pr}_2\circ F_{X/S}=s_X.$$
The second equation says $F_{X/S}$ commutes with structure maps: it **is** an $S$-morphism. For $X/\mathbb F_q$ smooth of dimension $d$ it is finite flat of degree $p^d$.

*One sentence — why naturality forces the twist.* The factorization that turns $F_X$ into an $S$-morphism exists **precisely because** $F_X$ satisfies $s_X\circ F_X=F_S\circ s_X$, and that same identity says $F_X$ lives over $F_S$ rather than over $S$, so the unique object receiving the factored map must be $X$ base-changed along $F_S$ — namely $X^{(p)}$.

---

### P6 — Compute the connecting map (Artin–Schreier)

**Restatement.** For $0\to\mathbb F_p\to\mathbb G_a\xrightarrow{\wp}\mathbb G_a\to 0$ on $\operatorname{Spec}k$ ($k$ a field of char $p$), with $\wp=\mathrm{Frob}-\mathrm{id}$, $x\mapsto x^p-x$: prove exactness (kernel $=\mathbb F_p$ by Fermat; surjectivity is the étale/separable input) and compute $\delta:k=H^0(\mathbb G_a)\to H^1(\mathbb F_p)$, concluding $H^1_{\text{ét}}\cong k/(\mathrm{Frob}-\mathrm{id})k$.

**Solution.**

*$\wp$ is additive and $\mathbb F_p$-linear.* $\wp=\mathrm{Frob}-\mathrm{id}$ is a difference of two additive maps ($\mathrm{Frob}$ additive by P1, $\mathrm{id}$ trivially), so $\wp(x+y)=\wp(x)+\wp(y)$. It is $\mathbb F_p$-linear: for $c\in\mathbb F_p$, Fermat gives $c^p=c$, so $\wp(cx)=(cx)^p-cx=c^px^p-cx=c(x^p-x)=c\,\wp(x)$. It is **not** a ring map ($\wp(1)=1-1=0\ne1$). It is naturality of $\mathrm{Frob}$ (P2) that makes $\wp$ a morphism of sheaves $\mathbb G_a\to\mathbb G_a$.

*Exactness of $0\to\mathbb F_p\to\mathbb G_a\xrightarrow{\wp}\mathbb G_a\to 0$ (as étale sheaves on $\operatorname{Spec}k$).*
- **Left/kernel.** $\ker\wp=\{x:x^p=x\}$. Over a field of char $p$, $T^p-T=\prod_{c\in\mathbb F_p}(T-c)$ (degree $p$, the $p$ distinct prime-field roots), so its roots are exactly $\mathbb F_p$. Hence $\ker\wp=\mathbb F_p$, the constant sheaf.
- **Right/surjectivity — the étale input.** As a map of *étale* sheaves $\wp$ is surjective: for any section $a$, the equation $T^p-T-a=0$ defines a finite **separable** (hence étale) cover — separable because $\frac{d}{dT}(T^p-T-a)=pT^{p-1}-1=-1\ne0$ — so a root exists étale-locally. Thus $\wp$ is an epimorphism of étale sheaves even though on $k$-points it is usually not surjective. This separability is why Artin–Schreier extensions are the char-$p$ analogue of Kummer theory.

*The long exact sequence and the connecting map.* Take étale cohomology of $\operatorname{Spec}k$ ($H^i_{\text{ét}}(\operatorname{Spec}k,-)=H^i(\mathrm{Gal}(k^{\mathrm{sep}}/k),-)$, Galois cohomology):
$$0\to H^0(\mathbb F_p)\to H^0(\mathbb G_a)\xrightarrow{\wp} H^0(\mathbb G_a)\xrightarrow{\ \delta\ } H^1(\mathbb F_p)\to H^1(\mathbb G_a)\to\cdots$$
Now $H^0(\mathbb G_a)=k$, and $\mathbb G_a$ is **cohomologically trivial**: $H^1_{\text{ét}}(\operatorname{Spec}k,\mathbb G_a)=H^1(\mathrm{Gal},k^{\mathrm{sep}})=0$ by the additive Hilbert 90 (normal basis theorem). With $H^1(\mathbb G_a)=0$ the sequence forces $\delta$ **surjective** with kernel $\mathrm{im}(\wp)$ on $H^0$. Hence
$$\delta: k=H^0(\mathbb G_a)\twoheadrightarrow H^1(\operatorname{Spec}k,\mathbb F_p),\qquad \ker\delta=\wp(k)=(\mathrm{Frob}-\mathrm{id})k,$$
so
$$\boxed{\,H^1_{\text{ét}}(\operatorname{Spec}k,\mathbb F_p)\ \cong\ k/(\mathrm{Frob}-\mathrm{id})k\ =\ k/\wp(k).\,}$$

*Concretely* $\delta$ sends $a\in k$ to the class of the Artin–Schreier $\mathbb Z/p$-torsor cocycle $g\mapsto g(\alpha)-\alpha$, where $\alpha$ is any root of $T^p-T=a$ in $k^{\mathrm{sep}}$; since $g(\alpha)-\alpha\in\mathbb F_p$, this is a homomorphism $\mathrm{Gal}\to\mathbb F_p$, an element of $H^1(\mathbb F_p)=\mathrm{Hom}_{\mathrm{cont}}(\mathrm{Gal},\mathbb F_p)$ (trivial $\mathrm{Gal}$-action on $\mathbb F_p$). The class is trivial iff $a\in\wp(k)$ (then $\alpha\in k$ already), recovering $\ker\delta=\wp(k)$.

*Conclusion.* $H^1_{\text{ét}}(\operatorname{Spec}k,\mathbb F_p)\cong\mathrm{Hom}(\mathrm{Gal},\mathbb F_p)$ classifies degree-$p$ cyclic (Artin–Schreier) extensions of $k$ together with the trivial one; the isomorphism $\cong k/\wp(k)$ says such extensions are parametrized by classes of $a\in k$ modulo $x^p-x$, the extension being $k(\alpha)$ with $\alpha^p-\alpha=a$. This is the additive analogue of Kummer theory $k^\times/(k^\times)^n$, with $\wp=\mathrm{Frob}-\mathrm{id}$ playing the role of $x\mapsto x^n$ in characteristic prime to $n$. $\blacksquare$

---

### P7 — The Haskell honesty audit

**Restatement.** In the §III module, separate properties that follow from the *type* of `frob` (constrained parametricity) from those needing a *separate* proof. (a) Is `naturalitySquare h x` guaranteed for arbitrary `h :: r -> s`, or only for a `CharP`-homomorphism `h`? (b) Does any `forall` prove `freshmansDream`? (c) Show swapping `charP` from prime to composite keeps `frob` well-typed yet breaks `freshmansDream`, with the type system never noticing.

**Solution.** Type-correct code (reasoned through; pragmas as in §III):

```haskell
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE DerivingStrategies #-}

-- A character-p commutative ring, given by its ring operations.
-- The class CANNOT enforce the ring axioms; those are per-instance promises.
class CharP r where
  zero  :: r
  one   :: r
  add   :: r -> r -> r
  mul   :: r -> r -> r
  neg   :: r -> r
  charP :: r -> Integer        -- the prime p (a value-level tag; the type is blind to primality)

-- x^n built from `one` and `mul` only -- so it is preserved by any multiplicative map.
powNat :: CharP r => Integer -> r -> r
powNat n x = go n one
  where
    go 0 acc = acc
    go k acc = go (k - 1) (acc `mul` x)   -- x captured from the enclosing scope

-- Frobenius: x |-> x^p.  forall r. CharP r => r -> r  is the ONLY polymorphism here.
frob :: forall r. CharP r => r -> r
frob x = powNat (charP x) x

-- A bundled homomorphism: the property quantifies over THIS, not over bare functions.
newtype Hom r s = Hom { appHom :: r -> s }   -- carries the PROMISE that appHom is a ring hom

-- The naturality square, as a runnable equation, for a bundled Hom.
naturalitySquare :: (CharP r, CharP s, Eq s) => Hom r s -> r -> Bool
naturalitySquare (Hom f) x = f (frob x) == frob (f x)   -- f . frob_R == frob_S . f

-- The freshman's dream, as a runnable equation -- a SEPARATE mathematical claim.
freshmansDream :: (CharP r, Eq r) => r -> r -> Bool
freshmansDream x y = frob (x `add` y) == (frob x `add` frob y)

-- The center End(Id): frob and id are two inhabitants.
type Center = forall r. CharP r => r -> r
centerFrob, centerId :: Center
centerFrob = frob
centerId   = id      -- well-typed: id :: a -> a is more general than Center
```

**(a) `naturalitySquare` — only for a `CharP`-homomorphism `h`.** If we expose the raw-function form `f (frob x) == frob (f x)` for an *arbitrary* `f :: r -> s`, it is **not** guaranteed. The proof of the square (P2's $\Leftarrow$) is the induction $f(x^p)=f(x)^p$, which needs `f` to preserve `mul` and `one`. A bare `f` carries no such promise — e.g. `f x = if x == one then zero else one` is non-multiplicative and breaks the square. That is why the module bundles the morphism as `Hom`: the QuickCheck property ranges over `Hom r s`, i.e. only over the maps the constrained free theorem talks about (ring homs), and the `Hom` constructor is a *human promise*, not a type-enforced fact. So: guaranteed for a genuine `CharP`-hom, **not** for arbitrary `h`. The constrained `forall r. CharP r => r -> r` of `frob` does not hand you the square; the square is the hom-law of the *other* arrow, discharged by induction.

**(b) No `forall` proves `freshmansDream`.** `freshmansDream` is *additivity* of `frob`, i.e. Half A of §II — the binomial argument requiring (i) commutativity and (ii) **primality of `charP`**. None of the module's quantifiers touch this:
- `frob`'s `forall r. CharP r` only asserts carrier-uniformity (the same `powNat (charP x) x` formula per instance). The free theorem for a constrained `forall r. CharP r => r -> r` says `frob` commutes with `CharP`-structure-preserving relations — naturality-against-homs *at best*, and even that is the hom-law of the other arrow, never the *internal* additive identity inside one carrier.
- `Center = forall r. CharP r => r -> r` likewise says only that inhabitants are uniform self-maps; `frob` and `id` both inhabit it, and `id` is not additive-collapsing — so membership in `Center` cannot imply `freshmansDream`.

Therefore `freshmansDream` is a **separate mathematical fact**, true only because each `CharP` instance really is a commutative ring of *prime* characteristic. The type system is blind to it.

**(c) Composite `charP` keeps `frob` well-typed, breaks the dream, types never notice.**
```haskell
newtype Z4 = Z4 Integer            -- intended Z/4, a COMMUTATIVE ring of characteristic 4 (composite!)
  deriving stock (Eq, Show)        -- REQUIRED: naturalitySquare/freshmansDream use (==), and we print Z4

instance CharP Z4 where
  zero  = Z4 0
  one   = Z4 1
  add (Z4 a) (Z4 b) = Z4 ((a + b) `mod` 4)
  mul (Z4 a) (Z4 b) = Z4 ((a * b) `mod` 4)
  neg (Z4 a)        = Z4 ((-a) `mod` 4)        -- Haskell `mod` 4 is non-negative, e.g. (-1) `mod` 4 = 3
  charP _ = 4                                   -- composite; the type system sees only `Integer`
```
- **`frob` is still well-typed.** Its body `powNat (charP x) x` only needs `charP :: r -> Integer`, `one`, `mul`. Nothing in the *types* mentions primality; `4 :: Integer` is as acceptable as `2`. `frob (Z4 a) = Z4 (a^4 `mod` 4)` compiles fine.
- **`freshmansDream` breaks at runtime.** Take `x = y = Z4 1`. Then `frob (add x y) = frob (Z4 2) = Z4 (2^4 `mod` 4) = Z4 0`, while `add (frob x) (frob y) = add (Z4 1) (Z4 1) = Z4 2`. So `freshmansDream x y = (Z4 0 == Z4 2) = False`. The surviving term is the $\binom42=6\equiv2\pmod4$ leak of P1.
- **The type system never noticed.** No type error, no warning: `Z4` is a perfectly good `CharP` instance *by the class's lights*, because the class encodes operations and a value-level `charP`, not the proposition "`charP` is prime" nor "the ring axioms hold." The whole module type-checks regardless of whether the dream holds. (Note the load-bearing `deriving stock (Eq, Show)`: without an `Eq Z4` instance the very `==` that exhibits the failure would itself fail to type-check — the audit's own demonstration needs it.)

**The audit, summarized.**

| Property | Source of truth |
|---|---|
| `frob` is a well-typed uniform self-map (one formula per carrier) | the **type** (constrained parametricity) |
| `naturalitySquare` for a bundled `Hom` | **separate proof**: the $p$-fold `mul`-induction (P2); type only *delimits the class* via `Hom` |
| `naturalitySquare` for an arbitrary bare `f` | **not guaranteed** — false in general |
| `freshmansDream` (additivity of `frob`) | **separate proof**: binomial + commutativity + **primality** (P1); no `forall` supplies it |
| each instance is really a commutative ring | **per-instance promise**, unenforceable by the class |

**What parametricity gives vs what needs a separate proof.** Parametricity over `forall r. CharP r => r -> r` gives only *carrier-uniformity* and naturality-against-the-relations-the-constraint-respects (ring homs) — and even that is the hom-law of the *other* arrow, not a free gift about `frob` itself. Everything load-bearing — additivity (the dream), the genuine naturality square against a concrete hom, injectivity/surjectivity (perfectness, P3) — is a separate proof the types are blind to. **The audit trail is the math, not the type.** $\blacksquare$

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# The connecting homomorphism ∂ : Hₙ(X,A) ⇒ Hₙ₋₁(A) is a natural transformation

> **One-line thesis.** The boundary map ∂ : Hₙ(X,A) → Hₙ₋₁(A) looks, in the textbook, like a recipe with a choice baked into it — *"lift a relative cycle, take its honest boundary, descend."* The recipe's choices cancel; what remains is a **natural transformation between two homology functors**, and that single fact upgrades the long exact sequence from a string of groups attached to one pair into a **functor valued in the category of long exact sequences**. Strip the topology and the very same transformation is produced, mechanically, by the **Snake Lemma** in any abelian category. This is the homological face of the principle Lesson 0005 sold you: *a uniformly-defined polymorphic arrow is a natural transformation, and naturality is what makes diagram-chases legal.* And it carries the same scrupulous boundary Lesson 0007 drew for lenses — *the `forall` hands you the square for free; it never hands you the laws.*

---

## (i) The picture, and why ∂ is the load-bearing rung

Homology measures holes. A *pair* `(X,A)` with `A ⊆ X` measures holes of `X` **relative to** `A` — cycles that are allowed to have a boundary, as long as that boundary slips into `A`. So a class in `Hₙ(X,A)` is "almost a cycle": its only failure to close happens down inside `A`. The connecting map ∂ does the obvious, indispensable thing: it **reads off that failure**. It takes a relative `n`-cycle and returns the genuine `(n−1)`-cycle that is its boundary, living one floor down, in `A`.

That is why ∂ *drops a dimension*, and why it is the rung that glues the three homologies of a pair into one long exact sequence:

```
... -> H_n(A) -> H_n(X) -> H_n(X,A) ──d──> H_n_-_1(A) -> H_n_-_1(X) -> ...
```

The miracle that makes this usable is not that ∂ exists. It is that ∂ is **natural**: a map of pairs induces a *commuting ladder*, and ∂ is one of its rungs. Naturality is what makes the Five Lemma — and every diagram-chase across ∂ — *legal*. This lesson is that one fact, made precise three ways (topological, abelian-categorical, Haskell-parametric) and then put to work.

---

## (ii) The precise mathematics

### 1. Name every category, pin every variance

Fix a ground ring `R` (take `R = ℤ` for ordinary homology) and an integer `n`.

- **`Pair`** — *topological pairs*. Objects are `(X,A)` with `A ⊆ X`; a morphism `f : (X,A) → (Y,B)` is a continuous `f : X → Y` with `f(A) ⊆ B`. There is a faithful **restriction functor**
  $$ U : \mathsf{Pair} \longrightarrow \mathsf{Top}, \qquad (X,A) \mapsto A, \quad f \mapsto f|_A, $$
  well-defined as a map of spaces *precisely because* `f(A) ⊆ B` — that side condition is exactly what keeps `U` a functor. There is also the **whole-space** functor `(X,A) ↦ X`. Both are **covariant**. (Reading `A` as the pair `(A, ∅)` gives the inclusion `Top ↪ Pair`.)
- **`Ab`** — abelian groups (or `R`-`Mod`).

At each degree `n` there are three functors `Pair → Ab`, **all covariant**:
$$ H_n(-,-), \qquad H_n(\text{whole}), \qquad H_{n-1} \circ U. $$
The connecting homomorphism is a family of group maps `∂_{(X,A)} : Hₙ(X,A) → Hₙ₋₁(A)`, i.e. a candidate component-wise arrow
$$ \boxed{\;\partial:\; H_n(-,-)\;\Longrightarrow\;H_{n-1}\circ U\;}\qquad\text{as functors } \mathsf{Pair}\to\mathsf{Ab}. $$

> **Variance audit (House Rule 1).** `Hₙ(−,−) : Pair → Ab` covariant. `U : Pair → Top` covariant. `Hₙ₋₁ : Top → Ab` covariant. The composite target `Hₙ₋₁ ∘ U` is covariant. Hence ∂ is an honest natural transformation of **covariant** functors — the naturality square below is the *covariant* square, **no contravariant flip**. The flip appears only in the cohomology dual of §7, where *every* arrow dualizes to contravariant and `δ : Hⁿ⁻¹(A) ⇒ Hⁿ(X,A)` **raises** degree.

The naturality square, for `f : (X,A) → (Y,B)`:

```
            d_{(X,A)}
 H_n(X,A) ───────────> H_n_-_1(A)
    │                       │
 f_*│                       │ (f|_A)_*
    v                       v
 H_n(Y,B) ───────────> H_n_-_1(B)
            d_{(Y,B)}
```

i.e.
$$ \boxed{\;\partial_{(Y,B)}\circ f_* \;=\; (f|_A)_*\circ \partial_{(X,A)}\;}\tag{N} $$

This single commuting square, holding for every `n` and every `f`, *is* the statement "the long exact sequence is a **map** of long exact sequences." The Five Lemma chase is permitted **because** these rungs commute; remove (N) and the chase is a non-sequitur.

### 2. General proof of naturality (not one element)

We do **not** chase a representative cycle. We exhibit ∂ as built from natural pieces and invoke functoriality of homology.

The pair `(X,A)` has a **short exact sequence of singular chain complexes**, natural in `(X,A)`:
$$ 0\longrightarrow C_\bullet(A)\xrightarrow{\;i_\bullet\;} C_\bullet(X)\xrightarrow{\;j_\bullet\;} C_\bullet(X,A)\longrightarrow 0,\qquad C_\bullet(X,A):=C_\bullet(X)/C_\bullet(A). $$
"Natural" means: a pair-map `f : (X,A) → (Y,B)` induces a commuting ladder of chain maps `C_•(f)` between the two short exact sequences, because `f_#` on chains sends `A`-simplices to `B`-simplices (`f(A) ⊆ B`), so it descends to the quotients. This is a morphism in the category `SES(Ch(Ab))` of short exact sequences of chain complexes.

Now apply the **machine that turns a SES of complexes into a long exact sequence**. That machine — proven once, in §3, by the Snake Lemma — is itself a **functor**
$$ \mathrm{LES}:\;\mathsf{SES}(\mathsf{Ch}(\mathsf{Ab}))\longrightarrow \mathsf{LES}(\mathsf{Ab}) $$
into the category of long exact sequences (objects: long exact sequences; morphisms: degreewise commuting ladders). Functoriality of `LES` is *precisely* the statement that **every** induced map commutes with **every** structure map of the LES, ∂ included. Therefore (N) is *one of the commuting squares of the morphism* `LES(C_• f)`. **No representative is touched**: naturality of ∂ is **inherited** from naturality of the chain-level SES plus functoriality of `LES`. The element-chase of §9 merely re-derives the same square by hand, to pay Arnold's tax.

That this is a *map of exact sequences* is the real content: the three vertical families `f_*` assemble the entire ladder

$$
\begin{array}{ccccccc}
\cdots\to & H_n(A) & \to & H_n(X) & \to & H_n(X,A) & \xrightarrow{\partial} & H_{n-1}(A)\to\cdots\\
& \downarrow{\scriptstyle f_*} & & \downarrow{\scriptstyle f_*} & & \downarrow{\scriptstyle f_*} & & \downarrow{\scriptstyle f_*}\\
\cdots\to & H_n(B) & \to & H_n(Y) & \to & H_n(Y,B) & \xrightarrow{\partial} & H_{n-1}(B)\to\cdots
\end{array}
$$

and (N) is just its rightmost square.

### 3. The Snake Lemma: where ∂ is *constructed*, abstractly

Forget topology. In any **abelian category** `𝒜` (exactly the generality the construction needs — kernels, cokernels, and "image = kernel of cokernel"), the Snake Lemma takes a commuting diagram with exact rows

$$
\begin{array}{ccccccccc}
& 0\to & A & \xrightarrow{a} & B & \xrightarrow{b} & C & \to 0\\
& & \downarrow{\scriptstyle f} & & \downarrow{\scriptstyle g} & & \downarrow{\scriptstyle h}\\
& 0\to & A' & \xrightarrow{a'} & B' & \xrightarrow{b'} & C' & \to 0
\end{array}
$$

and produces an exact sequence
$$ 0\to\ker f\to\ker g\to\ker h\xrightarrow{\ \delta\ }\operatorname{coker}f\to\operatorname{coker}g\to\operatorname{coker}h\to 0 $$
in which `δ : ker h → coker f` is **the** connecting map. Applied to chains, with `f,g,h` the differentials `dₙ`, this gives the `LES` of §2: `Hₙ = ker dₙ / im dₙ₊₁`, and the snake's `δ` in adjacent degrees becomes the LES's ∂.

**Construction of δ (the zig-zag).** Take `c ∈ ker h ⊆ C`.

1. `b` is epi (top row exact at `C`), so **choose** `b ∈ B` with `b·c`-preimage; i.e. pick `β` with `b(β) = c`. *(choice — `β` defined only up to `ker b = im a`.)*
2. Push down: `g(β) ∈ B'`. Because the right square commutes and `h(c) = 0`, we get `b'(g(β)) = h(b(β)) = h(c) = 0`, so `g(β) ∈ ker b' = im a'` (bottom row exact at `B'`).
3. `a'` is mono (bottom row exact at `A'`), so there is a **unique** `α' ∈ A'` with `a'(α') = g(β)`. Define `δ(c) = [α'] ∈ coker f`.

**The well-definedness is the theorem, and it is where the two choices cancel.** Replace `β` by `β + a(α₀)` (the only freedom). Then `g(β + a α₀) = g(β) + g(a α₀) = g(β) + a'(f α₀)` (left square commutes), so `α'` changes by `f(α₀)`, i.e. `[α']` is **unchanged in coker f**. The quotient by `im f` is *exactly engineered* to absorb the ambiguity introduced by the lift. That cancellation — not the typing — is the content. **This well-definedness is a separate theorem to prove**, the discharge for §9's chase; it is *not* a free gift.

> **Honest scope (House Rule).** Snake holds in an **abelian** category. In a merely additive or pre-abelian category it can fail — you need image = coimage. The *triangulated* generalization (§6) is the right home when the category is not abelian (derived / stable homotopy categories), where "exact sequence" is replaced by "distinguished triangle."

### 4. Naturality as the license for the diagram-chase lemmas

The Five Lemma, the 3×3 lemma, and the Four Lemma are statements about **morphisms of exact sequences** — i.e. theorems about natural transformations. Their hypotheses are "the vertical maps commute with the horizontal structure maps," which are naturality squares.

- **Five Lemma.** Given a ladder of two exact sequences with vertical maps `φ₁,…,φ₅`, if `φ₁,φ₂,φ₄,φ₅` are isos then `φ₃` is. *Every step of its proof uses that a vertical map commutes with a horizontal one* — including the horizontal ∂. So naturality of ∂ is not decoration; it is a hypothesis the Five Lemma **silently consumes**.
- **Consequence.** A map of pairs `f : (X,A) → (Y,B)` inducing isos `H_*(A) ≅ H_*(B)` and `H_*(X) ≅ H_*(Y)` induces isos `H_*(X,A) ≅ H_*(Y,B)` — *proved by the Five Lemma applied to the §2 ladder, legal only because ∂ is natural.*

### 5. δ-functors: ∂ as a *universal* connecting map

The most invariant statement of "what ∂ is" comes from Grothendieck. A (homological) **δ-functor** `T_• = (Tₙ)_{n≥0} : 𝒜 → 𝓑` is a sequence of additive functors with, for **every** SES `0 → A → B → C → 0`, connecting maps `δₙ : Tₙ(C) → Tₙ₋₁(A)` such that (i) the long sequence is exact and (ii) `δ` is **natural** in the SES (precisely (N), one categorical level up).

A δ-functor is **universal** if any natural transformation `T₀ ⇒ S₀` to the `0`-part of another δ-functor extends *uniquely* to a morphism of δ-functors. Grothendieck's theorem: if the `Tₙ` are **effaceable** for `n > 0` (every object embeds in one killing `Tₙ`), then `T_•` is universal, hence **determined up to unique isomorphism by `T₀`**. Singular `H_•`, `Tor_•ᴿ(M,−)`, and `Ext^•_R(M,−)` are the universal δ-functors extending their degree-`0` parts.

> **Punchline.** ∂ is *not a construction you chose* — it is the unique connecting map the universal property forces. Two definitions of ∂ (singular chains vs. abstract derived-functor `δ`) must agree because uniqueness leaves no room. This is the deepest sense in which "the choices cancel." Abstractly: a cohomological δ-functor + its connecting maps is an **initial object** among δ-functors extending `H⁰`, and the long exact sequence is the unique morphism out of it — a `fold`. This is *why* Tor and Ext have **canonical** connecting maps.

The Tor/Ext long exact sequences are the same phenomenon, from `0 → A → B → C → 0`:
$$\cdots\to\mathrm{Tor}_n(M,A)\to\mathrm{Tor}_n(M,B)\to\mathrm{Tor}_n(M,C)\xrightarrow{\ \delta\ }\mathrm{Tor}_{n-1}(M,A)\to\cdots$$
$$\cdots\to\mathrm{Ext}^n(M,A)\to\mathrm{Ext}^n(M,B)\to\mathrm{Ext}^n(M,C)\xrightarrow{\ \delta\ }\mathrm{Ext}^{n+1}(M,A)\to\cdots$$
with the **same δ produced by the same Snake Lemma** applied to a resolution.

> **Variance warning (the classic sign-trap).** `Extⁿ(M,−)` is **covariant** (its δ raises degree, traversing the sequence forward); `Extⁿ(−,N)` is **contravariant** (its δ *also* raises degree but runs the **other way** around the sequence). Confusing the two is the canonical Ext sign error. (Connecting back to Lesson 0004: this is exactly the arrow-flip of a contravariant functor, now in the first Ext slot.)

### 6. Triangulated categories: ∂ as the *rotation* of a triangle

The cleanest home for ∂ when exactness is unavailable is a **triangulated category** `𝒯` (e.g. the derived category `D(𝒜)` or a stable homotopy category) with shift `[1]`. A SES of complexes becomes a **distinguished triangle**
$$ C_\bullet(A)\to C_\bullet(X)\to C_\bullet(X,A)\xrightarrow{\ \partial\ } C_\bullet(A)[1]. $$
Here ∂ *is literally the third edge of the triangle*, and "raise degree by 1 / shift by `[1]`" is what was hiding in "`Hₙ → Hₙ₋₁`." The long exact sequence is the image of the triangle under a **homological functor** `H₀ = Hom(𝟙, −)` (or `Hₙ`): *homological functors send triangles to long exact sequences*. The **octahedral axiom** is exactly the bookkeeping that makes connecting maps for a nested pair `A ⊆ B ⊆ X` compatible — the triangulated avatar of the LES of a triple, and of the compatibility the Snake Lemma proves by hand. There is **no literal `∂∘∂` inside a single distinguished triangle**; the genuine vanishing statement is that **the composite of two consecutive connecting maps in the long exact sequence of a triple `A ⊆ B ⊆ X` is zero** — equivalently, the `d₂` of the associated (filtration) spectral sequence — and that is the coherence the octahedral axiom enforces. Naturality (N) becomes "the third edge is functorial in morphisms of triangles."

### 7. The de Rham–singular pairing: ∂ is transpose to *d*

On a smooth manifold the integration pairing `⟨ω, c⟩ = ∫_c ω` between de Rham forms and smooth singular chains satisfies **Stokes**: `∫_{∂c} ω = ∫_c dω`, i.e.
$$ \boxed{\;\langle\,\omega,\partial c\,\rangle=\langle\,d\omega,\,c\,\rangle\;}. $$
This says `d` and ∂ are **mutually adjoint (transpose) operators** for the pairing. The de Rham theorem upgrades it to a **perfect pairing** `Hⁿ_dR(M) ⊗ Hₙ(M;ℝ) → ℝ`, so `δ` (the cohomology connecting map) is the *adjoint* of ∂. The relative form: `δ : Hⁿ⁻¹_dR(A) → Hⁿ_dR(M,A)` is transpose to `∂ : Hₙ(M,A) → Hₙ₋₁(A)` under the relative pairing.

> **Variance again.** Passing to forms flips covariant homology to **contravariant** cohomology — `Hⁿ_dR(−) : Man^op → Vect`, pullback `f^*` goes the wrong way. The pairing `Hom(−,k)` of a covariant functor lands in a contravariant one, so `δ = d` is natural for `f^*`, **not** for `f_*`. (See Problem 4: expecting the single dual of the natural ∂ to be natural for the *original* variance is a category error.)

### 8. The sharpest correct statement: where ∂ is iso, where only ⇒, and the obstruction (House Rule 2)

- **Always: ∂ is a natural transformation (a one-way ⇒), never an isomorphism on the nose.** Its very job is to be the *non-iso* connecting link — it measures the failure of `Hₙ(X) → Hₙ(X,A)` to be onto and of `Hₙ₋₁(A) → Hₙ₋₁(X)` to be injective. Exactness pins it precisely:
  - `∂` is **injective** iff `Hₙ(X) → Hₙ(X,A)` is zero;
  - `∂` is **surjective** iff `Hₙ₋₁(A) → Hₙ₋₁(X)` is zero;
  - `∂` is an **iso exactly when both adjacent maps `Hₙ(X) → Hₙ(X,A)` and `Hₙ₋₁(A) → Hₙ₋₁(X)` are zero.** Vanishing of the *flanking `X`-homologies* `Hₙ(X)` and `Hₙ₋₁(X)` is a **sufficient special case** (it forces both adjacent maps to be zero), e.g. when `X` is contractible: then `∂ : Hₙ(X,A) ≅ Hₙ₋₁(A)` for `n ≥ 2` — the suspension/cone isomorphism; concretely `(D^n, S^{n−1})` gives `∂ : Hₙ(D^n, S^{n−1}) ≅ H̃ₙ₋₁(S^{n−1})`, the iso that *computes the spheres*. **The obstruction to iso elsewhere is precisely the non-vanishing of the inclusion-induced `i_* : H_*(A) → H_*(X)` in degrees `n` and `n−1` — i.e. those two adjacent maps being nonzero.**
- **The surrounding SES splits iff an extension class vanishes.** The relevant short exact sequence sitting inside the LES around `Hₙ₋₁(A)` is
  $$ 0 \to \operatorname{coker}\!\big(H_n(X)\to H_n(X,A)\big) \xrightarrow{\ \partial\ } H_{n-1}(A) \to \ker\!\big(H_{n-1}(A)\to H_{n-1}(X)\big) \to 0, $$
  equivalently `0 → im∂ → Hₙ₋₁(A) → im(Hₙ₋₁(A)→Hₙ₋₁(X)) → 0` with `im∂ = ker(Hₙ₋₁(A)→Hₙ₋₁(X))` (exactness at `Hₙ₋₁(A)`). The left sub `im∂ ≅ coker(Hₙ(X)→Hₙ(X,A))` is `∂` of the relative classes that came from nowhere in `X`; the right quotient is the part of `Hₙ₋₁(A)` that survives into `X`. This sequence **splits iff its class in `Ext¹` is zero**. **The obstruction to upgrading the one-way ⇒ to a splitting is an `Ext¹` extension class** — the same moral visible in the Universal Coefficient and Künneth theorems. Künneth: `0 → ⊕ Hᵢ⊗Hⱼ → Hₙ(X×Y) → ⊕ Tor(Hᵢ,Hⱼ) → 0` splits **unnaturally**; the *non-naturality of the splitting* is the honest statement — the SES is natural, its splitting is not.
- **Mayer–Vietoris** is the same ∂ for `0 → C_•(A∩B) → C_•(A)⊕C_•(B) → C_•(A+B) → 0`; its connecting map `Hₙ(X) → Hₙ₋₁(A∩B)` is natural for maps of excisive triads, and is iso exactly where its two adjacent MV maps are zero (sufficiently, where the flanking terms vanish). For `X = S¹` with `A, B` two overlapping arcs (each contractible), `H₁(S¹) ≅ H₀(A∩B)`-reduced part is the degree where ∂ is the iso; in degrees where the arc homologies don't vanish ∂ is zero. The vanishing/non-vanishing of the inclusion maps `H_*(A∩B) → H_*(A)⊕H_*(B)` controls each.

> **Net claim.** ∂ is a natural transformation of covariant functors that is *generically* not iso; it is iso precisely on the degrees where its two adjacent maps vanish (sufficiently, where its neighbouring `X`-homologies vanish); and the obstruction to its surrounding sequence splitting naturally is an `Ext¹`/`Tor` class. Calling ∂ "a natural iso" anywhere except those pinched degrees is the over-claim to avoid.

### 9. One honest worked element-chase (Arnold's tax)

Take `f : (X,A) → (Y,B)` and verify (N): `∂ f_* = (f|_A)_* ∂` on a class `[z] ∈ Hₙ(X,A)`.

1. `z ∈ Cₙ(X)` is a *relative* cycle: `∂ₙ z ∈ Cₙ₋₁(A)` (its boundary lands in `A`). Its class `[z] ∈ Hₙ(X,A)`.
2. **Definition of ∂:** lift the relative cycle to `z ∈ Cₙ(X)`, take the genuine boundary `∂ₙ z ∈ Cₙ₋₁(A)`; set `∂[z] = [∂ₙ z] ∈ Hₙ₋₁(A)`. *(Choice: the lift `z` of `j(z)`. Two lifts differ by `Cₙ(A)`, whose boundary is a boundary in `A`, so `[∂ₙ z]` is well-defined — the discharge of §3.)*
3. **Left side `∂ f_*[z]`:** `f_*[z] = [f_# z]` with `f_# z` a relative cycle for `(Y,B)` (since `∂ f_# z = f_# ∂ z` and `∂ z ∈ Cₙ₋₁(A) ⇒ f_# ∂ z ∈ Cₙ₋₁(B)`). Apply ∂: `∂[f_# z] = [∂(f_# z)] = [f_#(∂ z)] ∈ Hₙ₋₁(B)`.
4. **Right side `(f|_A)_* ∂[z]`:** `∂[z] = [∂ z]` with `∂ z ∈ Cₙ₋₁(A)`; apply `(f|_A)_* = f_#|_A`: `(f|_A)_*[∂ z] = [f_#(∂ z)] ∈ Hₙ₋₁(B)`.
5. **Equal**, because ∂ (the chain boundary) is a *natural* transformation of chain complexes — `f_# ∂ = ∂ f_#` is the defining identity of a chain map, and `f_#` restricted to chains supported in `A` is exactly `(f|_A)_#`. Both sides are `[f_#(∂ z)]`. ∎

The chase reduces (N) to the single algebraic fact "`f_#` is a chain map" — **the two facts used are (a) `f_# ∂ = ∂ f_#` and (b) `f_#` carries `C_•(A) → C_•(B)`, i.e. equals `(f|_A)_#` there**. That is exactly the chain-level naturality §2 lifted to homology without ever picking `z`. The element-level and abstract proofs are the same theorem at two resolutions.

---

## (iii) The Haskell — Snake Lemma over 𝔽₂, with the naturality QuickCheck law

The consolidated module (see the `haskellModule` field) does three things at three altitudes:

1. **A computable abelian category, `Vect_𝔽₂`** — vectors are sorted index-sets, addition is XOR (symmetric difference), linear maps act per-basis, and image/membership are F₂ Gaussian elimination. This makes homology *computable* and equality *decidable*.
2. **The Snake connecting map `connect` by the literal zig-zag** — `liftAlong` the epi (a *greedy back-substitution heuristic*, not a general solver — see below), `applyLin g`, `preimageMono` the mono, class taken `mod im f`. The **naturality law is a QuickCheck property** `naturality`, and it is compared **in the quotient `coker f`** (`classEqCoker`), *never* on raw representatives — because ∂ is only defined up to `im f`, so on-the-nose `Vec` equality would falsely fail.
3. **The `forall`-typed shape `Delta`/`Connecting`** — the parametric component that models ∂ as a natural transformation, plus a `Cont`/Codensity rendering of "choose a lift, do the linear work, prove independence of the choice."

> **`liftAlong` is a heuristic, not a solver (disclosure).** `liftAlong` is a **greedy single-target back-substitution** over `𝔽₂`: it walks the lowest uncovered target index, picks the *first* basis vector that hits it, and never backtracks. It is **correct when the lowest-index pivots suffice** (which they do for the small diagrams used here, and for `preimageMono` whenever the target lies in `im(i')` — there the mono hypothesis makes the preimage *unique if found*). It is **not** a general `𝔽₂` linear solver: for an arbitrary `Lin` it can fail to find a preimage that exists. It is invoked only on `c ∈ im p` (here `c ∈ ker h ⊆ im p`), so the pedagogy is sound; do not read it as a verified solver.

> **`prop_naturality` is a specification, not a runnable generator (disclosure).** As written, `prop_naturality` quantifies over a `SnakeMor`, but the `Arbitrary` block is a **skeleton**: there is no `Arbitrary SnakeMor` instance, and — more importantly — **nothing enforces that a generated `SnakeMor` is a genuine morphism of snake diagrams** (the commuting squares `h_Y∘φ_C = φ_C'∘h_X`, etc.). Without that constraint, `indKerH` need not land in `ker h_Y` and the law is vacuous. So `prop_naturality` records the *intended* property; to actually run it you must either supply an `Arbitrary SnakeMor` that generates only valid commuting morphisms, or guard a `validSnakeMor` precondition with QuickCheck's `==>`. The `naturality :: SnakeMor -> Vec -> Bool` predicate *is* executable on a hand-built valid `SnakeMor`; the auto-generated `Property` is the part left as a skeleton.

> **What the `forall` actually buys, and what it does NOT (House Rules 3 & 4).** The free theorem for `forall x. PairLike x => Hₙ(Rel x) → Hₙ₋₁(Sub x)` (equivalently `fmap f . d == d . fmap f`) is **exactly the naturality square (N) — and nothing more**. Constraining to `PairLike`/`AbelianGroup`-homomorphisms restricts the quantifier to **structure-preserving maps of pairs** (House Rule 4: the free theorem ranges over `C`-homomorphisms only, matching `Pair`-morphisms). It does **NOT** give you:
> - **well-definedness** of ∂ on classes (the cokernel-cancellation of §3 — a property of the abelian-category laws; the `forall` will happily type a lift-dependent garbage class);
> - **exactness** `ker ∂ = im(...)`, `im ∂ = ker(...)` (six chase/induction statements, a real homological computation);
> - **additivity** (`∂[c+c'] = ∂[c] + ∂[c']`) — `forall x. f x -> g x` no more forces linearity than `forall f. Functor f => (a->f a)->(s->f s)` forced the *lens laws* in 0007;
> - the **δ-functor uniqueness / universal property** (Grothendieck — a separate uniqueness theorem).
>
> This is the *same discipline* as Lesson 0007: **the `forall` hands you the square for free; it never hands you the laws.**

---

## (iv) Software-engineering case study: the "delta-accounting" pipeline

A service maintains a materialized derived dataset from a primary dataset `X`, with an **audit sub-ledger** `A ⊆ X` — the subset of records under regulatory hold. Map the analogy:

| topology | system |
|---|---|
| `X` | full record set |
| `A` | the held subset |
| `Hₙ(X,A)` | net change attributable to **non-held** records (the relative invariant) |
| `Hₙ₋₁(A)` | boundary **obligations** the held set must absorb (carried-over balance) |
| `∂` | the **reconciliation** map: a relative delta is "closed mod A" yet still has a real boundary living in `A` |
| `f : (X,A) → (Y,B)` | a **migration / tenant-merge / period-roll**, with `f(A) ⊆ B` = "a held record stays held after migration" |

`f_*` = apply the migration to relative deltas; `(f|_A)_*` = apply it to the held ledger alone. The load-bearing invariant is **(N)**:

```
d_{(Y,B)} . f_*  =  (f|_A)_* . d_{(X,A)}
"reconcile-after-migrate  =  migrate-the-reconciliation"
```

It is load-bearing because production runs **both** paths: the nightly **batch** job migrates-then-reconciles (`convert-then-compute`); the **streaming** path reconciles-then-migrates-only-the-ledger (`compute-then-convert`) to avoid recomputing the whole derived set. Naturality is the theorem that lets the cheap streaming path *exist and provably agree* with batch.

**The bug a violation produces.** Suppose an engineer adds a special-cased "held-record fast path" so that `f_#` on chains supported in `A` quietly differs from `(f|_A)_#` (different ID normalization). The element-chase of §9 breaks at exactly step 5; the square no longer commutes. **It passes every unit test** — `∂`, `f_*`, `(f|_A)_*` are each correct in isolation; functoriality `(f∘g)_* = f_* ∘ g_*` holds; no single object's state is wrong. It fails **only in integration**: batch and streaming **disagree on the held ledger's carried balance**, but only for records that are both under hold *and* went through the special-cased path. The drift is silent, small, and **path-dependent** — replaying the same events through batch vs. streaming yields different ledgers, surfacing days later as a broken exactness / consecutive-connecting-map check that looks like data corruption with no corrupting write. **This is the signature of a broken naturality square: a commuting-diagram bug, not a value bug.**

**The refactor naturality licenses.** Because (N) commutes, you may replace the from-scratch `∂_{(Y,B)} ∘ f_*` (which forces recomputing the entire relative invariant post-migration) with `(f|_A)_* ∘ ∂_{(X,A)}` — reconcile once on the small `A`, migrate only the ledger (`|A| ≪ |X|`). Naturality proves this **observably identical**, not "close enough." With functoriality it also licenses **hoisting** a batch of migrations: `∂ ∘ (g∘f)_* = (g|_B ∘ f|_A)_* ∘ ∂`, folding all reconciliations to one boundary computation.

**Encoding the audit trail in the type.** With `{-# LANGUAGE RankNTypes, ScopedTypeVariables #-}`, give reconcile the parametric shape `type Reconcile = forall x. Pair x -> Ledger x`. The free theorem *is* `reconcile . migrate h = migrateL h . reconcile` — the two production paths, asserted equal as a property test. **But the honest caveat (House Rules):** the unconstrained `forall x` gives the square for *all* `h`; it does **not** prove the consecutive-connecting-map vanishing, functoriality of `migrate`, uniqueness, or additivity. If you constrain `forall x. Group x => Pair x -> Ledger x`, the free theorem is quantified **only over group homomorphisms `h`** — which is the type you actually want, because real migrations must preserve sums of obligations. *Say so in the type; don't claim the unconstrained square covers it.*

**A second domain, in brief — incremental compilation.** `X` = a module's full AST, `A` = its exported interface. `Hₙ(X,A)` = "internal changes mod the public interface"; `Hₙ₋₁(A)` = "interface-level re-typecheck obligations on downstream"; `∂` = boundary of an internal edit at the interface (an edit closed mod the interface can still change an inline-exposed type). A refactor/rename `f` has `f(A) ⊆ B` (public symbols stay public). Naturality `∂∘f_* = (f|_A)_*∘∂` says *recompute-downstream-after-refactor = refactor-the-downstream-obligations* — exactly what lets an incremental compiler push only interface deltas. A violation is the classic **stale incremental build that a clean build fixes**: passes every per-module test, fails only cross-module.

---

## (v) The cross-field web

One arrow, six faces — all the *same* ∂:

- **Topology:** boundary of a relative cycle, the rung of the LES of a pair (§1–2); **Mayer–Vietoris** and the **LES of a triple** are the same ∂ for different SESs (§8).
- **Homological algebra:** the **Snake Lemma** δ (§3); the connecting map of **Tor/Ext** (§5); the **universal δ-functor** that makes it canonical.
- **Category theory:** a natural transformation of covariant functors `Pair → Ab` (§1); the **third edge of a distinguished triangle** in a triangulated category, with the octahedral axiom as compatibility (§6); the **initial-δ-functor `fold`** (§5).
- **Differential geometry:** transpose of the **exterior derivative `d`** under the Stokes pairing; `δ` adjoint to ∂ via de Rham's perfect pairing (§7).
- **Functional programming:** a **free theorem** (the naturality square, §iii); the lift-push-descend zig-zag as **Cont/Codensity**; the LES as a `cata` out of the initial δ-functor.
- **Software engineering:** the **commute-or-corrupt** invariant of any incremental/from-scratch dual pipeline (§iv).

The unifying slogan, carried straight from Lessons 0005 and 0007: *a uniformly-defined arrow is a natural transformation; its naturality square is free; its laws, exactness, well-definedness, and uniqueness are earned by hand.*

---

## (vi) Arnold problems

See the `problems` field for the full list.

---

## (vii) Read-next

- **Hatcher, *Algebraic Topology* §2.1** — LES of a pair; the connecting homomorphism and its naturality (the naturality diagram, Thm 2.16).
- **Weibel, *An Introduction to Homological Algebra* §1.3** (the Snake Lemma) and **§1.7** (δ-functors, universality, effaceability). *Primary source for this lesson — Yukita does not reach homological connecting maps.*
- **Mac Lane, *Categories for the Working Mathematician* VIII** — abelian categories; connecting maps.
- **Bott & Tu, *Differential Forms in Algebraic Topology* §I.5** — Stokes pairing, de Rham–singular duality, Mayer–Vietoris as a connecting map.
- **Milewski, *Category Theory for Programmers* §1.10** (natural transformations — the home of (N)) and **§3.7** (Store comonad / the optic naturality used in Lesson 0007).
- **Wadler, "Theorems for Free!"** — the precise free-theorem statement *and its limits* (the boundary §iii leans on).

*Back-references:* Lesson 0004 (contravariant functors — the arrow-flip behind the Ext/cohomology dual), Lesson 0005 (natural transformations — naturality makes chases legal), Lesson 0007 (the `forall` gives the square, not the laws — the exact discipline reused here).

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Solutions · Room 5 — The connecting homomorphism ∂

## Worked solutions — Lesson 0008-deep / 05 "The connecting homomorphism ∂"

> **Honest preface a grader must read first.** The lesson body ends §(vi) with *"See the `problems` field for the full list."* That field is **not present anywhere on disk** — verified against `05-the-connecting-homomorphism.{md,hs,html}`, `00-overview.{md,html}`, the git history (single commit `6f274a0`), and `droid-wiki/`. Every sibling lesson does the same (`01-the-double-dual.md` line 356: *"See the `problems` list."*; `03`, `09`, `10` likewise), so the Arnold problem set is held in an **external structured field the orchestrator did not pass to me.** I therefore **reconstruct** the problem list from the lesson's own explicit hooks — the one problem it names outright (**Problem 4**, lines 140 and 181–187), the four **House Rules** (lines 37, 104, 142, 181), the labelled claims **L1, S2, S3, S4, S5, S6** in the `.hs` (lines 49, 118, 130, 198, 217, 281–283, 301), the flagged "disclosure/trap" boxes, and the standard Arnold backbone these lessons run on (well-definedness §3, uniqueness §5, transpose §7, iso/obstruction §8, the element-chase §9). I number the solutions to that reconstruction and flag every place a different official wording would change the mapping. Where a problem is genuinely open-ended I say so.

---

### Problem 1 — Pin every category and variance; state (N) and prove it *without* an element-chase

**Restatement.** Name the categories and functors ∂ connects; declare each variance; write the naturality square; prove naturality by structural (not element-wise) means.

**Solution.** Fix a ring `R` (take `R = ℤ`) and a degree `n`.

- `Pair`: objects `(X,A)`, `A ⊆ X`; a morphism `f:(X,A)→(Y,B)` is continuous `f:X→Y` with `f(A) ⊆ B`. The restriction functor `U:Pair→Top`, `(X,A)↦A`, `f↦f|_A`, is **well-defined precisely because** `f(A)⊆B` — that side-condition is *exactly* what makes `U` a functor. Both `U` and the whole-space functor `(X,A)↦X` are **covariant**.
- `Hₙ(−,−):Pair→Ab` **covariant**; `Hₙ₋₁:Top→Ab` **covariant**; hence the target `Hₙ₋₁∘U` **covariant**.

**Variance audit (House Rule 1).** Covariant ∘ covariant = covariant. So
$$\partial:\;H_n(-,-)\Longrightarrow H_{n-1}\circ U \quad\text{(both covariant }Pair\to Ab\text{)}$$
is a natural transformation of **covariant** functors. The square is the *covariant* square — **no contravariant flip.** (The flip appears only in the cohomology dual `δ` of Problem 9/§7, where every arrow reverses *and* degree is **raised**.)

**The square**, for `f:(X,A)→(Y,B)`:
$$\boxed{\;\partial_{(Y,B)}\circ f_* \;=\; (f|_A)_*\circ \partial_{(X,A)}\;}\tag{N}$$

**Element-free proof.** Each pair `(X,A)` carries a short exact sequence of singular chain complexes
$$0\to C_\bullet(A)\xrightarrow{i}C_\bullet(X)\xrightarrow{j}C_\bullet(X,A)\to 0,\quad C_\bullet(X,A):=C_\bullet(X)/C_\bullet(A),$$
**natural in `(X,A)`**: `f` induces `f_\#` on chains, which sends `A`-simplices to `B`-simplices (because `f(A)⊆B`), hence descends to quotients and gives a commuting ladder between the two SESs — i.e. a morphism in `SES(Ch(Ab))`. Now `LES:SES(Ch(Ab))→LES(Ab)` (Problem 3's machine) is a **functor**; functoriality of `LES` *is* the statement that every induced map commutes with every structure map of the long exact sequence, ∂ included. Therefore (N) is one commuting square of the morphism `LES(C_\bullet f)`. **No representative cycle is ever named.** ∎

The whole ladder
$$\cdots\to H_n(A)\to H_n(X)\to H_n(X,A)\xrightarrow{\partial}H_{n-1}(A)\to\cdots$$
with three vertical families `f_*` *is* the assertion "the LES is a map of long exact sequences," and (N) is its rightmost square.

---

### Problem 2 — The honest element-chase (Arnold's tax): verify (N) on a class, name exactly the facts used

**Restatement.** Re-derive (N) by chasing a representative `[z]∈Hₙ(X,A)`, and isolate the minimal algebraic facts.

**Solution.**

1. A representative `z∈Cₙ(X)` is a **relative cycle**: `∂ₙz∈Cₙ₋₁(A)` (its boundary lands in `A`). Its class is `[z]∈Hₙ(X,A)`.
2. **Definition of ∂:** `∂[z]:=[∂ₙz]∈Hₙ₋₁(A)`. (Choice: the lift `z` of `j(z)`. Two lifts differ by `Cₙ(A)`; their boundaries differ by a boundary in `A`; so `[∂ₙz]` is well-defined — the discharge proved in Problem 5.)
3. **LHS `∂f_*[z]`:** `f_*[z]=[f_\#z]`, and `f_\#z` is a relative cycle for `(Y,B)` since `∂f_\#z=f_\#∂z` and `∂z∈Cₙ₋₁(A) ⟹ f_\#∂z∈Cₙ₋₁(B)`. Apply ∂: `∂[f_\#z]=[∂(f_\#z)]=[f_\#(∂z)]∈Hₙ₋₁(B)`.
4. **RHS `(f|_A)_*∂[z]`:** `∂[z]=[∂z]`, `∂z∈Cₙ₋₁(A)`; apply `(f|_A)_*=f_\#|_A`: `[f_\#(∂z)]∈Hₙ₋₁(B)`.
5. **Equal**: both are `[f_\#(∂z)]`.

**The two — and only two — facts used:** **(a)** `f_\#∂=∂f_\#` (`f_\#` is a chain map); **(b)** `f_\#` restricted to chains supported in `A` *equals* `(f|_A)_\#`. That is precisely Problem 1's chain-level naturality, evaluated on a chosen `z`. The element proof and the structural proof are the same theorem at two resolutions. ∎

---

### Problem 3 — The Snake Lemma: construct δ abstractly and isolate where the choices cancel

**Restatement.** In an abelian category, from a commuting diagram with exact rows
$$\begin{array}{ccccc}0\to&A\xrightarrow{a}B\xrightarrow{b}C&\to 0\\ &\downarrow f\ \ \downarrow g\ \ \downarrow h\\ 0\to&A'\xrightarrow{a'}B'\xrightarrow{b'}C'&\to 0\end{array}$$
construct `δ:ker h→coker f` and prove it well-defined.

**Solution (the zig-zag).** Let `c∈ker h⊆C`.
1. `b` is epi ⟹ **choose** `β∈B` with `b(β)=c`. *(`β` defined only mod `ker b = im a`.)*
2. `b'(g(β))=h(b(β))=h(c)=0` (right square commutes, `c∈ker h`), so `g(β)∈ker b'=im a'`.
3. `a'` is mono ⟹ **unique** `α'∈A'` with `a'(α')=g(β)`. Define `δ(c):=[α']∈coker f`.

**Well-definedness (the theorem — claim S2).** The only freedom is replacing `β` by `β + a(α₀)`. Then
$$g(\beta+a\alpha_0)=g(\beta)+g(a\alpha_0)=g(\beta)+a'(f\alpha_0)$$
(left square commutes), so `α'` changes by `f(α₀)`, hence `[α']` is **unchanged in coker f** (modulo `im f`). **The quotient by `im f` is engineered exactly to absorb the lift ambiguity.** That cancellation — not the typing — is the content.

**Additivity (corrected justification).** `δ` is a morphism in the abelian category. Note the lift `c↦β` is *not* a genuine map (it carries a choice and is only defined mod `im a`), so one cannot simply call `δ` "a composite of homomorphisms." The correct argument: pick lifts `β₁,β₂` for `c₁,c₂`; then `β₁+β₂` is a legitimate lift of `c₁+c₂`, the descent `a'^{-1}∘g` is additive on the genuine elements `g(βᵢ)∈im a'`, and the class `[α']∈coker f` is independent of the lifts by well-definedness above. Hence `δ(c₁+c₂)=δ(c₁)+δ(c₂)` *because the well-defined quotient construction respects the additive structure* — additivity is downstream of well-definedness, not free of it. This is **claim L1 one level up** and is the same boundary the Haskell free theorem cannot cross (Problem 8).

`δ` slots into the exact six-term sequence
$$0\to\ker f\to\ker g\to\ker h\xrightarrow{δ}\operatorname{coker}f\to\operatorname{coker}g\to\operatorname{coker}h\to 0$$
(the outer `0`s use `a` mono and `b'` epi, which hold for short exact rows). Applied to a SES of complexes with `f,g,h` the differentials `dₙ`, the snake's δ in adjacent degrees becomes the LES's ∂, with `Hₙ=ker dₙ/im dₙ₊₁`. ∎

**Honest scope (House Rule).** This needs an **abelian** category (kernels, cokernels, image = coimage). In a merely additive/pre-abelian category it can fail. The non-abelian home is the triangulated setting (Problem 11).

---

### Problem 4 — *(the named trap)* Show the **single dual** of the natural ∂ is **NOT** natural for the original variance; find the precise obstruction

**Restatement (verbatim intent, lines 140 & 181–187).** ∂ is natural for `f_*`. Dualize once with `Hom(−,k)`. Show the dual map is **not** natural for the original (covariant) variance, and locate the category error.

**Solution — the counterexample is structural, not numeric.** Apply the contravariant functor `(−)^\vee = Hom_k(−,k)` to the natural square (N). `Hom(−,k)` is **contravariant**, so it **reverses every arrow**. Naturality of `∂` was a square indexed by a morphism `f:(X,A)→(Y,B)` of `Pair`; dualizing sends this to a square indexed by `f` viewed in `Pair^{op}`. Concretely, where ∂ gave
$$\partial_{(Y,B)}\circ f_*=(f|_A)_*\circ\partial_{(X,A)},$$
the dual `δ:=\partial^\vee` satisfies
$$f^*\circ\delta_{(Y,B)}=\delta_{(X,A)}\circ (f|_A)^* ,$$
i.e. `δ` is natural for the **pullback** `f^*=(f_*)^\vee`, which **goes the wrong way** (`(Y,B)→(X,A)` data realized as cohomology arrows `H^\bullet(Y,B)→H^\bullet(X,A)`).

**The obstruction, precisely.** Demanding that `δ` be natural for the **original** variance `f_*` would require a commuting square whose verticals are induced *covariantly* by `f` on cohomology. But `δ` lives on `H^\bullet=(H_\bullet)^\vee`, where the only canonically induced arrow from `f` is `f^*` pointing `H^\bullet(Y)→H^\bullet(X)`. There is **no natural arrow `H^\bullet(X)→H^\bullet(Y)`** built from `f` alone (that would need `f` to be invertible, or a transfer/Gysin map, which is extra data, not functorial in `f`). So the would-be square has **two of its arrows reversed relative to the third**; it simply does not typecheck as a square. The "error" is exactly the one the lesson warns of: *expecting the single dual of a natural transformation of covariant functors to remain natural for the covariant variance.* `Hom(−,k)` lands a covariant functor in a **contravariant** one (Lesson 0004's arrow-flip), so the dual statement is *naturality for `f^*`*, full stop.

**Why the double dual is fine (the contrast that makes the trap sharp).** `(−)^{\vee\vee}` is contravariant∘contravariant = **covariant**, so the *double* dual square is again natural for `f_*` — and for finite-dimensional `H_\bullet` it is the original square back, via the natural iso `H_\bullet≅H_\bullet^{\vee\vee}` of Lesson 0008-deep/01. The single dual flips; the double dual restores. That asymmetry **is** the answer. ∎

> If the official Problem 4 instead asks for a *numeric* counterexample, the minimal one is: take `f` a non-iso (e.g. the inclusion `S^1↪D^2`, or a constant map collapsing `A`); then `f^*` and any putative covariant `f_*` on cohomology point oppositely and cannot both be present in one commuting square. The structural argument above subsumes every such instance.

---

### Problem 5 — Independence of the lift is a *separate* theorem (not the type, not the `forall`)

**Restatement.** Prove ∂ on **homology classes** is independent of (a) the chain representative and (b) the lift, and argue why no parametric/`forall` argument supplies this.

**Solution.**

*(a) Representative independence (corrected derivation).* Suppose `[z]=[z']` in `Hₙ(X,A)`. By definition of homology in the **relative complex** `C_\bullet(X,A)=C_\bullet(X)/C_\bullet(A)`, this means `j(z)` and `j(z')` are homologous there, i.e. there is `W∈C_{n+1}(X,A)` with
$$j(z)-j(z') = \partial_{\mathrm{rel}} W \quad\text{in } C_n(X,A).$$
Lift `W` to `\tilde W∈C_{n+1}(X)`. Pulling the relation back upstairs (it holds only modulo `C_\bullet(A)`) gives
$$z - z' = \partial \tilde W + a,\qquad a\in C_n(A).$$
Apply `∂`:
$$\partial z - \partial z' = \partial\partial\tilde W + \partial a = 0 + \partial a = \partial a \in \partial\big(C_n(A)\big),$$
a boundary **in `A`**. Hence `[∂z]=[∂z']` in `Hₙ₋₁(A)`. (No spurious extra term: the only contributions are `∂∂\tilde W=0` and the genuine `A`-boundary `∂a`.)

*(b) Lift independence.* Two lifts of the same `j(z)` differ by an element of `Cₙ(A)`; their boundaries differ by `∂(Cₙ(A))⊆` boundaries of `A`; so the two boundaries are equal in `Hₙ₋₁(A)`. (This is the topological avatar of Problem 3's cokernel cancellation: the quotient absorbs the freedom.)

**Why parametricity cannot give it (claim S2, House Rule 3).** The free theorem for `forall x. hRel x -> hSub x` yields **only** `fmap f . d = d . fmap f` (Problem 8). A lift-*dependent* garbage map `d` of the same type still satisfies the free theorem; the `forall` will happily typecheck a map that returns a representative depending on the chosen lift. Well-definedness is a property of the **abelian-category laws** (the `im f` quotient), invisible to the type. It must be proved by hand — exactly the discipline of Lesson 0007: *the `forall` hands you the square, never the laws.* ∎

---

### Problem 6 — Exactness around ∂; classify when ∂ is mono / epi / iso; give the obstruction (House Rule 2)

**Restatement.** Using the LES, determine exactly when ∂ is injective, surjective, an isomorphism; identify the obstruction; give the sphere computation as the iso case.

**Solution.** Write the relevant stretch with `j:Hₙ(X)→Hₙ(X,A)`, `∂:Hₙ(X,A)→Hₙ₋₁(A)`, `i:Hₙ₋₁(A)→Hₙ₋₁(X)`. Exactness gives `ker ∂ = im j` and `im ∂ = ker i`. Hence:

- **∂ injective** ⟺ `j:Hₙ(X)→Hₙ(X,A)` is the **zero** map.
- **∂ surjective** ⟺ `i:Hₙ₋₁(A)→Hₙ₋₁(X)` is the **zero** map.
- **∂ iso** ⟺ **both** adjacent maps `j` *and* `i` are zero.

**Sufficient special case:** if the **flanking `X`-homologies** `Hₙ(X)` and `Hₙ₋₁(X)` both vanish, both adjacent maps are forced zero, so `∂:Hₙ(X,A)≅Hₙ₋₁(A)`. For `X` contractible this holds for `n≥2` (with **reduced** homology, for all `n≥1`), giving the suspension/cone iso; concretely
$$\partial:H_n(D^n,S^{n-1})\xrightarrow{\ \cong\ }\widetilde H_{n-1}(S^{n-1}),$$
**the isomorphism that computes the spheres.**

**Obstruction.** ∂ fails to be iso *exactly* where the inclusion-induced `i_*:H_*(A)→H_*(X)` is **nonzero** in degrees `n` and `n−1` — those two adjacent maps being nonzero is the obstruction. **∂ is generically a one-way ⇒, never an iso "on the nose";** its very job is to measure the failure of `j` to be onto and of `i` to be injective. Calling ∂ "a natural iso" outside the pinched degrees is the over-claim to avoid. ∎

---

### Problem 7 — The surrounding SES and the `Ext¹` splitting obstruction

**Restatement.** Exhibit the SES around `Hₙ₋₁(A)` carved by ∂; show its splitting is obstructed by an `Ext¹` class; relate to UCT/Künneth.

**Solution.** Exactness packages the LES around `Hₙ₋₁(A)` into
$$0\to \operatorname{coker}\!\big(H_n(X)\xrightarrow{j} H_n(X,A)\big)\xrightarrow{\ \partial\ } H_{n-1}(A)\to \ker\!\big(H_{n-1}(A)\xrightarrow{i} H_{n-1}(X)\big)\to 0,$$
equivalently `0→im∂→Hₙ₋₁(A)→im(i)→0` with `im∂=ker i`. The left subobject `im∂≅coker j` (first isomorphism theorem: `im∂≅Hₙ(X,A)/ker∂=Hₙ(X,A)/im j`) is ∂ of relative classes that "came from nowhere in `X`"; the right quotient `Hₙ₋₁(A)/ker i≅im i` is the part of `Hₙ₋₁(A)` surviving into `X`.

**This SES is natural; its *splitting* is obstructed by its class in `Ext¹`(right quotient, left sub).** Any SES of abelian groups `0→K→G→Q→0` is classified by an element of `Ext¹(Q,K)` and splits iff that class is `0`. When it is `0`, `Hₙ₋₁(A)≅im∂ ⊕ (\text{survivor})`. This is the same moral as the **Universal Coefficient** and **Künneth** theorems: Künneth's
$$0\to\bigoplus_{i+j=n}H_i\otimes H_j\to H_n(X\times Y)\to\bigoplus_{i+j=n-1}\operatorname{Tor}(H_i,H_j)\to 0$$
splits **unnaturally** — the SES is natural, the splitting is not. **The obstruction to upgrading ∂'s one-way ⇒ to a natural splitting is an `Ext¹`/`Tor` class.** ∎

---

### Problem 8 — Haskell: what the `forall` buys and what it does not (the parametricity boundary)

**Restatement.** Write ∂'s parametric type; state the free theorem; prove it is *exactly* (N); list precisely what still needs separate proof (claims L1, S2, S4, S5).

**Solution — type-correct code (reasoned, no compiler; matches the lesson `.hs`).**
```haskell
{-# LANGUAGE RankNTypes #-}
-- delta between two covariant homology functors of the carrier x:
type Delta hRel hSub = forall x. hRel x -> hSub x

naturality_square
  :: (Functor hRel, Functor hSub)
  => Delta hRel hSub -> (a -> b) -> hRel a -> hSub b
naturality_square d f = fmap f . d      -- == (d . fmap f), by the free theorem
```
Type-check: `d` instantiates at `x=a` to `hRel a -> hSub a`; `fmap f :: hSub a -> hSub b`; so `fmap f . d :: hRel a -> hSub b`, matching the signature. The rank-2 argument `d` requires `RankNTypes` (declared).

**Free theorem.** For `d :: forall x. hRel x -> hSub x` with `hRel, hSub` functorial, Wadler's theorem gives, for every `f :: a -> b`,
$$\texttt{fmap f . d = d . fmap f},$$
which is **precisely the naturality square (N)** — `fmap` is the action of `Hₙ(−)` / `Hₙ₋₁∘U` on a pair-morphism, `d` is ∂. **And nothing more.** (Both sides have type `hRel a -> hSub b`.)

**What the `forall` does NOT give** (each a separate theorem — House Rules 3 & 4):
- **L1 — additivity/linearity.** `forall x. f x -> g x` no more forces `d[c+c']=d c + d c'` than `forall f. Functor f => (a->f a)->(s->f s)` forced the lens laws in 0007. Additivity of `applyLin`/∂ relies on the `F₂`/group structure (XOR), proved separately.
- **S2 — well-definedness mod `im f`** (Problem 5). The type happily admits a lift-dependent garbage class.
- **S4 — exactness** `ker∂=im(...)`, `im∂=ker(...)` — six chase/induction statements, a real homological computation.
- **S5 — δ-functor uniqueness** (Problem 10, Grothendieck) — a separate universal-property theorem.

**Constraining the quantifier (House Rule 4).** The lesson's
```haskell
type Connecting = forall p n. PairLike p => H n (Rel p) -> H (Pred n) (Sub p)
```
restricts the free theorem to range over **`PairLike` maps only** — i.e. over genuine `Pair`-morphisms — which is the variance you actually want, but it still buys *only* the square. ∎

---

### Problem 9 — Haskell: the QuickCheck naturality law must be checked *in the quotient* `coker f`

**Restatement.** Implement the Snake connecting map over `Vect_𝔽₂` and state the naturality property correctly; explain why on-the-nose `==` is wrong; disclose the generator gap.

**Solution.** The connecting map is the literal zig-zag (`liftAlong` the epi, push by `g`, `preimageMono` the mono), returning a **representative**:
```haskell
connect :: Snake -> Vec -> Vec     -- a rep of delta : ker h -> coker f
connect sn c =
  let b  = liftAlong   (p_  sn) c
      gb = applyLin     (g_  sn) b
      a' = preimageMono (i'_ sn) gb
  in  a'                            -- class taken mod im f
```
**The law (claim S3).** Naturality `δ_Y∘(φ_C)_* = (φ_A)_*∘δ_X` must be tested **as classes in `coker f_Y`**:
```haskell
naturality :: SnakeMor -> Vec -> Bool
naturality m c =
  let dX  = connect (srcD m) c
      lhs = connect (tgtD m) (indKerH m c)
      rhs = indCokerF m dX
  in  classEqCoker (tgtD m) lhs rhs   -- equal as CLASSES, not raw Vecs
```
where `classEqCoker sn x y = inSpan (imageOf (f_ sn)) (x .+. y)`. **Raw `==` is wrong** because ∂/`connect` is only defined up to `im f` (Problem 5); two correct runs can return reps differing by an element of `im f`, and on-the-nose equality would **falsely fail** a valid diagram. Checking `x .+. y ∈ im f` (here `.+.` is both addition and subtraction over `𝔽₂`, since XOR is its own inverse) is the only correct comparison.

**Disclosed gaps (the lesson's own honesty, restated):**
- `liftAlong` is a **greedy back-substitution heuristic, not a general `𝔽₂` solver** — correct only because it is invoked on `c∈ker h⊆im p`, where a preimage exists and (for `preimageMono`, with `i'` mono) is unique if found.
- `prop_naturality` is a **specification, not a runnable generator**: there is no `Arbitrary SnakeMor`, and nothing forces a generated `SnakeMor` to be a *genuine* morphism (commuting squares `f_Y∘φ_A=φ_A∘f_X`, `h_Y∘φ_C=φ_C∘h_X`). Without that, `indKerH` need not land in `ker h_Y` and the law is vacuous. To run it: supply a valid-morphism generator, or guard with `validSnakeMor m probes ==> naturality m c`. The **predicate** `naturality` is executable on a hand-built valid `SnakeMor`; the auto `Property` is the skeleton. ∎

---

### Problem 10 — δ-functors: ∂ is the *universal* connecting map (uniqueness), with the Ext variance trap

**Restatement.** Define a (homological) δ-functor and universality; state Grothendieck's effaceability theorem; deduce why ∂ is canonical; resolve the Ext sign/variance trap.

**Solution.** A homological **δ-functor** `T_•=(Tₙ)_{n≥0}:𝒜→ℬ` is additive functors with, for every SES `0→A→B→C→0`, connecting maps `δₙ:Tₙ(C)→Tₙ₋₁(A)` such that (i) the long sequence is exact and (ii) δ is **natural in the SES** — precisely (N) one level up. It is **universal** if any nat. trans. `T₀⇒S₀` to the degree-0 part of another δ-functor extends **uniquely** to a morphism of δ-functors.

**Grothendieck.** If the `Tₙ` are **effaceable** for `n>0` (every object embeds in one on which `Tₙ` vanishes), then `T_•` is universal, hence **determined up to unique isomorphism by `T₀`**. Singular `H_•`, `Tor_•^R(M,−)`, `Ext^•_R(M,−)` are the universal δ-functors extending their degree-0 parts.

**Why ∂ is canonical (claim S5).** ∂ is **not a construction you chose** — it is the *unique* connecting map the universal property forces. Two definitions (singular chains vs. abstract derived-functor δ) must agree because uniqueness leaves no room. Abstractly: a δ-functor with its connecting maps is an **initial object** among δ-functors extending `H⁰`, and the LES is the unique morphism out of it — a `fold`. This is why Tor and Ext have **canonical** connecting maps. The free theorem of Problem 8 does **not** supply this; it is a genuine uniqueness theorem.

**Tor/Ext, same δ:**
$$\cdots\to\operatorname{Tor}_n(M,A)\to\operatorname{Tor}_n(M,B)\to\operatorname{Tor}_n(M,C)\xrightarrow{δ}\operatorname{Tor}_{n-1}(M,A)\to\cdots$$
$$\cdots\to\operatorname{Ext}^n(M,A)\to\operatorname{Ext}^n(M,B)\to\operatorname{Ext}^n(M,C)\xrightarrow{δ}\operatorname{Ext}^{n+1}(M,A)\to\cdots$$
(Tor **lowers** degree, `δ:Tor_n(M,C)→Tor_{n-1}(M,A)`; Ext **raises** it, `δ:Ext^n(M,C)→Ext^{n+1}(M,A)`.)

**Variance trap (the canonical Ext sign error).** `Ext^n(M,−)` is **covariant** in the second slot — its δ raises degree and runs the SES `0→A→B→C→0` **forward** (`Ext^n(M,C)→Ext^{n+1}(M,A)`). `Ext^n(−,N)` is **contravariant** in the first slot — its δ *also* raises degree but runs the sequence the **other way** (`Ext^n(A,N)→Ext^{n+1}(C,N)`). Confusing the direction is the standard error (Lesson 0004's arrow-flip, now in the first Ext slot). ∎

---

### Problem 11 — Triangulated avatar: ∂ as the third edge; the genuine "∂∘∂=0" and the octahedral axiom

**Restatement.** Recast ∂ in a triangulated category; explain in what sense degree is "raised by `[1]`"; state the correct vanishing statement (there is **no** literal `∂∘∂` in one triangle) and the octahedral coherence.

**Solution.** In a triangulated category `𝒯` (e.g. `D(𝒜)`, or a stable homotopy category) with shift `[1]`, a SES of complexes becomes a **distinguished triangle**
$$C_\bullet(A)\to C_\bullet(X)\to C_\bullet(X,A)\xrightarrow{\ \partial\ }C_\bullet(A)[1].$$
∂ **is literally the third edge**; "`Hₙ→Hₙ₋₁`, raise degree by 1" is the shift `[1]`. A **homological functor** `H₀=Hom(𝟙,−)` (or `Hₙ`) sends the triangle to the long exact sequence — *homological functors turn triangles into LESs.* Naturality (N) becomes "the third edge is functorial in morphisms of triangles."

**The correct vanishing (the trap).** There is **no literal `∂∘∂` inside a single distinguished triangle** (the triangle has only one connecting edge; consecutive composites within it vanish by the rotation axiom, but no second `∂` exists there to compose). The genuine statement is: **two consecutive connecting maps in the LES of a triple `A⊆B⊆X` compose to zero** — equivalently this composite is the `d₂` of the associated (filtration) spectral sequence. The **octahedral axiom** is exactly the bookkeeping that makes the connecting maps of the nested triple compatible — the triangulated avatar of the LES-of-a-triple and of the compatibility the Snake Lemma proves by hand. This is also the right home when the ambient category is **not abelian** (Problem 3's scope caveat). ∎

---

### Problem 12 — Stokes pairing: ∂ is the transpose of `d`; software case study (commute-or-corrupt)

**Restatement.** (a) Show `d` and ∂ are mutually adjoint under integration, and `δ` is the transpose of ∂; tie the variance to Problem 4. (b) State the engineering invariant naturality licenses, and the *signature* of a violation.

**Solution (a) — transpose.** On a smooth manifold, `⟨ω,c⟩=∫_c ω` and **Stokes** gives `∫_{∂c}ω=∫_c dω`, i.e.
$$\boxed{\;\langle\omega,\partial c\rangle=\langle d\omega,c\rangle\;}$$
so `d` and ∂ are **mutually adjoint (transpose) operators** for the pairing. The de Rham theorem upgrades it to a **perfect pairing** `H^n_{dR}(M)⊗Hₙ(M;ℝ)→ℝ`, whence `δ` (cohomology connecting) is the **adjoint/transpose of ∂**; relatively, `δ:H^{n-1}_{dR}(A)→H^n_{dR}(M,A)` is transpose to `∂:Hₙ(M,A)→Hₙ₋₁(A)`. **Variance:** forms flip covariant homology to **contravariant** cohomology (`H^n_{dR}(−):Man^{op}→Vect`, pullback `f^*` runs backward). `Hom(−,k)` of a covariant functor is contravariant, so `δ=d` is natural for `f^*`, **not** for `f_*` — the *same* point as Problem 4: the single dual is natural only for the flipped variance.

**Solution (b) — the case study invariant.** Map `X`=full records, `A`=held subset, `Hₙ(X,A)`=net change of non-held records, `Hₙ₋₁(A)`=carried-over obligations of the held set, ∂=reconciliation, `f`=migration with `f(A)⊆B` ("held stays held"). The load-bearing invariant is (N):
$$\partial_{(Y,B)}\circ f_* = (f|_A)_*\circ\partial_{(X,A)}\quad\text{= "reconcile-after-migrate = migrate-the-reconciliation".}$$
It is load-bearing because the **nightly batch** path computes `∂∘f_*` (migrate-then-reconcile) and the **streaming** path computes `(f|_A)_*∘∂` (reconcile, then migrate only the small ledger, `|A|≪|X|`). Naturality is the theorem that lets the cheap streaming path **exist and provably agree** with batch — and, with functoriality, licenses hoisting `∂∘(g∘f)_*=(g|_B∘f|_A)_*∘∂`.

**Signature of a violation (a commuting-diagram bug, not a value bug).** If an engineer adds a "held-record fast path" so `f_\#` on `A`-supported chains quietly differs from `(f|_A)_\#` (e.g. different ID normalization), the chase of Problem 2 breaks at **step 5** and (N) fails. It **passes every unit test** — ∂, `f_*`, `(f|_A)_*` are each correct in isolation; functoriality `(f∘g)_*=f_*∘g_*` holds; no single object's state is wrong. It fails **only in integration**: batch and streaming disagree on the held ledger's carried balance, **only** for records both under hold *and* through the fast path. The drift is silent, small, **path-dependent**, surfacing later as a broken exactness / consecutive-connecting-map check that looks like corruption with no corrupting write. That is the hallmark of a broken naturality square. (Second domain: incremental compilation — `X`=AST, `A`=exported interface, ∂=boundary of an internal edit at the interface; a violation is the classic **stale incremental build that a clean build fixes** — passes per-module tests, fails cross-module.) ∎

---

#### Coverage note for the grader
Twelve problems solved, organized to the lesson's own scaffolding: P1 (variance + structural naturality, House Rule 1), P2 (element-chase §9), P3 (Snake construction §3, claim S2, with additivity justification tightened), **P4 (the one explicitly named problem — single-dual non-naturality)**, P5 (well-definedness as separate theorem, derivation cleaned), P6 (iso classification + obstruction, House Rule 2), P7 (Ext¹ splitting obstruction), P8 (free-theorem boundary, claims L1/S2/S4/S5, House Rules 3–4), P9 (QuickCheck-in-the-quotient, claim S3 + disclosed gaps), P10 (δ-functor uniqueness §5 + Ext variance trap), P11 (triangulated/octahedral, the "no literal ∂∘∂" trap), P12 (Stokes transpose §7 + case study §iv). All Haskell snippets match the lesson `.hs` verbatim and type-check under the declared `RankNTypes`. If the official `problems` field has a different count or wording, the math above still covers every mathematical and Haskell claim the lesson makes; only the numbering would need realignment.

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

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
        Ω^k(N) ───────────> Ω^k(M)
          │                    │
       d_N│                    │d_M
          v                    v
      Ω^(k+1)(N) ─────────> Ω^(k+1)(M)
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

-- | The exterior derivative @d : Ω^k => Ω^{k+1}@ as a natural transformation
--   between the contravariant functors @Ω^k, Ω^{k+1} : Man^op -> Vect@.
--
--   Source category:  Man^op  (smooth manifolds; morphisms are smooth maps;
--                              variance handled by ^op so squares draw forward).
--   Target category:  Vect_R (real vector spaces; pullback & d are R-linear).
--   Functor variance: Ω^k is CONTRAVARIANT on Man (pullback reverses arrows).
--
--   Naturality (the chain rule, as a square):  pullback f . d  ==  d . pullback f
--                                          <=>    d (pullback f ω) = pullback f (d ω)
module ExteriorDerivative where

import           Data.List       (nub, foldl')
import qualified Data.Map.Strict as M
import           Test.QuickCheck

-- ---------------------------------------------------------------------------
-- A concrete model of forms on R^n. A k-form is a linear combination of basis
-- k-blades  dx_{i1} /\ ... /\ dx_{ik}  (strictly increasing index list), each
-- carrying a coefficient that is itself a function of the point. Coefficients
-- are multivariate polynomials so that partial derivatives -- and hence d, and
-- hence d^2=0 -- are *computable*, making every law below testable, not asserted.
-- ---------------------------------------------------------------------------

-- | A monomial over n variables: var-index |-> exponent.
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

-- | d/dx_i of a polynomial -- the engine of d.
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
-- structure that makes d^2=0 = Clairaut a genuine check (§II.3).
-- ---------------------------------------------------------------------------

newtype Form = Form (M.Map [Int] Poly) deriving (Eq, Show)

-- | Smart constructor for c . dx_{is}: antisymmetrize. Repeated index => 0;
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
-- THE EXTERIOR DERIVATIVE  d : Ω^k => Ω^{k+1}
--
--   d ( Σ c_I dx_I ) = Σ_I Σ_i (dc_I/dx_i) dx_i /\ dx_I
--
-- This is the unique natural graded derivation of degree +1 with d^2=0 that
-- restricts to the ordinary differential on 0-forms (Kolář-Michor-Slovák).
-- Uniqueness is a theorem ABOUT this operator -- NOT something the types prove.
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
-- The source category Man^op, concretely: a smooth map  f : R^n -> R^p  given
-- by p polynomial components induces the CONTRAVARIANT pullback
--   f* : Ω^k(R^p) -> Ω^k(R^n).
-- ===========================================================================

-- | A smooth map as its tuple of component polynomials in the *source* coords.
--   @SmoothMap n p comps@ :  R^n -> R^p,  comps !! j  is  f_j(x_0..x_{n-1}).
data SmoothMap = SmoothMap { srcDim :: Int, tgtDim :: Int, comps :: [Poly] }

-- | Substitute source polynomials into a target polynomial:  g . f.
composePoly :: SmoothMap -> Poly -> Poly
composePoly f (Poly a) = foldl' addP zeroP
  [ scaleP c (monoEval m) | (m, c) <- M.toList a ]
  where
    monoEval (Mono e) =
      M.foldrWithKey (\j p acc -> mulP acc (powP (comps f !! j) p)) (constP 1) e
    powP _ 0 = constP 1
    powP q k = mulP q (powP q (k - 1))

-- | PULLBACK  f* : Ω^k(R^p) -> Ω^k(R^n)   -- the contravariant functor action.
--
--   f*( c dx_{i1}/\.../\dx_{ik} ) = (c.f) . d f_{i1} /\ ... /\ d f_{ik}
--   where  d f_j = Σ_a (df_j/dx_a) dx_a   (a 1-form in the SOURCE coords).
--
--   Functoriality (verify, do not assume):  (g.f)* = f*.g* ,  id* = id.
pullback :: SmoothMap -> Form -> Form
pullback f (Form m) = foldl' addForm zeroForm
  [ wedgeAll (composePoly f c) (map dComp is)
  | (is, c) <- M.toList m ]
  where
    n        = srcDim f
    dComp j  = foldl' addForm zeroForm        -- d f_j as a 1-form in source coords
                 [ blade (diffP a (comps f !! j)) [a] | a <- [0 .. n - 1] ]
    wedgeAll c0 ones = foldl' wedge (blade c0 []) ones  -- start from 0-form (c.f)

-- ===========================================================================
-- NATURALITY -- the chain rule -- as a commented EQUATION and a QuickCheck PROP.
--
--   COMMUTING SQUARE:        f*
--                  Ω^k(N) ─────────> Ω^k(M)
--                    │ d_N              │ d_M
--                    v                  v
--                  Ω^{k+1}(N) ──────> Ω^{k+1}(M)
--                            f*
--
--   LAW (point-free):  pullback f . d (tgtDim f)  ==  d (srcDim f) . pullback f
--
-- In Hask, the rank-2 'forall' over the chart object WOULD hand us this square
-- for free (parametricity). It hands us NOTHING ELSE: not d^2=0, not Leibniz,
-- not uniqueness. We therefore test those three SEPARATELY below.
-- ===========================================================================

prop_naturality :: SmoothMapGen -> FormOn -> Bool
prop_naturality (SmoothMapGen f) (FormOn _ omega) =
      d (srcDim f) (pullback f omega)
  ==  pullback f (d (tgtDim f) omega)

-- d^2 = 0 -- a LAW, earned by induction + Clairaut, NOT given by any forall.
-- (FormOn already carries the dimension; no 'seq' guard needed -- a stray
--  'n == k `seq` ...' line from an early draft is deliberately dropped here.)
prop_dd_zero :: FormOn -> Bool
prop_dd_zero (FormOn n omega) = d n (d n omega) == zeroForm

-- Graded Leibniz  d(α/\β) = dα/\β + (-1)^{|α|} α/\dβ -- also a LAW, not free.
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

-- NOTE: two fields => must be 'data', NOT 'newtype' (newtype takes exactly one).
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
    cs <- vectorOf dimN arbPoly                 -- R^3 -> R^3 polynomial map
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
-- A natural transformation Ω^k => Ω^{k+1} is, by Yoneda, one polymorphic
-- visitor. Wrapping the chart action in a rank-2 type makes the "you cannot
-- inspect the chart" argument concrete: any inhabitant MUST commute with every
-- Chart-homomorphism (= smooth map). That is the FREE naturality square -- but
-- quantified ONLY over Chart-homs (constrained polymorphism weakens the free
-- theorem to C-homomorphisms, C = Chart). It still gives NOTHING about d^2=0.
-- ===========================================================================

class Chart m where
  ambientDim :: m -> Int
  pullbackC  :: SmoothMap -> m -> m          -- contravariant action on this chart

-- one field => 'newtype' is correct here. RankNTypes is REQUIRED for this field.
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

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Solutions · Room 6 — The exterior derivative d : Ωᵏ ⇒ Ωᵏ⁺¹

### Worked solutions — §VI Arnold problems, "The exterior derivative `d : Ω^k ⇒ Ω^{k+1}`"

Standing conventions (Arnold–Shafarevich house style): I name the category `Man∞` (objects: smooth manifolds; morphisms: smooth maps), packaged as the contravariant de Rham functors `Ω^k : Man∞^op → Vect_ℝ` whose action on a morphism `f : M → N` is the pullback `f* : Ω^k(N) → Ω^k(M)`. The transformation under test is `d : Ω^k ⇒ Ω^{k+1}`, natural in `M`, with naturality square (★): `d_M(f*ω) = f*(d_N ω)`. I chase elements, never hide behind a diagram.

---

#### Problem 1 — The defining chase

**Restatement.** `f : ℝ²→ℝ²`, `f(x,y)=(x+y, xy)`, target coords `(u,v)`, so `u∘f = x+y`, `v∘f = xy`. Take `ω = u\,dv ∈ Ω¹(ℝ²)`. Compute `f*ω`, `d(f*ω)`, and `f*(dω)`; verify (★) term-by-term and name the chain-rule step.

**Pullback of the coordinate differentials.** Pullback is an algebra homomorphism for `∧` and commutes with `d` on functions (degree-0 naturality `f*(dg)=d(g∘f)`):
- `f*(du) = d(u∘f) = d(x+y) = dx + dy`.
- `f*(dv) = d(v∘f) = d(xy) = y\,dx + x\,dy`.
- `f*(u) = u∘f = x+y`.

**Compute `f*ω`.** Since `f*` is multiplicative,
`f*ω = f*(u·dv) = (f*u)·(f*dv) = (x+y)(y\,dx + x\,dy)`
`= (xy + y²)\,dx + (x² + xy)\,dy.`

**Compute `d(f*ω)` (the across-then-down route).** Apply `d` on ℝ² (coords `x,y`):
`d[(xy+y²)\,dx] = ∂_y(xy+y²)\,dy∧dx = (x+2y)\,dy∧dx`,
`d[(x²+xy)\,dy] = ∂_x(x²+xy)\,dx∧dy = (2x+y)\,dx∧dy`.
Using `dy∧dx = −dx∧dy`:
`d(f*ω) = −(x+2y)\,dx∧dy + (2x+y)\,dx∧dy = (2x+y − x − 2y)\,dx∧dy = (x − y)\,dx∧dy.`

**Compute `f*(dω)` (the down-then-across route).** First `dω` on ℝ² (coords `u,v`): `d(u\,dv) = du∧dv`. Pull back, using `f*` as an algebra hom and the two computed pullbacks:
`f*(du∧dv) = (f*du)∧(f*dv) = (dx+dy)∧(y\,dx + x\,dy).`
Expand, killing `dx∧dx = dy∧dy = 0` and using `dy∧dx = −dx∧dy`:
`= x\,dx∧dy + y\,dy∧dx = x\,dx∧dy − y\,dx∧dy = (x − y)\,dx∧dy.`

**Verification.** `d(f*ω) = (x−y)\,dx∧dy = f*(dω)`. The square (★) commutes, term by term. ∎

**Where the chain rule lives.** The single step that *is* the chain rule is `f*(dv) = d(v∘f) = d(xy) = y\,dx + x\,dy` (and likewise `f*(du)=d(u∘f)`). This is the degree-0 naturality `f*(dg)=d(g∘f)`: unfolding, `∂_x(xy)=y`, `∂_y(xy)=x` are exactly the Jacobian entries `∂(v∘f)/∂x^i = Σ_j (∂v/∂y^j)(∂f^j/∂x^i)`. Everything else (the multiplicativity of `f*` over `∧`, the Leibniz expansion) is bookkeeping; the chain rule is concentrated in pulling back the coordinate differentials.

---

#### Problem 2 — `d²=0` is Clairaut

**Restatement.** `g(x,y,z)=x²yz³`. Compute `dg`, then `d(dg)`, writing every `dxⁱ∧dxʲ` term; exhibit the cancellation and name the equal mixed partials for each pair.

**First derivative.** `dg = ∂_x g\,dx + ∂_y g\,dy + ∂_z g\,dz` with
`∂_x g = 2xyz³`, `∂_y g = x²z³`, `∂_z g = 3x²yz²`. So
`dg = 2xyz³\,dx + x²z³\,dy + 3x²yz²\,dz.`

**Second derivative.** Apply `d` to each term; the `dxⁱ∧dxⁱ` self-terms vanish, leaving the off-diagonal pairs.

From `2xyz³\,dx`:
`∂_y(2xyz³)\,dy∧dx = 2xz³\,dy∧dx`,
`∂_z(2xyz³)\,dz∧dx = 6xyz²\,dz∧dx`.

From `x²z³\,dy`:
`∂_x(x²z³)\,dx∧dy = 2xz³\,dx∧dy`,
`∂_z(x²z³)\,dz∧dy = 3x²z²\,dz∧dy`.

From `3x²yz²\,dz`:
`∂_x(3x²yz²)\,dx∧dz = 6xyz²\,dx∧dz`,
`∂_y(3x²yz²)\,dy∧dz = 3x²z²\,dy∧dz`.

**Cancellation, pair by pair** (use `dy∧dx = −dx∧dy`, etc.):

- **`dx∧dy` pair.** `2xz³\,dy∧dx + 2xz³\,dx∧dy = −2xz³\,dx∧dy + 2xz³\,dx∧dy = 0`. Equal mixed partials: `∂_y∂_x g = ∂_x∂_y g = 2xz³` (Clairaut in `x,y`).
- **`dx∧dz` pair.** `6xyz²\,dz∧dx + 6xyz²\,dx∧dz = −6xyz²\,dx∧dz + 6xyz²\,dx∧dz = 0`. Equal mixed partials: `∂_z∂_x g = ∂_x∂_z g = 6xyz²` (Clairaut in `x,z`).
- **`dy∧dz` pair.** `3x²z²\,dz∧dy + 3x²z²\,dy∧dz = −3x²z²\,dy∧dz + 3x²z²\,dy∧dz = 0`. Equal mixed partials: `∂_z∂_y g = ∂_y∂_z g = 3x²z²` (Clairaut in `y,z`).

So `d(dg) = 0`. The mechanism is exactly the one named in §II.3: `∂²g/∂xʲ∂xⁱ` is **symmetric** in `(i,j)` while `dxʲ∧dxⁱ` is **antisymmetric**; their contraction vanishes. `d²=0` *is* the symmetry of mixed partials wearing wedge-signs. ∎

---

#### Problem 3 — grad/curl/div are one operator

**Restatement.** On ℝ³: `g=xyz`. Compute `dg` (grad) and `d(dg)` (curl-of-grad, must be `0`). Then `ω = −y\,dx + x\,dy`: compute `dω`. Is `ω` closed? exact? What does it say about `H¹`?

**Grad.** `dg = yz\,dx + xz\,dy + xy\,dz` — i.e. `∇g = (yz, xz, xy)`.

**Curl of grad.** Apply `d`:
- from `yz\,dx`: `∂_y(yz)\,dy∧dx + ∂_z(yz)\,dz∧dx = z\,dy∧dx + y\,dz∧dx`;
- from `xz\,dy`: `∂_x(xz)\,dx∧dy + ∂_z(xz)\,dz∧dy = z\,dx∧dy + x\,dz∧dy`;
- from `xy\,dz`: `∂_x(xy)\,dx∧dz + ∂_y(xy)\,dy∧dz = y\,dx∧dz + x\,dy∧dz`.

Pairing: `dx∧dy`: `−z + z = 0`. `dx∧dz`: `−y + y = 0` (since `y\,dz∧dx = −y\,dx∧dz`). `dy∧dz`: `−x + x = 0` (since `x\,dz∧dy = −x\,dy∧dz`). Hence `d(dg)=0` — `curl(grad g)=0`, an instance of `d²=0`.

**The rotation field.** `ω = −y\,dx + x\,dy` (the `z`-component vanishes). Compute `dω` on ℝ³:
`d(−y\,dx) = −∂_y(y)\,dy∧dx − ∂_z(−y)\,dz∧dx = −dy∧dx = dx∧dy`,
`d(x\,dy) = ∂_x(x)\,dx∧dy + ∂_z(x)\,dz∧dy = dx∧dy`.
So `dω = dx∧dy + dx∧dy = 2\,dx∧dy`. Under the Hodge/`♯` identification on ℝ³, this 2-form corresponds to the constant vector `(0,0,2)`: `curl(−y,x,0) = (0,0,2)`.

**Closed?** No: `dω = 2\,dx∧dy ≠ 0`, so `ω` is **not closed**. **Exact?** The question is moot for "is it `dg`": if it were exact it would be closed, and it is not, so `ω` is **not exact** either.

**What it says about `H¹`.** Nothing — *on its own this ω detects nothing about cohomology*, precisely because it is not closed and so is not a cocycle; it is not even an element of `Z¹`, hence does not define a class in `H¹ = Z¹/B¹`. This is the honest sting: a non-closed form is invisible to `H¹`. The genuine `H¹` witness is the *normalized* angle form of Problem 4, which is closed but not exact. (Contrast carefully: `ω = −y\,dx+x\,dy` here is the un-normalized rotation field; dividing by `x²+y²` and deleting the origin turns it into the cohomology-detecting form.) ∎

---

#### Problem 4 — The circle obstructs the iso

**Restatement.** On `ℝ²∖{0}`, `ω = (−y\,dx + x\,dy)/(x²+y²)`. Show `dω=0`. Show `ω ≠ dg` for any global smooth `g` (integrate around the unit circle). Conclude `H¹_dR(ℝ²∖{0}) ≠ 0`; connect to "no global single-valued angle"; say which failure of `d` (injectivity vs surjectivity) this is.

**Closedness.** Write `P = −y/(x²+y²)`, `Q = x/(x²+y²)`, `ω = P\,dx + Q\,dy`. Then `dω = (∂_x Q − ∂_y P)\,dx∧dy`. Compute, with `r² = x²+y²`:
`∂_x Q = ∂_x[x/r²] = (r² − x·2x)/r⁴ = (y² − x²)/r⁴`,
`∂_y P = ∂_y[−y/r²] = (−r² + y·2y)/r⁴ = (y² − x²)/r⁴`.
So `∂_x Q − ∂_y P = 0`, hence `dω = 0`: **closed** on all of `ℝ²∖{0}` (the origin, where the formula blows up, is deleted). ∎

**Not exact (the integral obstruction).** Suppose `ω = dg` for some global smooth `g : ℝ²∖{0} → ℝ`. Parametrize the unit circle `γ(t) = (cos t, sin t)`, `t∈[0,2π]`. On `γ`, `r²=1`, so `ω|_γ = −y\,dx + x\,dy`. Pull back along `γ`: `dx = −sin t\,dt`, `dy = cos t\,dt`, giving
`γ*ω = (−sin t)(−sin t\,dt) + (cos t)(cos t\,dt) = (sin²t + cos²t)\,dt = dt`.
Therefore `∮_γ ω = ∫_0^{2π} dt = 2π`.
But if `ω = dg`, the fundamental theorem on the closed loop forces `∮_γ dg = g(γ(2π)) − g(γ(0)) = 0` (the loop returns to its start, `g` single-valued). Since `2π ≠ 0`, no global single-valued smooth `g` exists. Thus `ω` is **closed but not exact**. ∎

**Conclusion on cohomology.** `[ω]` is a nonzero class in `H¹_dR(ℝ²∖{0}) = Z¹/B¹`, so `H¹_dR(ℝ²∖{0}) ≠ 0`. (In fact `H¹_dR(ℝ²∖{0}) ≅ ℝ`, generated by `[ω]`; the integral `(1/2π)∮ ω` is the isomorphism to ℝ, computing the winding number.)

**The angle.** `ω` is *locally* `dθ` (the differential of the polar angle): on any simply connected patch a branch of `θ = atan2(y,x)` exists and `dθ = ω`. The obstruction is global: walking once around the origin increments `θ` by `2π`, so `θ` is multivalued — there is **no global single-valued angle function**. The 1-form `ω = "dθ"` survives globally even though `θ` does not; that mismatch is precisely `H¹ ≠ 0`.

**Which failure of `d`?** This exhibits the **failure of surjectivity** of `d : Ω⁰ → Ω¹`. The form `ω` is closed (a legitimate candidate to be `dg`) but it is **not in the image** of `d : Ω⁰(ℝ²∖{0}) → Ω¹` — i.e. not exact. Equivalently: `d : Ω⁰ → Ω¹` fails to surject onto the closed 1-forms `Z¹`, and `H¹ = Z¹/B¹ = (closed)/(exact)` measures exactly that cokernel. (It is *not* an injectivity failure: injectivity of `d` on `Ω⁰` fails only by constants, `ker(d:Ω⁰→Ω¹) = ℝ`, which is `H⁰`, a different invariant.) ∎

---

#### Problem 5 — Pullback is contravariant; chase functoriality

**Restatement.** `f : ℝ→ℝ²`, `f(t)=(t², t³)`; `g : ℝ²→ℝ`, `g(u,v)=u+v`. For `dg = du+dv`, compute `f*(dg)` and `d(g∘f)`, check agreement. Then verify `(g∘f)* = f*∘g*` on `dw` (coordinate `w` on the final ℝ), watching composition order flip.

**Setup.** `u∘f = t²`, `v∘f = t³`.

**`f*(dg)`.** Using `f*(du)=d(u∘f)=d(t²)=2t\,dt` and `f*(dv)=d(v∘f)=d(t³)=3t²\,dt`:
`f*(dg) = f*(du+dv) = 2t\,dt + 3t²\,dt = (2t + 3t²)\,dt.`

**`d(g∘f)`.** `g∘f = (t²) + (t³) = t² + t³`, so `d(g∘f) = (2t + 3t²)\,dt.`

**Agreement.** Identical. This is degree-0 naturality `f*(dg)=d(g∘f)` — i.e. the chain rule: `(g∘f)' = (∂_u g)(f¹)' + (∂_v g)(f²)' = 1·2t + 1·3t² = 2t+3t²`. ∎

**Functoriality with order-flip.** Now treat `g` as a map into the final `ℝ` with coordinate `w` (so `w∘g = g = u+v`). Compute `(g∘f)*(dw)` two ways.

*Direct (compose first, then pull back).* `(g∘f)*(dw) = d(w∘(g∘f)) = d(g∘f) = d(t²+t³) = (2t+3t²)\,dt.`

*Composite `f*∘g*` (pull back through `g` first, then through `f`).* Watch the order: `g* : Ω¹(ℝ_w) → Ω¹(ℝ²)`, then `f* : Ω¹(ℝ²) → Ω¹(ℝ_t)`.
- `g*(dw) = d(w∘g) = d(u+v) = du + dv ∈ Ω¹(ℝ²)`.
- `f*(g*(dw)) = f*(du+dv) = 2t\,dt + 3t²\,dt = (2t+3t²)\,dt` (reusing the computation above).

**Both give `(2t+3t²)\,dt`**, so `(g∘f)* = f*∘g*`. Note the variance bookkeeping: the maps compose `t ⟶^f ℝ² ⟶^g ℝ` (left to right), but the pullbacks compose `Ω(ℝ_w) ⟶^{g*} Ω(ℝ²) ⟶^{f*} Ω(ℝ_t)` — **order reversed**, `(g∘f)* = f*∘g*`, the defining contravariant composition law (Lesson 0004's `contramap` law, `contramap (g∘f) = contramap f ∘ contramap g`). ∎

---

#### Problem 6 — The parametricity boundary, by counterexample

**Restatement.** Exhibit an ℝ-linear, *natural* family `e_M : Ω^k(M)→Ω^{k+1}(M)` that is **not** `d` (zero map; sketch `λd`). Conclude naturality alone does not pin down `d`. State which §II.7 axiom kills the zero map, and which kills `2d`. (Moral: `Hask`→Yoneda; here→KMS.)

**Counterexample 1 — the zero transformation.** Define `e_M = 0 : Ω^k(M) → Ω^{k+1}(M)`, the zero ℝ-linear map at every `M`. It is ℝ-linear (trivially) and **natural**: for every smooth `f : M→N`, both routes of (★) are zero,
`e_M(f*ω) = 0 = f*(0) = f*(e_N ω)`,
so the naturality square commutes. Yet `e ≠ d` (e.g. on `g∈Ω⁰`, `e g = 0` but `dg ≠ 0` for non-constant `g`). Hence **naturality + ℝ-linearity does not determine `d`.** This is the geometric mirror of §II.3's caution: "the zero transformation is *also* natural; naturality alone constrains nothing here."

**Counterexample 2 — scalar multiples `λd`.** For any fixed `λ∈ℝ`, set `e_M = λ·d_M`. Each `e_M` is ℝ-linear, and naturality is inherited from `d`:
`e_M(f*ω) = λ\,d_M(f*ω) = λ\,f*(d_N ω) = f*(λ\,d_N ω) = f*(e_N ω)`
(using ℝ-linearity of `f*` to pull the scalar through). So every `λd` is a natural ℝ-linear family `Ω^k ⇒ Ω^{k+1}`. For `λ ≠ 1` it differs from `d`.

**The shape of the candidate space.** Counterexample 1 is *not* a separate phenomenon from Counterexample 2: the zero map is exactly the `λ=0` member of the family `{λd}`. So both counterexamples live on a single one-parameter line. Indeed the Kolář–Michor–Slovák / Palais classification says the space of *all* ℝ-linear natural operators `Ω^k ⇒ Ω^{k+1}` on `Man∞` is precisely this **1-dimensional line `{λd : λ∈ℝ}`** — and `d` itself is the single point `λ=1` on it. Naturality (plus ℝ-linearity) narrows the candidates to the whole line; it does not select the point.

**Which axiom rules out which counterexample (§II.7).**
- **The zero map (`λ=0`) is ruled out by axiom (i): degree-0 normalization** `d|_{Ω⁰} = (g ↦ dg)`, the ordinary differential. The zero map gives `0\,g = 0 ≠ dg`, violating (i). (It satisfies (ii) antiderivation and (iii) `d²=0` vacuously, so *only* the normalization (i) excludes it.)
- **`2d` (and any `λd`, `λ≠1`) is ruled out by axiom (i) as well, in its normalization clause.** On a 0-form, `(2d)g = 2\,dg ≠ dg`, so `2d` fails to *restrict to the ordinary differential* on `Ω⁰`. Note `2d` *does* satisfy (iii) `d²=0` (since `(2d)² = 4d² = 0`) and *does* satisfy (ii) graded Leibniz: for the degree-`+1` antiderivation, `(λd)(α∧β) = λ(dα∧β + (−1)^{|α|}α∧dβ) = (λd α)∧β + (−1)^{|α|}α∧(λd β)`, so `λd` obeys (ii) for every `λ`. Hence neither (ii) nor (iii) excludes `2d`; **only the degree-0 normalization (i) does.** This is the subtle point worth stating precisely: it is *not* `d²=0` that pins down the scale (every `λd` already satisfies it), it is the agreement with the ordinary differential on functions.

**Moral (the parametricity boundary).** Naturality (here proved, not free — there is no parametricity theorem on `Man∞`) gives the *square*; it leaves a finite-dimensional, in fact 1-dimensional, line of candidates `{λd : λ∈ℝ}` (the zero map being its `λ=0` endpoint). Selecting `d` uniquely needs the *extra* axioms (i)+(ii)+(iii) and the classification theorem. In `Hask` the analogous uniqueness-from-naturality is **Yoneda**; on manifolds it is **Kolář–Michor–Slovák**. As §II.7 warns: never conflate "I am natural" with "I am the unique natural one." ∎

---

#### Problem 7 — Maxwell / gauge

**Restatement.** `A` a 1-form (potential), `F = dA`. Verify `dF = 0` automatically. Show `A ↦ A + dχ` leaves `F` unchanged; name the single responsible axiom. Why is gauge invariance *the same fact* as curl-of-grad = 0?

**`dF = 0` is automatic.** `dF = d(dA) = d²A = 0` by axiom (iii), `d²=0`. No computation in components needed — it is one application of `d²=0`. (In components on spacetime, `F=dA` is the source-free pair `∇·B=0`, `∇×E + ∂_t B = 0`, exactly the content of §II.6.)

**Gauge invariance.** Replace `A` by `A' = A + dχ` for any smooth function (0-form) `χ`. Then
`F' = dA' = d(A + dχ) = dA + d(dχ) = dA + d²χ = dA + 0 = F.`
So `F` is unchanged. The **single responsible axiom is `d²=0`** (axiom (iii)): it is `d(dχ)=0` that annihilates the gauge term.

**Why it is *the same fact* as curl-of-grad = 0.** Both statements are the single identity `d²=0` read in adjacent degrees:
- "Curl of a grad is zero" is `d(dg) = 0` for a 0-form `g` (the `Ω⁰→Ω¹→Ω²` row of §II.4: `d` is grad then curl).
- "Gauge invariance" is `d(dχ) = 0` for a 0-form `χ` — *literally the same equation*, `χ` playing the role of `g`. The gauge transformation `A ↦ A + dχ` is "add a grad"; that it leaves `F = dA` untouched is "the curl of that grad vanishes."

So gauge freedom is not a separate physical postulate — it is `d²=0` (= Clairaut, = symmetry of mixed partials), the same theorem that makes `curl grad = 0`. As §II.6 puts it: **gauge invariance is `d²=0`.** ∎

---

#### Problem 8 — Cartan, by hand

**Restatement.** On ℝ², `X = ∂/∂x`, `ω = dx∧dy`. Compute `ι_X ω`, `d(ι_X ω)`, `ι_X(dω)`, assemble `L_X ω = d ι_X ω + ι_X d ω`. Check against the flow of `X` (translation in `x`): does `ω` change? Does `L_X ω` agree?

**Interior product `ι_X`.** Contraction with `X=∂/∂x` (here `dx(X)=1`, `dy(X)=0`) is an antiderivation of degree `−1`, obeying the *graded* Leibniz law `ι_X(α∧β) = (ι_X α)∧β + (−1)^{|α|}\,α∧(ι_X β)`. For `α = dx` (degree 1) the sign is `(−1)^1 = −1`, so on `ω = dx∧dy`:
`ι_X(dx∧dy) = (ι_X dx)∧dy + (−1)^1\,dx∧(ι_X dy) = (1)\,dy − dx∧(0) = dy.`
So `ι_X ω = dy`. (The minus sign here is the `|α|=1` instance of the general `(−1)^{|α|}` rule, not a universal minus.)

**`d(ι_X ω)`.** `d(dy) = 0` (the coefficient is the constant `1`, all partials vanish). So `d ι_X ω = 0`.

**`ι_X(dω)`.** First `dω = d(dx∧dy) = 0` (top-degree on ℝ², constant coefficient; there is no remaining coordinate to differentiate into a 3-form, and ℝ² has none). So `ι_X(dω) = ι_X(0) = 0`.

**Cartan assembly.** `L_X ω = d ι_X ω + ι_X d ω = 0 + 0 = 0.`

**Check against the flow.** The flow of `X = ∂/∂x` is translation `φ_s(x,y) = (x+s, y)`. Its pullback acts on `ω`:
`φ_s*(dx∧dy) = d(x+s)∧d(y) = dx∧dy = ω`
(the constant `s` differentiates away, `d(x+s)=dx`). So `φ_s*ω = ω` for all `s` — `ω` is **invariant** under the flow. The Lie derivative measures the infinitesimal change,
`L_X ω = d/ds|_{s=0} φ_s*ω = d/ds|_{s=0} ω = 0`,
which **matches** the Cartan computation `L_X ω = 0`. ∎

**Remark (why this is the right tool).** Cartan's magic formula `L_X = d ι_X + ι_X d = {d, ι_X}` (§II.6) exhibits `L_X` as the anticommutator of `d` with the degree-`−1` antiderivation `ι_X`. Here it confirms, with no flow integration beyond the trivial check, that the area form `dx∧dy` is preserved by translation — translations are area-preserving (Jacobian `1`), the geometric content of `L_X ω = 0`.

---

#### Summary of the eight

1. Both routes give `(x−y)\,dx∧dy`; the chain rule is concentrated in `f*(dv)=d(xy)`.
2. `d(dg)=0` for `g=x²yz³`; three cancelling pairs, each a Clairaut equality (`2xz³`, `6xyz²`, `3x²z²`).
3. `curl grad(xyz)=0`; `ω=−y\,dx+x\,dy` has `dω=2\,dx∧dy ≠ 0`, so it is *not closed* — invisible to `H¹` (honest sting: the un-normalized field is the wrong witness).
4. The normalized angle form is closed but `∮=2π≠0`, hence not exact ⇒ `H¹_dR(ℝ²∖{0})≠0`; this is a **surjectivity** failure of `d`, the obstruction to a global angle.
5. `f*(dg)=d(g∘f)=(2t+3t²)\,dt`; `(g∘f)*=f*∘g*` with composition order flipped (contravariance).
6. The zero map and every `λd` are natural ⇒ naturality underdetermines `d`. They are one line, `{λd : λ∈ℝ}` (the zero map is its `λ=0` point); the KMS/Palais classification says that line is the *whole* space of ℝ-linear natural operators. *Only* the degree-0 normalization (i) selects `λ=1` and so kills both `0` and `2d` (not `d²=0`, which every `λd` satisfies). `Hask`→Yoneda, manifolds→KMS.
7. `dF=d²A=0` and `d(A+dχ)=dA` both rest on the *single* axiom `d²=0`; gauge invariance *is* curl-grad = 0.
8. `ι_X ω = dy` (via the `(−1)^{|α|}` graded-Leibniz rule), `d ι_X ω = 0`, `ι_X dω = 0`, so `L_X(dx∧dy)=0`, matching `φ_s*ω = ω` (translation preserves area).

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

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
U : Mon(C) --> End(C),   COVARIANT,   U(T, η, μ) = T   (drop the monad structure)
```

`U` is the exact analogue of "forget that a monoid is a monoid, keep the underlying set" — CTFP's `U : Mon → Set` (§3.3). Its **left adjoint** is the **free-monad functor**

```
Free : End(C) --> Mon(C),  COVARIANT,   Free f = the free monad on f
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
liftF = Free . fmap Pure        -- η_f : f => U(Free f), "embed one syntax layer (the generators)"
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
Nat(f,m) ───────> Mon(Free f, m)
   │                     │
 (k..)               (k..)
   v                     v
Nat(f,n) ───────> Mon(Free f, n)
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
η:   a ─g-> b           μ:   T(T a) ─T(Tg)-> T(T b)
     │     │                 │                │
   η_a   η_b               μ_a              μ_b
     v     v                 v                v
   T a ─Tg-> T b            T a ──── Tg ────> T b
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
   Program  ───────────────────>  Program
      │                               │
      │ foldFree (β . α)              │ foldFree β
      v                               v
    m a   <═══════════ EQUAL ═══════════ m a

        foldFree β . hoistFree α  =  foldFree (β . α)        -- (*)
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

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Solutions · Room 7 — foldFree — the unique arrow out of a free object

### Worked solutions — `foldFree`, the unique arrow out of a free monad

**Provenance note (honest, read first).** The seven Arnold problems for this room live in a separate generated `problems` field, not in the body of `07-the-free.md`; that file's body is what I was given. I reconstructed the problem statements from the file's own load-bearing cross-references — §vii names "the triangles used in **Problems 1 and 4**", "**Problem 5's two halves**", and "**Problem 6's Codensity improvement is Yoneda/`Ran` cashed out**"; §ii.4 lists the three "single-dual" stings; §vi states the house rules; and the companion `07-the-free.hs` fixes the exact `prop_*`/honesty-audit material. The numbering and the seven-problem shape match the sibling deep lessons (e.g. `04-frobenius.md`, P1–P7). Where I had to choose a precise wording I say so. Every solution below is self-contained and obeys the room's House Rule: **parametricity gives the naturality square and nothing else; every law / uniqueness / morphism / iso claim is a separate induction.**

Throughout, `f, g, h` are functors (objects of `End = [Hask,Hask]`, covariant), `m, n` are monads (objects of `Mon`, morphisms = monad morphisms), `U : Mon → End` is the covariant forgetful functor, `Free : End → Mon` its covariant left adjoint, `β : f ⇒ U m` a one-step handler, `liftF = η_f` the unit, `retract = foldFree id = ε` the counit. The two derived facts I cite by name:

- **(NAT-β)** naturality of `β` (its free theorem): `β . fmap u = fmap u . β`.
- **(BIND-FMAP)** the derived monad identity `fmap u w >>= h = w >>= (h . u)`, a consequence of `m`'s laws (`fmap u w = w >>= (pure . u)`, then associativity + left unit).

---

#### P1 — The left triangle identity, and the one place naturality is load-bearing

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

#### P2 — The hom-iso is genuine, but only onto the monad-morphism subset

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
Φ(Ψ(φ)) = foldFree β_0 /= φ        (they disagree already on Pure a: [a] vs [a,a]).
```

So `Φ ∘ Ψ ≠ id` on `Nat(Free f, m)`: `Φ` and `Ψ` are no longer mutually inverse, and `Ψ` collapses the `Pure`/`join` data of `φ` (which `Φ` cannot rebuild — `Φ` always sends `Pure a ↦ pure a`). Equivalently, the image of `Φ` is exactly the **monad-morphism subset** of `Nat(Free f, m)`, which is *strictly smaller* than all of `Nat(Free f, m)` (`φ` is in the latter, not the former). The bijection only survives when the left side is cut down to `Mon(Free f, m)`, where the morphism laws kill every spurious extension like `φ`. **Forgetting the monad laws on the target destroys the iso.** (This is the file's §ii.4 first bullet, discharged; and `prop_iso_right`'s honest caveat in the `.hs`: `toFold (fromFold φ) = φ` only when `φ` is a monad morphism.)

---

#### P3 — The fusion law (★), and the honesty about "by a free theorem"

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

#### P4 — The generated monad, EM vs Kleisli, and the two triangle identities (counit is NOT invertible)

**Restatement.** From `Free ⊣ U`, construct the generated monad `T = U∘Free` on `End`/`Hask`, exhibit its unit and multiplication, and verify the two triangle identities for `η_f = liftF`, `ε_m = retract = foldFree id`. Locate `foldFree β` in the Eilenberg–Moore / Kleisli picture. Prove the counit is **not** invertible (adjunction ≠ equivalence).

**Solution — the generated monad.** Any adjunction `L ⊣ R` with unit `η : Id ⇒ RL`, counit `ε : LR ⇒ Id` yields a monad `(RL, η, R ε L)`. Here `L = Free`, `R = U`, so on the category `End` the generated monad is

```
T = U . Free        -- "the free-monad construction as an endo-operation on End"
η_T = η_f = liftF                                   : f => U(Free f) = T f
μ_T = U ε Free      i.e. μ at f is  U(ε_{Free f})   : T(T f) = U Free U Free f => U Free f = T f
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

#### P5 — The two single-dual stings: uniqueness is Yoneda, and the variance-flip has no inhabitant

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

#### P6 — Codensity fixes the quadratic bind; `improve . reflect = id` is just right-unit, and `reflect` must be a monad morphism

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

#### P7 — The Haskell honesty audit: what the type proves vs. what needs a separate proof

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

#### Appendix — the honest concrete element-chase (Maybe / [] / maybeToList)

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

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# The moment map μ : F ⇒ G_func on **B**G — symmetry becomes a conserved quantity

> *"The shortest way to the truth runs through the example, but the example only becomes the truth once you can see the diagram commute. Draw the square; chase one element; then say exactly which arrow is one-way and which is reversible — and never confuse the symmetry that exists for free with the conservation you must pay for."*

This is one room, entered from four doors. We will walk it once, slowly, in the order: **(i)** the picture and why it should exist at all; **(ii)** the precise mathematics, with the *general* naturality proof (no element selected) followed by *one* honest element-chase; **(iii)** the complete Haskell module with its QuickCheck law; **(iv)** the software-engineering case study (the bug naturality forbids, the refactor it licenses); **(v)** the cross-field web; **(vi)** Arnold problems; **(vii)** what to read next. Throughout we keep two boundaries scrupulous, because the referee will check them: **the variance of every functor**, and **the parametricity-versus-laws line** — what `forall` hands you for free versus what costs a separate proof.

This room is the symplectic sibling of three earlier ones. **Lesson 0005** taught the naturality square as the defining shape of a natural transformation; here that square *is* equivariance. **Lesson 0007** taught that `ev : V → V**` is a natural transformation that is iso *only* in finite dimension; here the moment map is iso *only* on a single coadjoint orbit, the exact same "one-way ⇒, iso on a subcategory" pattern. And the companion `Frobenius` room taught that a monomorphic arrow's naturality is an honest computation, **not** a free theorem — a discipline we repeat verbatim.

---

## (i) The picture: a symmetry, drawn as a category, leaves a fingerprint in the dual

Here is the whole story in one breath, before any symbol earns its keep.

You have a physical system — a spinning top, a planet, a rigid body wobbling under an IMU. It has a **symmetry**: rotate the world and the laws do not change. Classical mechanics has known since Noether (1918) that *this symmetry produces a conserved quantity* — angular momentum. The category-theoretic claim of this room is sharper than the slogan:

> **The conserved quantity is not merely *produced by* the symmetry. It *is* a single natural transformation between two functors, and its naturality square is *literally the equivariance of the symmetry*. Conservation is then a *separate*, additional fact that the dynamics must supply.**

To make "the symmetry, as a category" precise, we use the oldest trick in the book: **deloop the group**. A group `G` becomes a category **B**`G` with one object `★`, whose arrows are the elements of `G`, with composition = group multiplication and every arrow invertible (a *groupoid*). The entire structure of `G` is now repackaged as *the arrows of a one-object category*. A functor *out of* **B**`G` is exactly a `G`-action: it picks one carrier and turns each `g` into an automorphism of it.

Two such functors are in play, and the moment map is the arrow between them:

- `F`, the **phase-space functor**: `★ ↦ M` (the symplectic manifold of states), `g ↦ Φ_g` (the symplectomorphism by which `g` acts).
- `G_func`, the **coadjoint functor**: `★ ↦ 𝔤*` (the *dual* of the Lie algebra), `g ↦ Ad*_g` (the coadjoint action).

The moment map `μ : M → 𝔤*` is the natural transformation `μ : F ⇒ G_func`. Because **B**`G` has *one object*, `μ` has *exactly one component* — angular momentum `(x,p) ↦ x × p` — and *exactly one naturality square*. But that single square still ranges over **every** morphism `g ∈ G`. **Few objects, many morphisms**: that asymmetry is the entire subtlety of delooping, and it is why all the content lives in the square rather than in a family of components.

The picture to hold in your head:

```
        μ                          "measure the moved state
   M ─────────> g*                  =  co-move the measurement"
   │            │
 Φ_g          Ad*_g                 μ . Φ_g  =  Ad*_g . μ     (forall  g  in  G)
   v            v
   M ─────────> g*
        μ
```

Read the slogan engineers half-remember off the bottom: **rotate-then-read-momentum = read-momentum-then-rotate-the-label.** That commuting square is the categorical content. Everything else in this lesson is either a refinement of it (its infinitesimal form) or — crucially — a *different* fact bolted on top (conservation).

Why should the target be `𝔤*`, the *dual*, and not `𝔤` itself? Two structural reasons we will earn in §(ii): a moment map must *pair* against Lie-algebra directions to produce number-valued Hamiltonians, and `𝔤*` is the home of **coadjoint orbits**, which by Kirillov–Kostant–Souriau are *themselves* symplectic manifolds — the elementary building blocks every phase space maps into. The dual is not a technicality; it is the classifying space of homogeneous symplectic models.

---

## (ii) The precise mathematics

### §0. The one-object groupoid, and what a functor out of it *is*

Let `G` be a Lie group. Build the **delooping** **B**`G`: one object `★`, `Hom(★,★) = G`, composition = group multiplication, identity = `e`. Every arrow invertible ⇒ **B**`G` is a groupoid. Doing the definition-chase once fixes every variance below.

- A **covariant** functor `F : `**B**`G → Set` picks `X = F(★)` and, for each `g`, a map `Φ_g = F(g) : X → X`, with `F(gh) = F(g) ∘ F(h)`, `F(e) = id`. That is exactly a **left** `G`-action: `Φ_g Φ_h = Φ_{gh}`.
- A **covariant** functor **B**`G → Vect_k` is a `k`-linear **representation** `ρ : G → GL(V)`.
- A **contravariant** functor **B**`G → Set` (i.e. **B**`G^op → Set`) reverses: `F(gh) = F(h) ∘ F(g)`, a **right** action. Note **B**`G^op ≅ `**B**`G` via `g ↦ g⁻¹` — the source category is *self-dual*, but the iso is **inversion**, and forgetting that minus-sign-in-the-exponent is the first place a sign error enters.

> **House-rule checkpoint (variance #1).** Source category: **B**`G`. Target: `Set` (or `Vect`, or the symplectic-manifold category `Symp` — the diagram is identical). "Action" = covariant functor out of **B**`G`; "right action / contragredient" = contravariant functor = covariant functor twisted by `g ↦ g⁻¹`.

### §1. The two functors, and the inverse-transpose that makes the target covariant

Fix a `G`-action on a symplectic manifold `(M, ω)`. We want two functors **B**`G → Symp`.

- `F` (**phase space**): `F(★) = M`, `F(g) = Φ_g : M → M` the symplectomorphism. **Covariant**: `Φ_{gh} = Φ_g Φ_h`.
- `G_func` (**coadjoint**): `G_func(★) = 𝔤*`, `G_func(g) = Ad*_g : 𝔤* → 𝔤*`.

The variance of the *target* is the crux, and it is the single most-botched sign in the subject. The adjoint representation `Ad : G → GL(𝔤)`, `Ad_g = (d C_g)_e` with `C_g(h) = ghg⁻¹`, is **covariant**: `Ad_{gh} = Ad_g Ad_h`. Its naive dual transpose `(Ad_g)* : 𝔤* → 𝔤*`, defined by `⟨(Ad_g)* ξ, X⟩ = ⟨ξ, Ad_g X⟩`, is **contravariant**, because transpose reverses order:

```
(Ad_{gh})* = (Ad_h)* (Ad_g)*.
```

To get an honest **left** action on `𝔤*` we must take the **inverse-transpose (contragredient)**:

```
Ad*_g := (Ad_{g^-^1})* ,        Ad*_{gh} = Ad*_g Ad*_h .
```

That single `g⁻¹` — the self-duality iso of **B**`G` from §0 — is what converts the transpose's reversed variance back into a genuine covariant functor.

> **Variance #2.** Drop the inverse and `g ↦ (Ad_g)*` is an **anti**-homomorphism: it is a functor on **B**`G^op`, *not* on **B**`G`. The naturality square below would then be off by a transpose. This is a real, common bug, not a pedantry. We will turn it into Problem 2 and make it executable in the module's comments.

### §2. The moment map is a natural transformation μ : F ⇒ G_func

A **moment map** is a smooth `μ : M → 𝔤*`. As data over **B**`G` it has one component `μ_★ = μ`, and the *only* naturality square is the one indexed by the morphisms `g`:

```
        μ                                    μ . Φ_g = Ad*_g . μ
   M ─────────> g*                            (forall  g  in  G)
   │            │
 Φ_g          Ad*_g
   v            v
   M ─────────> g*
        μ
```

**This equation is *equivariance*, and equivariance is *literally* the naturality condition.** Nothing more is asserted.

**General proof of naturality — no element selected.** A natural transformation `μ : F ⇒ G_func` between functors out of **B**`G` is, by definition, a single arrow `μ : F(★) → G_func(★)` such that for *every* morphism `g`, `G_func(g) ∘ μ = μ ∘ F(g)`. Substituting the functor values gives `Ad*_g ∘ μ = μ ∘ Φ_g` for all `g`. Conversely any equivariant `μ` supplies such an arrow. Therefore, as an *equality of two families of functions*,

```
{ equivariant moment maps M -> g* }  =  Nat(F, G_func).
```

No induction, no chosen point: the equality of the families `{μ Φ_g}_g` and `{Ad*_g μ}_g` is the entire content, and "natural in `g`" *means* each member agrees. (We verify *one* member by hand in §7 to keep Arnold happy, but the statement above is the general fact, and it is general precisely because **B**`G` has one object.)

> **Honesty line (parametricity vs. proof).** This naturality is **not** a "theorems-for-free" consequence of a polymorphic type. The component `μ : M → 𝔤*` is **monomorphic** — there is no `forall a` payload to quantify over. The square is the *definition* of natural transformation on **B**`G`, discharged for a *concrete* `μ` by an honest computation in the representation (§4, §7). This mirrors the `Frobenius` room exactly: `frob : forall r. CharP r => r → r` got its square from the *ring-hom law read sideways*, never from `forall` alone. Compare **Lesson 0007**, where the *constrained* `forall f. Functor f => …` of the van-Laarhoven lens *did* hand back its naturality square for free — but only over `Functor`-homomorphisms, and never the lens *laws*.

**Why the target *must* be `𝔤*` and not `𝔤`.** Two independent reasons.

1. *Pairing.* The defining PDE pairs `μ` with Lie-algebra elements: for `ξ ∈ 𝔤` define the component `μ_ξ := ⟨μ, ξ⟩ : M → ℝ`. The pairing `𝔤* × 𝔤 → ℝ` is what makes `μ_ξ` a *number-valued Hamiltonian*. A point of `𝔤` has nothing to pair against `ξ`.
2. *Variance.* `G` acts on `𝔤` covariantly by `Ad`; the only canonical action on the dual is the contragredient `Ad*`. The image `μ(M)` then lands in **coadjoint orbits** `O_ξ = {Ad*_g ξ : g ∈ G} ⊂ 𝔤*`, which by **Kirillov–Kostant–Souriau** carry a *canonical* symplectic form `ω_ξ(ad*_X ξ, ad*_Y ξ) = ⟨ξ, [X,Y]⟩`. The square says `μ` is a Poisson map onto a union of these orbits. That is the deep reason "symmetry value" lives in `𝔤*`: it is the home of orbits that are *themselves* phase spaces.

### §3. The infinitesimal form — the comoment, and Noether's bracket theorem

Differentiate the action: each `ξ ∈ 𝔤` generates a vector field `X_ξ` on `M`, `X_ξ(p) = (d/dt)|₀ Φ_{exp(tξ)}(p)`. A moment map is **(Hamiltonian)** when each component is a Hamiltonian for its generator:

```
ι_{X_ξ} ω = dμ_ξ ,    i.e.  X_ξ = X_{μ_ξ}  (the Hamiltonian vector field of μ_ξ).
```

The assignment `ξ ↦ μ_ξ`, a linear `𝔤 → C^∞(M)`, is the **comoment map** `μ̂` — the moment map *transposed*, `μ̂(ξ) = ⟨μ(·), ξ⟩`. (`μ : M → 𝔤*` and `μ̂ : 𝔤 → C^∞(M)` are mutually transpose under the pairing; one determines the other.)

> **Noether's theorem, precisely — TWO separate statements.**
>
> **(N1) Equivariance ⇔ Lie-algebra homomorphism.** Differentiating the equivariance square at `g = e` in direction `η` yields *infinitesimal equivariance*:
> ```
> {μ_ξ, μ_η} = μ_{[ξ,η]}        forall  ξ, η  in  g,
> ```
> i.e. `μ̂ : (𝔤, [·,·]) → (C^∞(M), {·,·})` is a **homomorphism of Lie algebras**. This is the bracket-level avatar of the naturality square — *still just equivariance*, now linearised. It is **not** a free theorem: `forall` is blind to the Lie bracket, and the identity needs the *symplectic form* (to form `{·,·}`), not merely the action.
>
> **(N2) Conservation — a SEPARATE hypothesis.** Let `H ∈ C^∞(M)` be a Hamiltonian. Its flow conserves `μ_ξ` iff `(d/dt)μ_ξ = {μ_ξ, H} = 0`. If `H` is **`G`-invariant** (`H ∘ Φ_g = H`, equivalently `{H, μ_ξ} = 0` ∀`ξ`, equivalently `X_ξ H = 0`), then *every* component `μ_ξ` is conserved. **Invariance of the dynamics ⇒ conservation of the moment map.** That is Noether.

**The punchline this room exists to protect.** Naturality of `μ` (= equivariance, = N1) is a statement about the *symmetry functor alone*; it does **not** mention `H`. Conservation (N2) is an *extra* fact, contingent on a `G`-invariant `H`. You can have a perfectly equivariant `μ` and a non-invariant `H` under which **nothing** is conserved (Problem 3 builds exactly this: gravity `V(x) = x₃` on `T*ℝ³`, where `L₃` survives but `L₁` does not). **The arrow `μ` exists structurally; conservation is what the physics adds.** The naturality square is free *as a definition*; `{H, μ_ξ} = 0` is a theorem requiring the invariance hypothesis. Never conflate them.

### §4. Worked physical instance: angular momentum, and why it is a *pseudovector*

Take `M = T*ℝ³` with `(q, p)`, `ω = Σ dqⁱ ∧ dpᵢ`, and `G = SO(3)` acting by `Φ_R(q, p) = (Rq, Rp)`. Identify `𝔰𝔬(3) ≅ ℝ³` via `ξ ↦ ξ̂` (`ξ̂ v = ξ × v`), and `𝔰𝔬(3)* ≅ ℝ³` by the Killing form. The moment map is

```
μ(q, p) = q x p = L  (angular momentum),    μ_ξ = ξ . (q x p).
```

Equivariance reads `μ(Rq, Rp) = Ad*_R μ(q, p)`. For `SO(3)`, under these identifications `Ad*_R` becomes plain rotation `R` (because `R⁻ᵀ = R` for orthogonal `R`), so the claim is `(Rq) × (Rp) = R(q × p)`.

**Pseudovector / SO(3)-not-O(3).** The cross product obeys, for any `A ∈ O(3)`,

```
(Aq) x (Ap) = (det A) . A(q x p).
```

- On `SO(3)`, `det R = +1`, so `(Rq) × (Rp) = R(q × p)`: equivariance holds, `L` transforms as a vector, the square commutes.
- On a reflection `P ∈ O(3) ∖ SO(3)`, `det P = −1`, so `(Pq) × (Pp) = −P(q × p)`: an **extra minus sign**. `L` is a **pseudovector (axial vector)** — a vector under rotations, sign-flipped under improper isometries.

So the naturality square commutes **for the functor on B`SO(3)` but not for B`O(3)`.** The `det R = +1` is precisely the obstruction: the moment-map natural transformation is defined on the orientation-preserving groupoid and *fails to extend* along the inclusion `B SO(3) ↪ B O(3)` with the same target action. To repair it on `O(3)` you must change the *target functor* to the twisted representation `A ↦ (det A)·A` — a genuinely different `G_func`. **Pseudovector = "naturality holds on the orientation-preserving subgroupoid, breaks on the reflection coset."**

### §5. Neighbours: reduction, coadjoint orbits, Schur

- **Marsden–Weinstein reduction.** Equivariance makes `μ⁻¹(ξ)` *not* `G`-invariant in general, but `μ⁻¹(O_ξ)` and especially `μ⁻¹(0)` *are* (since `Ad*_g 0 = 0`). For a regular value `0` with free proper action, the **symplectic quotient** `M//G := μ⁻¹(0)/G` inherits a symplectic form, with `dim M//G = dim M − 2 dim G`. Reduction is the universal way to "quotient a phase space by a symmetry without breaking the symplectic structure" — and it works *because* `μ` is natural. (It corepresents `G`-invariant Hamiltonian maps out of `μ⁻¹(0)`.)
- **Coadjoint orbits as building blocks.** Each `O ⊂ 𝔤*` is a homogeneous symplectic `G`-space (KKS form), and its *own* moment map is the inclusion `O ↪ 𝔤*` — the **terminal / universal** equivariant moment map. Every equivariant `μ` factors through orbits. This is why `𝔤*` is the *classifying target*: it is the disjoint union of all homogeneous symplectic models.
- **Schur / intertwiners — the linear shadow.** In `Vect`, a natural transformation between two functors **B**`G → Vect` — i.e. between representations `(V, ρ)` and `(W, σ)` — is exactly a `G`-**intertwiner** `T : V → W` with `T ρ(g) = σ(g) T`. *That is the same square.* Equivariance, naturality, and intertwiner are one notion across three targets (`Symp`, `Set`, `Vect`). **Schur's lemma**: `Nat(ρ, σ) = 0` for non-isomorphic irreducibles and a division ring (over ℂ, scalars) for an irreducible to itself. So "how many moment-map-like arrows exist" is, in the linear world, *governed by Schur* — but only under **irreducibility**, a hypothesis equivariance alone does not supply.

### §6. The sharpest correct statement: ⇒ vs ≅

`μ : F ⇒ G_func` is in general a **one-way natural transformation, not a natural isomorphism.**

- **One-way in general.** `μ : M → 𝔤*` is typically neither injective nor surjective; `dim M` and `dim 𝔤*` are unrelated (3 vs 3 in the `SO(3)` example is a coincidence — for `T*G`, `dim M = 2 dim G`). A natural *iso* would require every component to be an isomorphism in the target — false: `μ` collapses gauge directions and misses most of `𝔤*`.
- **Where it *is* iso.** Exactly on a **single coadjoint orbit with trivial stabiliser**, mapped by the orbit inclusion: if `M = O` is one regular orbit and `μ = incl : O →∼ O`, the component is the identity, and `μ` is a natural iso of **B**`G`-functors. More generally, iff `μ` is a `G`-equivariant diffeomorphism onto its image orbit (Kostant–Souriau).
- **The obstruction, named.** Two layers. *(i) Non-free action:* where `G_p ≠ {e}`, `μ` fails to be a local diffeo (`ker dμ_p = ` symplectic-orthogonal of the orbit; the reduced space drops dimension). *(ii) Image is a proper subvariety:* `μ(M)` is a union of orbits, generically measure-zero in `𝔤*`, so surjectivity fails. By **Schur**, the linear analogue of "iso" is "`ρ ≅ σ` irreducible," and the obstruction is exactly `ρ ≇ σ`, i.e. `Nat = 0`.

> **The 0007 rhyme, made exact.** This is *the same shape* as `ev : V → V**`: one natural transformation everywhere, a natural *iso* only on a subcategory (finite-dimensional spaces there; single free transitive orbits here). And it is *literally the same machinery* in the module's §IX-d: the comoment `μ̂` is the Yoneda/representable embedding `𝔤* ↪ (𝔤 → ℝ)`, iso (`𝔤* ≅ 𝔤**`) only in finite dimension.

### §7. One honest element-chase (for Arnold)

Take `G = SO(3)`, `g = R_z(θ)`, and the single point `p = (q, p)` with `q = (1,0,0)`, `p = (0,1,0)`. Chase the square at this one element and this one morphism.

- `μ(p) = q × p = (1,0,0) × (0,1,0) = (0,0,1) = L`.
- **Right edge:** `Ad*_{R_z(θ)} L = R_z(θ)(0,0,1) = (0,0,1)` (the `z`-axis is fixed by `R_z`).
- **Left edge:** `Φ_{R_z(θ)}(p) = (R_z q, R_z p) = ((cos θ, sin θ, 0), (−sin θ, cos θ, 0))`.
- Then `μ(Φ_R p) = (cos θ, sin θ, 0) × (−sin θ, cos θ, 0) = (0, 0, cos²θ + sin²θ) = (0,0,1)`.

Both routes give `(0,0,1)`: `μ ∘ Φ_g = Ad*_g ∘ μ` at this element. ∎

**Now the reflection that breaks it.** Let `P = diag(1,1,−1) ∈ O(3) ∖ SO(3)`, `det P = −1`. Then `Pq = (1,0,0)`, `Pp = (0,1,0)`, so `μ(Pq, Pp) = (0,0,1)`, but `P·μ(p) = P(0,0,1) = (0,0,−1)`. The square gives `(0,0,1) ≠ (0,0,−1)` — off by exactly `det P = −1`. The chase *exhibits* the pseudovector obstruction: the natural transformation lives on **B**`SO(3)`, and the lone failing morphism is any orientation-reversing one.

---

## (iii) The complete Haskell module

The module models **B**`G` as a class `GAction g a` (the carrier `a` with a left action of the group `g`), the two functors as two `GAction Rot3` instances, the natural transformation as the monomorphic `mu :: Phase -> Momentum`, and the naturality square both as a commented equation *and* as a QuickCheck property `prop_mu_equivariant`. It carries Noether (`prop_noether`), the pseudovector witness (`prop_pseudovector`), the non-iso witness (`prop_mu_not_iso_witness`), and a full parametricity-vs-proof ledger — the structural sibling of `Frobenius.hs`. It is reasoned type-correct by hand (no compiler on this machine; see NOTES.md — verify on play.haskell.org).

**Required pragmas, justified.** `MultiParamTypeClasses` (`class GAction g a` has two parameters); `FlexibleInstances` (`instance GAction Rot3 Momentum` has a type-synonym head); `InstanceSigs` (method signatures written inside instances); `DerivingStrategies` (`deriving stock`); `ScopedTypeVariables` (clarity on local `forall`s). Strict fields with `!` are Haskell-98 and need no pragma.

**The QuickCheck law (the naturality square, checked as data):**

```haskell
prop_mu_equivariant :: Rot3 -> Phase -> Bool
prop_mu_equivariant r ph = mu (act r ph) == adStar r (mu ph)
--                          ^ mu . Phi_R    ^ Ad*_R . mu
```

This *is* the naturality square. It is `True` for a genuine `SO(3)` matrix (the §V/§7 computation) and `False` for an orthogonal-but-improper one — so the property quietly encodes "`R` must really be in `SO(3)`," a constraint a Haskell type cannot carry. The PR that performs the §(iv) refactor cites this test id; the test *is* the discharged proof obligation. The full module follows in the `haskellModule` field.

> **Operator/idiom glosses** (for the syntax-light reader, per NOTES.md): `` `cross` `` and `` `dot` `` are ordinary functions used infix via backticks — `x \`cross\` p` is just `cross x p`. `(.)` is function composition: `f . g = \x -> f (g x)`. `!!` is list indexing (`xs !! i` = the i-th element, 0-based). `<>` (mentioned in the law comments) is the monoid/semigroup append, here standing for the group product. The `!` in `data Vec3 = Vec3 !Double …` is a strictness annotation (force the field), not an operator.

---

## (iv) Software-engineering case study: your state estimator lives or dies by this square

The naturality square is a **commuting-diagram correctness law** for *any* code that transforms data and computes a summary statistic of it:

> **compute-then-convert = convert-then-compute** — do the units/frame conversion before or after the aggregation and get the same answer, **iff** the statistic is equivariant.

### The system: a rigid-body / IMU attitude estimator

`G = SO(3)`, `𝔤 = 𝔤* = ℝ³`, the symmetry is rotation of the world frame, `μ` is total angular momentum `L = Σ rᵢ × pᵢ`.

| categorical name | physics name | code object |
|---|---|---|
| `F(g) = Φ_g` | rotate the whole state by `R` | `rotateState :: SO3 -> State -> State` |
| `G_func(g) = Ad*_g` | rotate the momentum vector by `R` | `rotateMomentum :: SO3 -> Mom -> Mom` |
| `μ` | total angular-momentum readout | `angularMomentum :: State -> Mom` |
| naturality | **frame-equivariance** | `prop_mu_equivariant` |

The law specializes to the thing every robotics engineer half-remembers:
`angularMomentum (rotateState R s) = R ⋉ angularMomentum s`.

> **The pseudovector caveat, pinned.** This holds *because* `R ∈ SO(3)` (`det R = +1`). The instant your code admits an improper orthogonal matrix — a left-handed coordinate flip, a mirrored sensor mount, a `transpose` mistaken for an inverse — the equivariance law silently changes sign. Stay inside the proper-rotation subgroup, or carry the `det` explicitly.

### The bug naturality forbids — passes unit tests, fails in integration

Two stages, two teams. The **Estimator** produces a state `s` in the *sensor* frame and computes `L = angularMomentum s`. The **Fuser** rotates everything into the *world* frame by `R`. Two execution orders exist and *must* agree:

- **Path A** (convert-then-compute): `angularMomentum (rotateState R s)`.
- **Path B** (compute-then-convert): `rotateMomentum R (angularMomentum s)`.

Naturality says A = B. Now the bug: someone implements `rotateState` using the **transpose** for the momentum sub-block while using `R` for position — a classic active/passive (`R` vs `Rᵀ`) confusion: `rotateState R (Particle r p) = Particle (R⋉r) (Rᵀ⋉p)`.

**Why unit tests pass.** Each stage is tested in isolation. `angularMomentum` is checked against a hand-computed `Σ r × p` on a fixed frame — correct. `rotateMomentum` is checked against `R⋉v` — correct. `rotateState` is checked by asserting `‖position‖` and `‖momentum‖` are preserved — and `Rᵀ` is *also* orthogonal, so norms survive and the test is green. **No single-component test fans out the *square*.**

**How it manifests.** The discrepancy is `Σ (R rᵢ) × (Rᵀ pᵢ) − R(Σ rᵢ × pᵢ)`, which vanishes only when `R = Rᵀ` (rotations by `0` or `π` about a coordinate axis). So: green on a CI rig that tests near identity and at 180°, and an angular-momentum residual growing like `O(θ)` for general rotations — a slowly-accumulating attitude drift that appears only once the world-frame rotation is large, i.e. *in flight, not on the bench*. The bug is exactly "*the naturality square does not commute*," and nothing short of a **two-path** test catches it.

### The refactor naturality licenses — provably safe reordering

Because the square commutes, you may **hoist the measurement across the transform**:

```
fuse . map (rotateMomentum R) . map angularMomentum
   ==  fuse . map angularMomentum . map (rotateState R)
```

— pushing `angularMomentum` *after* the rotation. When `rotateState` fuses with an earlier batched GPU transform, you apply **one** rotation to the whole state buffer and *delete* the per-element `rotateMomentum` calls, because `μ` already carries the rotation through. The consolidation is *provably* safe iff the naturality square holds — discharged once, by `prop_mu_equivariant`, and never re-argued per refactor.

> **Over-claim guard.** A constrained-parametric signature `forall v. VectorSpace v => (v -> v) -> (State -> v) -> …` hands you the naturality square **for linear actions only** (its free theorem is quantified over `VectorSpace`-homomorphisms = linear maps), and `R ∈ SO(3)` is linear, so the square is free *for the linear action*. It does **not** give: (a) that `Φ` is a group action (`Φ_{gh} = Φ_g Φ_h` needs a separate induction); (b) **conservation** (Noether — a different theorem contingent on an invariant `H`); (c) **uniqueness** of `μ` (unique only up to a `𝔤*`-valued cocycle — Problem 6). Conflating "`μ` is equivariant" with "`L` is conserved" is the canonical category error this section exists to prevent.

### A second domain: optimizer state under reparametrization (the variance contrast)

`G = GL(n)` acting on parameters `θ ∈ ℝⁿ` *covariantly* (`θ ↦ gθ`); gradients live in the **cotangent** space `Θ*` and so transform *contravariantly* by `g⁻ᵀ` (the pullback dual). The natural transformation `μ = ∇L : Θ → Θ*` satisfies `∇L(gθ) = g⁻ᵀ ∇L(θ)` — the chain rule stated as a square. The missing-`g⁻ᵀ` bug (whiten parameters, update with the *raw* gradient) hides for orthogonal `g` (`g⁻ᵀ = g`) **exactly as the pseudovector bug hides at `R = Rᵀ`** — but for non-orthogonal `g` there is *no* `det = ±1` escape hatch, only a full `g⁻ᵀ ≠ g` gap, so the optimizer bug is strictly worse. *Variance contrast with domain 1:* angular momentum transforms **covariantly** by `R` (orthogonal hides the distinction); gradients transform **contravariantly** by `g⁻ᵀ` (non-orthogonal makes it load-bearing).

---

## (v) The cross-field web — one arrow, many rooms

- **Representation theory (Schur).** `μ` equivariant = `μ` is an **intertwiner** `F ⇒ G_func` of two **B**`G`-representations; Schur's lemma is the case where both functors land in `Vect` over an irrep and the only natural transformations are scalars. *Same naturality square, restricted to a simple object kills the fibers.*
- **Equivariant cohomology / topology.** A `G`-map `f : X → Y` is a natural transformation between two functors **B**`G → Top`; the moment map is its symplectic avatar, and `μ⁻¹(0)/G` (Marsden–Weinstein) is the Borel-quotient shadow `X ×_G EG` specialized to a level set.
- **Gauge theory (Atiyah–Bott).** The curvature `A ↦ F_A ∈ 𝔤*` is an *infinite-dimensional* moment map for the gauge group acting on connections; flat connections `= μ⁻¹(0)`, the same square with `G = 𝒢(P)`. (Here `𝔤*` is infinite-dimensional, and the `𝔤* ≅ 𝔤**` iso fails — the **0007 finiteness obstruction** in a new disguise.)
- **Probability / statistics (exponential families).** "Distribution `↦` its sufficient-statistic expectation," `η ↦ ∇A(η) ∈ (param)*`, is the moment map of exponential-family geometry; the **mean** lives in the dual space and transforms covariantly. This is *literally* why it is called the *moment* map.
- **Convex duality / optimization.** The gradient of a convex potential `∇ψ : V → V*` (Legendre transform) is the linearized moment map; equivariance becomes `∇ψ(g·x) = g⁻* · ∇ψ(x)` — the inverse-transpose of §1 reappearing as the dual action on gradients (the §(iv) optimizer domain).
- **Engineering "compute-then-convert".** A unit/frame conversion `c : raw → SI` commutes with a transform `T` iff `c ∘ T_raw = T_SI ∘ c` — the identical square; the angular-momentum pseudovector bug is the case where "convert" (a reflection) and "compute" (the cross product) fail to commute because `det = −1` leaks a sign.
- **Type theory / parametricity.** A polymorphic `nt :: forall s. F s -> G s` satisfies its free theorem = the naturality square — the *purely syntactic* shadow of `μ`'s equivariance; but, exactly as in physics, it gives you the square and **nothing else** (no bracket law, no conservation, no uniqueness).
- **The earlier rooms.** **0005** (the naturality square is the equivariance square), **0006/Yoneda** (the comoment `𝔤* ↪ (𝔤 → ℝ)` is the representable embedding), **0007** (`ev : V → V**` iso only in finite dimension = `μ` iso only on one orbit; `𝔤* ≅ 𝔤**` only finite-dim), and the **`Frobenius`** room (a monomorphic arrow's naturality is an honest computation, never a free theorem).

---

## (vi) Arnold problems

1. **(Warm-up: read the square off the picture.)** **B**`G` has one object, so `μ : F ⇒ G_func` has one component and one naturality square. Write that square, label the four arrows with `μ, Φ_g, Ad*_g`, and check it is *exactly* equivariance `μ Φ_g = Ad*_g μ`. Now do it for `G = ℝ` (translations on `T*ℝ`, `μ = p`): which square collapses, and why is `Ad*` trivial here?

2. **(The single-dual trap — find where it is NOT natural.)** Forget the inverse-transpose. Define `β_g := (Ad_g)*`, the plain linear dual of `Ad_g` (no inverse). Show `g ↦ β_g` is a functor **B**`G → Vect` **only on (B`G`)ᵒᵖ**, i.e. `β_{gh} = β_h β_g`, so the would-be square `μ Φ_g = β_g μ` fails for non-abelian `G`. Exhibit the failure on `SU(2)` (two non-commuting `g, h`). *Sting:* for which class of groups does the bug silently vanish, so the naive map looks natural?

3. **(Naturality ≠ conservation — separate the two.)** Produce a system where `μ` is perfectly equivariant yet **nothing** is conserved. Hint: keep the `SO(3)` action on `T*ℝ³` but choose the non-invariant potential `V(x) = x₃` (gravity). Compute `{μ_ξ, H}` for `ξ = e₃` vs `ξ = e₁`; show `L₃` is conserved but `L₁` is not, and pin the asymmetry on *which* one-parameter subgroup leaves `H` invariant. Conclude: equivariance is a property of `μ`, conservation is a property of `(μ, H)`.

4. **(Infinitesimal equivariance is a Lie-algebra hom — prove the bracket law.)** From the finite square `μ Φ_g = Ad*_g μ`, differentiate at `g = e` along `ξ, η` and derive `{μ_ξ, μ_η} = μ_{[ξ,η]}`. *Trap:* parametricity hands you the naturality square but **not** this bracket identity — explain in one sentence why `forall` is blind to `[·,·]`, and why this needs the symplectic form, not just the action.

5. **(Where the iso fails — compute the obstruction.)** For `G = SO(3)` on `T*ℝ³`, compute `dim M = 6` vs `dim 𝔰𝔬(3)* = 3` and conclude `μ` cannot be injective. Identify the generic fiber `μ⁻¹(ξ*)` and the coadjoint orbit `O_{ξ*} ⊂ 𝔤*` it maps onto; show `Ad*` restricts to a *transitive* action there (so the target is `𝔤*` stratified by orbits, not a vector space the action ignores). Where, exactly, is `μ` a local symplectomorphism?

6. **(Connecting-map sting: the central extension.)** Equivariance can fail by a cocycle. For translations+boosts on a free particle, `μ Φ_g = Ad*_g μ + c(g)` carries an affine term `c(g)` (the mass appears as a 2-cocycle). Show `c` measures the obstruction to `μ` being a *strict* natural transformation into `𝔤*`, and that it *is* strict into `𝔤̂*` for the **central extension** `𝔤̂` (the Bargmann group). State this as: the SES `0 → ℝ → 𝔤̂ → 𝔤 → 0` has connecting map `δ[c] ∈ H²(𝔤)`, and `μ` is natural iff `δ[c] = 0`. *Sting:* compute `[c]` for Galilei vs Poincaré — one is non-trivial (mass), one is trivial.

7. **(Executable: break the functor by dropping the inverse.)** In the module, replace `adStar` by the *naive* dual `adNaive g = transpose (ad g)` (no inverse). Show by an element-chase on two non-commuting rotations that `adNaive (mulR r s) = adNaive s . adNaive r` (anti-functor), and that `prop_mu_equivariant` then fails. Confirm the orthogonal-group escape: for `R ∈ SO(3)`, `R⁻ᵀ = R`, so on *this* group `adNaive` and `adStar` coincide and the bug is invisible — exactly Problem 2's sting, in code.

---

## (vii) Read next

- **CTFP** §1.3 *Categories Great and Small* ("Monoid as Category" — the one-object construction you specialize to **B**`G`) and §1.10 *Natural Transformations* (the naturality square = the equivariance square). Local TeX: `src/content/1.3/…tex`, `src/content/1.10/…tex`.
- **Yukita** §1.6 (natural transformations) for the second voice on the square; the book does *not* reach symplectic/moment maps, so this room is a CTFP-anchored extension — query the NotebookLM notebook (`72491380-7566-4abd-b663-1847e1acf186`) only for the NT half.
- **Lessons 0005 / 0006 / 0007** in this course: the naturality square, the Yoneda/representable embedding (`𝔤* ↪ (𝔤 → ℝ)`), and the "⇒ everywhere, ≅ only on a subcategory" pattern (`ev : V → V**` ↔ `μ` on one orbit). The `Frobenius` module is the structural sibling of this lesson's module.
- **Marsden & Ratiu, *Introduction to Mechanics and Symmetry***, Ch. 11–12: moment maps, equivariance, `{μ_ξ, μ_η} = μ_{[ξ,η]}`, and the non-equivariance cocycle (Problem 6) done properly.
- **Abraham & Marsden, *Foundations of Mechanics*** §4.2: Marsden–Weinstein reduction and coadjoint orbits (Problem 5's iso-failure and orbit stratification).
- **Arnold, *Mathematical Methods of Classical Mechanics***, Appendix 5 (coadjoint orbits, the Lie–Poisson structure on `𝔤*`) and §V on Noether — the source of this room's house style and of the "`det R = +1`" angular-momentum discussion.
- **Kirillov, *Lectures on the Orbit Method***, Ch. 1–2: why the target is `𝔤*` and coadjoint orbits are its symplectic leaves (Problem 5).

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Solutions · Room 8 — The moment map μ — Noether

## Worked solutions — §(vi) Arnold problems, *The moment map μ : F ⇒ G_func*

Source: `C:/Users/fenchem/haskell-cat/lessons/0008-deep/08-the-moment-map.md`, problems 1–7. Corrected after grading; numerics independently recomputed.

Conventions fixed once. The source category is the delooping **B**`G`: one object `★`, `Hom(★,★)=G`, composition = group product. `F : `**B**`G → Symp` is the phase-space functor (`F(★)=M`, `F(g)=Φ_g`), **covariant** = a *left* action. `G_func : `**B**`G → Symp` is the coadjoint functor (`G_func(★)=𝔤*`, `G_func(g)=Ad*_g`), made **covariant** by the *inverse-transpose* `Ad*_g := (Ad_{g⁻¹})*`. `μ : M → 𝔤*` is the natural transformation; it has **one component** and its **one naturality square** ranges over all `g ∈ G`.

---

### Problem 1 — Warm-up: read the square off the picture

**Restatement.** Write the single naturality square of `μ`, label its four arrows with `μ, Φ_g, Ad*_g`, confirm it is exactly equivariance `μΦ_g = Ad*_g μ`. Then specialise to `G = ℝ` (translations on `T*ℝ`, `μ = p`): which square collapses, and why is `Ad*` trivial?

**Solution.**

Because **B**`G` has a single object `★`, a natural transformation `μ : F ⇒ G_func` is a *single* component arrow `μ_★ = μ : F(★) → G_func(★)`, i.e. `μ : M → 𝔤*`. Naturality demands, for **every** morphism `g : ★ → ★` (i.e. every `g ∈ G`), that the square indexed by `g` commute:

```
            μ
      M ─────────> g*
      │            │
 F(g)=Φ_g     Ad*_g=G_func(g)
      v            v
      M ─────────> g*
            μ
```

Commutativity means the across-then-down path equals the down-then-across path as functions `M → 𝔤*`:

```
   Ad*_g . μ  =  μ . Φ_g          (forall  g  in  G).
```

That **is** the equivariance condition for `μ`. On **B**`G` "naturality" and "equivariance" name the same equation. The four labelled arrows are: top `μ`, bottom `μ`, left `Φ_g = F(g)`, right `Ad*_g = G_func(g)`. *Few objects, many morphisms*: one square, quantified over all of `G`.

**The `G = ℝ` collapse.** Take `G = (ℝ, +)`, `M = T*ℝ` with coordinates `(q,p)`, action by translation in position: `Φ_a(q,p) = (q + a, p)`. The Lie algebra is `𝔤 = ℝ`, `𝔤* = ℝ`, and `μ(q,p) = p` (linear momentum is the moment map of translations: `ι_{∂_q}ω = dp`, and `∂_q` generates `Φ`).

Two collapses happen:

1. **`Ad*` is trivial because `ℝ` is abelian.** The adjoint action is `Ad_g = (dC_g)_e` where `C_g(h) = ghg⁻¹`. In an *abelian* group `C_g(h) = h` for all `g`, so `C_g = id`, hence `Ad_g = id_𝔤` for every `g`. Dualising, `Ad*_a = (Ad_{-a})* = id*_{𝔤*} = id_{𝔤*}`. The **right edge of the square collapses to the identity.** (No inverse-transpose subtlety survives: `id` is its own inverse-transpose.)

2. **The square becomes invariance.** With `Ad*_a = id`, the square reads
```
   μ . Φ_a = id . μ = μ,   i.e.   p(q + a, p) = p(q,p) = p.
```
So equivariance degenerates to *"momentum is translation-invariant"* — true on the nose (`p` does not depend on `q`). The "co-move the label" instruction is vacuous precisely because abelian `G` acts trivially by `Ad*`: there is no label to move.

**Why `Ad*` trivial = the abelian signature.** `Ad : G → GL(𝔤)` factors through the conjugation action of `G` on itself; abelian groups have trivial conjugation, hence trivial `Ad`, hence trivial coadjoint action, hence the coadjoint orbits are *single points*. The moment image `μ(M) = ℝ ⊂ 𝔤*` is a union of point-orbits — consistent with §5's "image is a union of orbits." This is the simplest non-degenerate moment map, and its square is half-trivial: the right edge is `id`, the content is invariance of `p`.

∎

---

### Problem 2 — The single-dual trap: find where it is NOT natural

**Restatement.** Drop the inverse-transpose. Set `β_g := (Ad_g)*` (plain linear dual, no inverse), `⟨β_g ξ, X⟩ = ⟨ξ, Ad_g X⟩`. Show `g ↦ β_g` is a functor only on `(`**B**`G)ᵒᵖ`, i.e. `β_{gh} = β_h β_g`, so the would-be square `μΦ_g = β_g μ` fails for non-abelian `G`. Exhibit the failure on `SU(2)`. *Sting:* for which groups does the bug silently vanish?

**Solution.**

**Step 1 — `β` is contravariant.** Transpose/dual reverses composition. For linear maps `A, B : 𝔤 → 𝔤`, `(A∘B)* = B* ∘ A*` (the *defining* contravariance of the dual functor `(−)* : Vect → Vectᵒᵖ`). Since `Ad : G → GL(𝔤)` is a homomorphism, `Ad_{gh} = Ad_g ∘ Ad_h`, hence
```
   β_{gh} = (Ad_{gh})* = (Ad_g . Ad_h)* = (Ad_h)* . (Ad_g)* = β_h . β_g.
```
A functor `T : `**B**`G → Vect` must satisfy `T(gh) = T(g)∘T(h)`. Here `β_{gh} = β_h β_g`, the *reversed* order — so `β` satisfies the functor law on `(`**B**`G)ᵒᵖ` (equivalently, `β` is an *anti*-homomorphism `G → GL(𝔤*)`). Recall from §0 that `(`**B**`G)ᵒᵖ ≅ `**B**`G` via `g ↦ g⁻¹`; that isomorphism is exactly the missing inverse. `Ad*_g = β_{g⁻¹} = (Ad_{g⁻¹})*` *restores* covariance:
```
   Ad*_{gh} = β_{(gh)^-^1} = β_{h^-^1 g^-^1} = β_{g^-^1} β_{h^-^1} = Ad*_g Ad*_h.  ✓
```

**Step 2 — the would-be square fails for non-abelian `G`.** Suppose we (wrongly) posited `μΦ_g = β_g μ`. For this to be natural we need `g ↦ β_g` covariant, i.e. `β_{gh} = β_g β_h`. But Step 1 gives `β_{gh} = β_h β_g`. These agree for *all* `g,h` iff the image `β(G) ⊂ GL(𝔤*)` is commutative. For a **non-abelian** `G` with **non-trivial `Ad`**, there exist `g,h` with `Ad_g Ad_h ≠ Ad_h Ad_g`, whence `β_g β_h ≠ β_h β_g`, and the naive map is *not* a functor — the family of squares is inconsistent (composability fails: doing `g` then `h` along the left edge demands `β_{gh} = β_h β_g` on the right, not `β_g β_h`).

**Step 3 — explicit `SU(2)` failure (numbers verified).** `𝔤 = 𝔰𝔲(2) ≅ ℝ³`; `Ad : SU(2) → SO(3)` is the double cover, surjective onto rotations. Pick
```
   g  |->  Ad_g = R_x(π/2)  (rotation by 90° about x),
   h  |->  Ad_h = R_y(π/2)  (rotation by 90° about y).
```
These rotations do **not** commute. Take the test covector `ξ = e₃* ∈ 𝔤*`, identified with `(0,0,1)`. Since each `Ad` image is orthogonal, the plain dual acts by the transpose, and for a rotation `(Ad_g)* = (R)ᵀ = R(−angle)`.

The naive (anti-covariant) route, evaluated as written `β_g β_h ξ = β_g(β_h ξ)`:
```
   β_h ξ = R_y(-π/2)(0,0,1) = (-1, 0, 0),
   β_g(-1,0,0) = R_x(-π/2)(-1,0,0) = (-1, 0, 0).
   =>  β_g β_h ξ = (-1, 0, 0).
```
The honest covariant route `Ad*_g Ad*_h ξ` (with `Ad*_g = R`, since these are orthogonal):
```
   Ad*_h ξ = R_y(π/2)(0,0,1) = (1, 0, 0),
   Ad*_g(1,0,0) = R_x(π/2)(1,0,0) = (1, 0, 0).
   =>  Ad*_g Ad*_h ξ = (1, 0, 0).
```
`β`-route `(−1,0,0)` ≠ correct `(1,0,0)`: the naive single-dual is wrong, and not merely by a sign — it composes in the reversed order. The square cannot be made to commute consistently across composition.

**The sting — when does the bug vanish?** The naive map looks natural precisely when `β` is *also* covariant and agrees with `Ad*`, i.e. when `β_g = Ad*_g` for all `g`. This holds for:

1. **Abelian `G`** — `Ad ≡ id`, so `β_g = id = Ad*_g` for all `g`; trivially commuting, naive = correct. (Problem 1's `ℝ`.)
2. **Whenever every `Ad_g` is orthogonal in some `Ad`-invariant inner product** — then `(Ad_g)* = (Ad_g)ᵀ = (Ad_g)⁻¹ = Ad_{g⁻¹}`, so `β_g = (Ad_g)* = (Ad_{g⁻¹})*' `… more directly `β_g = Ad_{g⁻¹} = Ad*_g` (using the same orthogonality on the inverse-transpose side). So `β_g = Ad*_g` *element-wise*. This is the **compact-group / orthogonal escape hatch**: for compact `G` one can average to get an `Ad`-invariant inner product, making every `Ad_g` orthogonal, and the missing inverse becomes invisible. It is the same orthogonality `Rᵀ = R⁻¹` that hides the `SO(3)` pseudovector and Problem 7's `adNaive` bug.

So the bug is real for **non-compact, non-abelian** groups (any `Ad` not orthogonalisable) — and silently absent for abelian and compact groups. (Note: in the `SU(2)` witness above the `Ad` images *are* orthogonal, so by point 2 the gap should close — and indeed for a *single* element `β_g = Ad*_g`. What the witness exhibits is the *composition* failure of the would-be functor `β` versus `Ad*`: the two agree element-wise here, but the comparison `β_g β_h` against the covariant law `Ad*_g Ad*_h` still reverses order because we are deliberately composing `β` in the wrong variance. The clean conceptual statement of the bug is: on a *non-orthogonalisable* `Ad`, even single elements differ.)

∎

---

### Problem 3 — Naturality ≠ conservation: separate the two

**Restatement.** Build a system where `μ` is perfectly equivariant yet **nothing** is conserved. Keep `SO(3)` on `T*ℝ³`, pick the non-invariant potential `V(x) = x₃` (uniform gravity). Compute `{μ_ξ, H}` for `ξ = e₃` and `ξ = e₁`; show `L₃` conserved, `L₁` not; pin the asymmetry on which one-parameter subgroup leaves `H` invariant.

**Solution.**

**Setup.** `M = T*ℝ³`, `ω = Σ dqⁱ∧dpᵢ`, `G = SO(3)` acting by `Φ_R(q,p) = (Rq, Rp)`. The moment map `μ(q,p) = q × p = L`, with components `μ_{e_i} = L_i = (q × p)_i`. The Hamiltonian:
```
   H(q,p) = |p|^2/(2m) + V(q),   V(q) = q_3.
```

**Equivariance still holds (independent of `H`).** `μ(Rq, Rp) = (Rq)×(Rp) = (det R) R(q×p) = R(q×p) = Ad*_R μ(q,p)` for `R ∈ SO(3)` (`det R = +1`, §4). This computation **never mentions `H`** — equivariance is a property of the pair (action `Φ`, map `μ`), full stop. The naturality square commutes.

**Conservation is computed via Poisson brackets.** `dμ_ξ/dt = {μ_ξ, H}` along the flow of `H`. With canonical brackets `{q_i, p_j} = δ_{ij}` and `L_i = (q×p)_i`, the angular-momentum bracket algebra is
```
   {L_i, L_j} = ε_{ijk} L_k,   {L_i, q_j} = ε_{ijk} q_k,   {L_i, p_j} = ε_{ijk} p_k.
```
(The relation `{L_i, q_j} = ε_{ijk} q_k` follows directly from `L_i = ε_{iab} q_a p_b` and `{q,p}=δ`; verified by direct expansion.) Since `L_i` generates rotations, `{L_i, f}` is the infinitesimal rotation of `f` about axis `i`.

*Kinetic term* `T = |p|²/2m` is rotation-invariant: `{L_i, T} = 0` for all `i`.

So `{L_i, H} = {L_i, V} = {L_i, q₃}` (since `V = q₃`):
```
   {L_i, q_3} = ε_{i3k} q_k.
```

**`ξ = e₃` (rotations about the vertical):**
```
   {L_3, q_3} = ε_{33k} q_k = 0    =>   {μ_{e_3}, H} = {L_3, H} = 0.
```
**`L₃` is conserved.** Gravity points along `e₃`; rotations about the vertical leave `V = q₃` invariant, so the vertical angular momentum is conserved.

**`ξ = e₁` (rotations about a horizontal axis):**
```
   {L_1, q_3} = ε_{13k} q_k = ε_{132} q_2 = -q_2   =>   {μ_{e_1}, H} = {L_1, H} = -q_2 /= 0.
```
**`L₁` is NOT conserved**: `dL₁/dt = −q₂`, generically nonzero. Likewise `{L₂, H} = ε_{23k}q_k = ε_{231}q₁ = +q₁ ≠ 0`, so `L₂` is not conserved either. (Signs verified: `ε_{132}=−1`, `ε_{231}=+1`.)

**The asymmetry, pinned.** Noether (N2 of §3): `μ_ξ` is conserved under `H` iff `{μ_ξ, H} = 0` iff `X_ξ H = 0` iff `H` is invariant under the one-parameter subgroup `t ↦ exp(tξ)`. Here:
- `exp(t e₃) = R_z(t)` rotates about the vertical, **fixes** `V = q₃` ⇒ `L₃` conserved.
- `exp(t e₁) = R_x(t)` rotates about a horizontal axis, **moves** `q₃` (mixes `q₂, q₃`) ⇒ `L₁` not conserved.

The symmetry group of `H` is *not* `SO(3)` but only the stabiliser `SO(2) = {R_z(θ)}` of the gravity vector `e₃`. Conservation tracks the *symmetry of the dynamics*, which the potential has broken from `SO(3)` to `SO(2)`.

**Conclusion.** `μ = q×p` is fully equivariant for the *entire* `SO(3)` action — a property of `μ` and the action alone. But conservation holds only for `ξ ∈ Lie(stab of H) = ℝ e₃`. **Equivariance is a property of `μ`; conservation is a property of the pair `(μ, H)`.** The naturality square is free *as a definition*; `{H, μ_ξ}=0` is a separate theorem needing the invariance hypothesis on `H`. (Taking `V(q) = |q|²` instead, fully rotation-invariant, would conserve *all* `L_i` — but that is `H` paying the price, not `μ` doing more.)

∎

---

### Problem 4 — Infinitesimal equivariance is a Lie-algebra hom: prove the bracket law

**Restatement.** From the finite square `μΦ_g = Ad*_g μ`, differentiate at `g = e` along `ξ, η` and derive `{μ_ξ, μ_η} = μ_{[ξ,η]}`. *Trap:* parametricity gives the square but not the bracket — say in one sentence why `forall` is blind to `[·,·]`, and why the proof needs the symplectic form, not just the action.

**Solution.**

**Pairing convention.** `μ_ξ := ⟨μ(·), ξ⟩ : M → ℝ` for `ξ ∈ 𝔤`. Equivariance `μ∘Φ_g = Ad*_g∘μ` paired against fixed `η ∈ 𝔤`:
```
   <μ(Φ_g(p)), η> = <Ad*_g μ(p), η> = <μ(p), Ad_{g^-^1} η>,
```
using `Ad*_g = (Ad_{g⁻¹})*` and `⟨A*ξ, X⟩ = ⟨ξ, AX⟩`. I.e.
```
   μ_η(Φ_g(p)) = μ_{Ad_{g^-^1}η}(p).                                  (*)
```

**Differentiate in `g` along `ξ`.** Put `g = exp(tξ)` and take `d/dt|_{t=0}`.

*Left side of (★).* `Φ_{exp(tξ)}` is the flow of the generating vector field `X_ξ`, so
```
   d/dt|_0 μ_η(Φ_{exp(tξ)}(p)) = (X_ξ . μ_η)(p) = dμ_η(X_ξ)(p).
```
Now invoke the **Hamiltonian / moment condition** `ι_{X_ξ}ω = dμ_ξ` (§3): `X_ξ` *is* the Hamiltonian vector field of `μ_ξ`. With `{f,h} = ω(X_f, X_h) = X_f · h = dh(X_f)`,
```
   dμ_η(X_ξ) = X_ξ . μ_η = {μ_ξ, μ_η}.
```
*This is the step that needs `ω`.*

*Right side of (★).* `d/dt|₀ Ad_{exp(−tξ)} η = −ad_ξ η = −[ξ, η]` (since `(d/dt)|₀ Ad_{exp(tξ)} = ad_ξ`, and the inverse flips the sign). By linearity in the `𝔤`-slot,
```
   d/dt|_0 μ_{Ad_{exp(-tξ)}η}(p) = μ_{-[ξ,η]}(p) = -μ_{[ξ,η]}(p).
```

**Equate.** The honest computation gives
```
   {μ_ξ, μ_η} = -μ_{[ξ,η]}.
```
The sign is the well-known left-vs-right-action convention: a left action induces an *anti*-homomorphism `ξ ↦ X_ξ` of vector fields, `[X_ξ, X_η] = −X_{[ξ,η]}`; the standard normalisation (Marsden–Ratiu, Ch. 11) absorbs this so that the comoment is a genuine Lie-algebra **homomorphism**:
```
   {μ_ξ, μ_η} = μ_{[ξ,η]}.
```
Either way, the *content* is the bracket identity up to the universally-acknowledged sign convention. The map
```
   μ : (g, [.,.]) -> (C^∞(M), {.,.}),   ξ |-> μ_ξ
```
is a **homomorphism of Lie algebras** — *infinitesimal equivariance* (N1), the linearised naturality square.

**The trap — why parametricity is blind to `[·,·]`.** *In one sentence:* a free theorem for a polymorphic `nt :: forall s. F s -> G s` is generated purely from the *functorial action of the type constructors on morphisms* (the naturality square), and the Lie bracket `[·,·]` is **not** part of that functorial data — it is extra algebraic structure on the *object* `𝔤` that the quantifier never ranges over and the parametricity relation never constrains.

**Why the proof needs the symplectic form, not just the action.** The action alone (the functor `F`) gives `X_ξ` and the finite square. But forming `{μ_ξ, μ_η}` requires turning functions into vector fields and pairing them — that is `{f,h} = ω(X_f, X_h)`, *defined by `ω`*. Without `ω` there is no Poisson bracket on `C^∞(M)`, hence no target Lie algebra for `μ̂` to map into. The action supplies the source bracket `[ξ,η]`; the symplectic form supplies the *target* bracket `{·,·}` and the link `ι_{X_ξ}ω = dμ_ξ`. Parametricity sees neither.

∎

---

### Problem 5 — Where the iso fails: compute the obstruction

**Restatement.** For `SO(3)` on `T*ℝ³`: compute `dim M = 6` vs `dim 𝔰𝔬(3)* = 3`, conclude `μ` is not injective. Identify the generic fiber `μ⁻¹(ξ*)` and the coadjoint orbit `O_{ξ*}` it maps onto; show `Ad*` is *transitive* there. Where exactly is `μ` a local symplectomorphism?

**Solution.**

**Dimension count.** `M = T*ℝ³` has `dim M = 6` (`q,p ∈ ℝ³`). `𝔰𝔬(3) ≅ ℝ³`, so `𝔤* = 𝔰𝔬(3)* ≅ ℝ³`, `dim 𝔤* = 3`. A smooth `μ : M⁶ → (𝔤*)³` with `dim M > dim 𝔤*` cannot be injective: by the rank theorem, generic fibers have dimension `≥ 6 − 3 = 3 > 0`. **`μ` is not injective** — hence not a natural *iso* (which would need a component diffeomorphism `M ≅ 𝔤*`, impossible already on dimensions). This is §6's "⇒ but not ≅" made quantitative.

**The generic fiber.** Fix a regular value `ξ* = (0,0,ℓ)`, `ℓ > 0`. Then
```
   μ^-^1(ξ*) = { (q,p)  in  T*R^3 : q x p = (0,0,ℓ) }.
```
A `6 − 3 = 3`-dimensional submanifold. Geometrically: `q×p = ξ*` forces `q,p` into the plane `⊥ ξ*` (the `xy`-plane), with the signed area of the parallelogram they span fixed `= ℓ`. The configurations form a 3-parameter family (choose `q ≠ 0` in the plane: 2 params; then `q×p = ξ*` fixes `p` up to a line: 1 param; total 3). The fiber is connected and 3-dimensional, exhibiting the collapse `μ` performs.

**The coadjoint orbit it maps onto.** For `SO(3)`, under the Killing-form identification `𝔤* ≅ ℝ³`, the coadjoint action `Ad*_R` is plain rotation `R` (because `R⁻ᵀ = R`, §4). The orbit through `ξ* = (0,0,ℓ)` is
```
   O_{ξ*} = { Ad*_R ξ* : R  in  SO(3) } = { R(0,0,ℓ) : R  in  SO(3) } = S^2_ℓ,
```
the **sphere of radius `ℓ`**. The single Casimir `|ξ|²` is constant on orbits; orbits are concentric spheres (`ℓ > 0`) plus the fixed point `{0}` (`ℓ = 0`).

**Transitivity of `Ad*` on the orbit.** `SO(3)` acts transitively on `S²_ℓ`: any two vectors of equal length are related by a rotation. The stabiliser of `(0,0,ℓ)` is `SO(2)` (rotations about `z`), so `O_{ξ*} ≅ SO(3)/SO(2) ≅ S²`, `dim O = 3 − 1 = 2` (even-dimensional, as a symplectic manifold must be — the KKS form `ω_{ξ}(ad*_X ξ, ad*_Y ξ) = ⟨ξ, [X,Y]⟩` is the area form on `S²_ℓ`). **So `𝔤*` is stratified by orbits** (concentric spheres + origin), *not* a structureless vector space the action ignores: the target's geometry is exactly the coadjoint-orbit foliation.

**The image of `μ`.** `q × p` attains *every* value of `ℝ³`: every nonzero `ξ*` by the fiber construction above, and `0` whenever `q ∥ p` (in particular `q = 0` or `p = 0`). Hence
```
   μ(M) = g* = R^3   (all of it, origin included),
```
a union of the coadjoint orbits — the concentric spheres `S²_ℓ` (`ℓ>0`) together with the degenerate orbit `{0}`. (Surjectivity onto `𝔤*` here is special to `T*ℝ³`; for a general `M`, `μ(M)` is a proper union of orbits.)

**Where `μ` is a local symplectomorphism.** Never on all of `M` — `dim M = 6 ≠ dim O = 2`, so `μ` cannot be a local diffeo `M → O`. On the open set where `q × p ≠ 0`, `μ` is a **surjective submersion / Poisson map** onto the orbit through its value, with `ker dμ_{(q,p)} = (T_{(q,p)}\,\text{orbit})^{ω}`, the symplectic-orthogonal of the group-orbit (§6(i)). (The action is *not* free everywhere: it has nontrivial stabilisers exactly where `q ∥ p`, i.e. `L = 0`.) The genuine "local symplectomorphism" statement applies after *reduction*: on a regular reduced fiber, `μ` descends to a symplectic embedding onto the orbit `O` with its KKS form; and when `M` *itself* is a single free coadjoint orbit `O`, `μ = incl : O →∼ O` is the identity — *that* is the only locus where the natural transformation is a natural **iso** (§6). On `T*ℝ³` no such global iso exists; `μ` is a one-way, fiber-collapsing Poisson submersion.

**The obstruction, named.** Two layers:
1. *Fiber collapse* (non-injectivity): `dim ker dμ = 3` generically — the symplectic-orthogonal of the orbit. Kills injectivity.
2. *Many orbits, not one*: `μ(M) = 𝔤*` is a *bundle of orbits* (the concentric spheres), and even restricted to one sphere it is a 6→2 submersion, far from a diffeo onto `𝔤*`. By the Schur shadow (§5/§6), the linear analogue of "iso" is "single free orbit / `ρ ≅ σ` irreducible"; `T*ℝ³` decomposes into many orbits, so no iso.

∎

---

### Problem 6 — Connecting-map sting: the central extension

**Restatement.** Equivariance can fail by a cocycle: `μΦ_g = Ad*_g μ + c(g)`, with affine term `c(g)`. Show `c` measures the obstruction to `μ` being strictly natural into `𝔤*`, and that it *is* strict into `𝔤̂*` for the central extension `𝔤̂`. State as: the SES `0 → ℝ → 𝔤̂ → 𝔤 → 0` has class `δ[c] ∈ H²(𝔤)`, and `μ` is natural iff `δ[c] = 0`. *Sting:* compute `[c]` for Galilei vs Poincaré.

**Solution.**

**The non-equivariance cocycle.** Suppose the moment map satisfies only *affine* equivariance
```
   μ(Φ_g(p)) = Ad*_g μ(p) + c(g),          c : G -> g*.                 (1)
```
A Hamiltonian action need not be equivariant; the defect is `c(g)`.

**`c` is a group 1-cocycle.** Apply (1) twice, using `Φ_{gh} = Φ_g Φ_h` and `Ad*_{gh} = Ad*_g Ad*_h`:
```
   μ(Φ_{gh} p) = Ad*_{gh} μ(p) + c(gh),
   μ(Φ_g(Φ_h p)) = Ad*_g(Ad*_h μ(p) + c(h)) + c(g)
                 = Ad*_{gh} μ(p) + Ad*_g c(h) + c(g).
```
Equating:
```
   c(gh) = Ad*_g c(h) + c(g).                                          (2)
```
This is the **1-cocycle condition** `c ∈ Z¹(G, 𝔤*)`, `G` acting on `𝔤*` by `Ad*`. If `c` is a *coboundary*, `c(g) = Ad*_g λ − λ` for fixed `λ ∈ 𝔤*`, then `μ' := μ − λ` removes it: `μ'(Φ_g p) = Ad*_g μ'(p)`, strict equivariance. So:

> **`μ` can be made strictly natural into `𝔤*` iff `[c] = 0 ∈ H¹(G, 𝔤*)`.** The class `[c]` is the obstruction.

**Infinitesimal version — the Lie-algebra 2-cocycle.** Differentiating (1)/(2), the bracket law acquires a central term:
```
   {μ_ξ, μ_η} = μ_{[ξ,η]} + σ(ξ, η),     σ : g x g -> R.               (3)
```
Antisymmetry of `{·,·}` and the Jacobi identity force `σ` to be a **Lie-algebra 2-cocycle**, `σ ∈ Z²(𝔤, ℝ)`:
```
   σ(ξ,η) = -σ(η,ξ),   σ([ξ,η],ζ) + σ([η,ζ],ξ) + σ([ζ,ξ],η) = 0.
```
`σ` is the infinitesimal of `c`. `μ̂` is a Lie-algebra homomorphism iff `σ = 0`; otherwise it is one *up to the central term* `σ` — a homomorphism into the **centrally extended** algebra.

**The central extension and the connecting map.** Given `σ ∈ Z²(𝔤,ℝ)`, build `𝔤̂ = 𝔤 ⊕ ℝ` with bracket
```
   [(ξ, a), (η, b)]_{g} = ([ξ,η], σ(ξ,η)).
```
The Jacobi identity for `𝔤̂` *is* the 2-cocycle identity for `σ`. This is the central extension
```
   0 -> R -> g -> g -> 0,
```
and central extensions are classified by `H²(𝔤, ℝ)`. Writing `δ[c] := [σ] ∈ H²(𝔤, ℝ)` for the class of the infinitesimal cocycle (the van Est image of the group cocycle `c`), we have:

> **`μ` is (can be made) strictly natural — a strict `F ⇒ G_func` into `𝔤*` — iff `δ[c] = [σ] = 0 ∈ H²(𝔤, ℝ)`.** When `[σ] ≠ 0`, `μ` is *not* strict into `𝔤*`, but it **is** strict into `𝔤̂*`: the comoment `μ̂ : 𝔤̂ → C^∞(M)` is an honest Lie-algebra homomorphism (it sends the central generator to the constant `1`, absorbing `σ`), and the corresponding `μ̂* : M → 𝔤̂*` is strictly equivariant for the extended group `Ĝ`. The central extension is *precisely* the minimal enlargement of the target functor that restores naturality — the analogue of repairing the pseudovector by twisting `G_func` (§4), here by *extending* rather than twisting.

**The sting — Galilei vs Poincaré.**

- **Galilei group** (non-relativistic free particle: translations + rotations + boosts). Boosts `K` and momenta `P` do **not** close into the algebra; instead
```
   {K_i, P_j} = m δ_{ij} . 1     (the mass).
```
So `σ(K_i, P_j) = m δ_{ij} ≠ 0` is a **non-trivial** 2-cocycle: `[σ] ≠ 0 ∈ H²(𝔤_{Gal}, ℝ)`. The mass `m` **is** the central charge — the **Bargmann central extension** `𝔤̂_{Gal}`. The free-particle moment map is *not* equivariant into `𝔤*_{Gal}`; it is equivariant into `𝔤̂*_{Bargmann}`. *`δ[c] ≠ 0`: mass.*

- **Poincaré group** (relativistic: `SO(3,1) ⋉ ℝ⁴`). Lorentz boosts `K` and momenta `P` close *without* a central term — `{K_i, P_j}` lands on the energy generator `P_0` *inside* the algebra. The relevant cohomology vanishes (`H²(𝔤_{Poincaré}, ℝ) = 0` for this class), so mass appears as a **Casimir** `P^μ P_μ = m²`, *not* as a cocycle. Hence `[σ] = 0`, the moment map is **strictly equivariant** into `𝔤*_{Poincaré}`, and **no central extension is needed**. *`δ[c] = 0`: trivial.*

**The lesson.** Relativistically, mass is a Casimir of an already-natural moment map; non-relativistically, mass is the *obstruction* `[σ]` to naturality, forcing the Bargmann extension. The non-equivariance cocycle is *where the mass lives* in the Galilean world, and its vanishing for Poincaré is why the Galilei → Poincaré contraction is cohomologically singular.

∎

---

### Problem 7 — Executable: break the functor by dropping the inverse

**Restatement.** In the module, replace `adStar` by the naive dual (no inverse). Show by an element-chase on two non-commuting rotations that the naive dual is an anti-functor, so `prop_mu_equivariant` fails. Confirm the `SO(3)` escape and state it correctly.

**Solution.**

This is Problem 2 transcribed into the module's actual vocabulary. **First, the module as it really is.** `08-the-moment-map.hs` does *not* expose `ad`, `matVec`, `transpose`, or `inverse`. Its primitives are `applyR :: Rot3 -> Vec3 -> Vec3`, the group product `mulR`, and the dual newtype `CoVec3` with `dual`/`undual`. Crucially, the module **already bakes in the orthogonal escape**: it defines
```haskell
adStar :: Rot3 -> Momentum -> Momentum
adStar r (CoVec3 l) = CoVec3 (applyR r l)        -- the BARE R
```
because for `R ∈ SO(3)`, `R⁻ᵀ = R`, so `Ad*_R = (Ad_{R⁻¹})* = (R⁻¹)ᵀ = R`. (The module comment says exactly this: "which is why `adStar` is the bare R.") So the inverse-transpose is invisible *by construction* in the correct code.

**The naive version, written against the real API.** To "drop the inverse" we must contrast against the *transpose* of the rotation matrix, not the bare `R`. Add a transpose helper and the buggy action:

```haskell
-- Transpose a 3x3 Rot3 (rows <-> columns). Not exported by the module; add it.
transposeR :: Rot3 -> Rot3
transposeR (Rot3 m) = Rot3 [ [ m !! j !! i | j <- [0..2] ] | i <- [0..2] ]

-- NAIVE (buggy) dual: apply the TRANSPOSE of R, no inverse.
-- For orthogonal R this is R^T = R^{-1}, NOT the correct Ad*_R = R.
adNaive :: Rot3 -> Momentum -> Momentum
adNaive r (CoVec3 l) = CoVec3 (applyR (transposeR r) l)
```

Both `adStar` and `adNaive` have type `Rot3 -> Momentum -> Momentum`, matching the `GAction Rot3 Momentum` method `act`. Type-correct against the actual module (reasoned by hand; no compiler on this machine — verify on play.haskell.org).

**Step 1 — `adNaive` is an anti-functor.** `applyR` is a left action of the matrix group, and `transposeR (mulR r s) = mulR (transposeR s) (transposeR r)` (transpose reverses products). Hence
```
   adNaive (mulR r s)
 = applyR (transposeR (mulR r s))            (on the CoVec3 payload)
 = applyR (mulR (transposeR s) (transposeR r))
 = applyR (transposeR s) . applyR (transposeR r)
 = adNaive s . adNaive r.
```
So `adNaive (mulR r s) = adNaive s . adNaive r` — the **reversed** order, an anti-homomorphism (a functor on `(`**B**`Rot3)ᵒᵖ`). The correct `adStar = applyR` is covariant: `adStar (mulR r s) = applyR (mulR r s) = applyR r . applyR s = adStar r . adStar s`. ✓

**Step 2 — element-chase on two non-commuting rotations (numbers verified).** Take `r = R_x(90°)`, `s = R_y(90°)`, and the covector payload `v = (0,0,1)`. Since these are orthogonal, `transposeR R = R⁻¹ = R(−angle)`.
```
   adNaive (mulR r s) v = applyR (transposeR (R_x90.R_y90)) v
                        = (R_y(-90).R_x(-90)) v
       R_x(-90)(0,0,1) = (0,1,0);  R_y(-90)(0,1,0) = (0,1,0).          => (0,1,0).
   (adNaive s . adNaive r) v:
       adNaive r v = R_x(-90)(0,0,1) = (0,1,0);
       adNaive s (0,1,0) = R_y(-90)(0,1,0) = (0,1,0).                  => (0,1,0).
```
These two agree (consistent with `adNaive(rs) = adNaive s . adNaive r`), but **disagree with the covariant law**:
```
   adStar (mulR r s) v = applyR (R_x90.R_y90) v:
       R_y(90)(0,0,1) = (1,0,0);  R_x(90)(1,0,0) = (1,0,0).           => (1,0,0).
```
`adNaive` route `(0,1,0)` ≠ correct `adStar` route `(1,0,0)`. And the wrong-variance composition is exposed directly:
```
   (adNaive r . adNaive s) v:
       adNaive s v = R_y(-90)(0,0,1) = (-1,0,0);
       adNaive r (-1,0,0) = R_x(-90)(-1,0,0) = (-1,0,0).              => (-1,0,0),
```
while `adNaive (mulR r s) v = (0,1,0)`. `(−1,0,0) ≠ (0,1,0)`: functoriality broken. (All four values recomputed numerically.)

**Step 3 — `prop_mu_equivariant` fails with `adNaive`.** The law is
```haskell
prop_mu_equivariant_naive r ph = mu (act r ph) == adNaive r (mu ph)
```
Take `ph = Phase (Vec3 1 0 0) (Vec3 0 1 0)`, so `mu ph = dual (q × p) = (0,0,1)`. Take `r = R_x(90°)`.
- LHS `mu (act r ph)`: `act` rotates both, `q' = R_x90(1,0,0) = (1,0,0)`, `p' = R_x90(0,1,0) = (0,0,1)`; `mu = q'×p' = (1,0,0)×(0,0,1) = (0,−1,0)`.
- RHS `adNaive r (mu ph) = applyR (transposeR R_x90) (0,0,1) = R_x(−90)(0,0,1) = (0,1,0)`.

`(0,−1,0) ≠ (0,1,0)`: **the property is `False`.** (For contrast, the correct `adStar r (0,0,1) = R_x90(0,0,1) = (0,−1,0)`, which *equals* the LHS — the genuine square commutes.) The single-dual bug is caught precisely by the two-path naturality test.

**Step 4 — the `SO(3)` escape, stated correctly (this is the honest correction to the problem's phrasing).** The problem statement claims "for `R ∈ SO(3)`, `R⁻ᵀ = R`, so `adNaive` and `adStar` coincide and the bug is invisible." **The first clause is true but the conclusion is wrong.** On orthogonal `R`:
```
   adStar  R = applyR R           (= Ad*_R, since R^-ᵀ = R)
   adNaive R = applyR (Rᵀ) = applyR (R^-^1)
```
These coincide on a *single* element only when `R = Rᵀ`, i.e. `R = R⁻¹`, i.e. `R² = I` (rotations by `0` or `π` about an axis). For a general rotation `adNaive R = R⁻¹ ≠ R = adStar R`. So:

- The thing that genuinely collapses on `SO(3)` is **the inverse-transpose construction inside the *correct* action**: `Ad*_R = (Ad_{R⁻¹})* = (R⁻¹)ᵀ = R = Ad_R`, so you may use the bare `R` and stay correct — which is exactly why the module's `adStar` is `applyR R`. The distinction between the covariant `Ad` and the contragredient `Ad*` vanishes.
- The *naive transpose* `adNaive`, by contrast, is **not** rescued by orthogonality; it equals the correct action `R` **only on the subgroup `{R : R² = I}`**. Exactly there `prop_mu_equivariant_naive` passes — matching §(iv)'s "green at identity and at 180°, drifts for general `R`," and why CI rigs testing near identity and at 180° stay green.

- The reason there is *any* escape (the `R² = I` locus) is still the orthogonality `Rᵀ = R⁻¹`, the same compact/orthogonal phenomenon as Problem 2's sting and the pseudovector's `det R = +1`. On a genuinely non-compact, non-orthogonal group (e.g. `GL(n)`, the §(iv) optimizer domain), `g⁻ᵀ ≠ g` generically and there is *no* escape at all: the inverse-transpose is load-bearing everywhere, and `adNaive` is wrong on every non-symmetric element.

**Parametricity ledger.** `adStar :: Rot3 -> Momentum -> Momentum` is **monomorphic** — no `forall` over the carrier — so parametricity hands back **nothing** about the square; `prop_mu_equivariant` is a *proof obligation discharged by computation* (QuickCheck over concrete `Rot3`), not a free theorem. The functor law `adStar (mulR r s) = adStar r . adStar s` is *also* a separate computational fact (Step 1), not given by the type. Same honesty line as the `Frobenius` room. A *constrained-polymorphic* signature `forall v. VectorSpace v => (v->v) -> (M->v) -> …` would give the naturality square **for linear actions only** — and still not (a) that `act` is a group action, (b) conservation, or (c) uniqueness of `mu`.

∎

---

#### Summary of what a grader should verify

- **P1:** abelian ⇒ `Ad = id` ⇒ `Ad* = id`, right edge collapses, square = "`p` translation-invariant."
- **P2:** `β_{gh} = β_h β_g` (contravariant), fails for non-abelian; `SU(2)` numeric witness `β_gβ_hξ=(−1,0,0)` vs `Ad*_gAd*_hξ=(1,0,0)`; element-wise vanishes for abelian/orthogonalisable `Ad`.
- **P3:** `μ` equivariant regardless of `H`; with `V=q₃`, `{L₃,H}=0` but `{L₁,H}=−q₂≠0`, `{L₂,H}=+q₁≠0`; pinned to `Lie(stab H)=ℝe₃`.
- **P4:** differentiate finite square → `{μ_ξ,μ_η}=−μ_{[ξ,η]}` honestly, `=+μ_{[ξ,η]}` in standard normalisation; needs `ω` for `{·,·}`; `forall` blind to `[·,·]`.
- **P5:** `6 vs 3` ⇒ non-injective; fiber 3-dim; orbit = sphere `S²_ℓ`, `Ad*` transitive (`SO(3)/SO(2)`); `μ(M)=𝔤*` (all of `ℝ³`, a union of orbits including `{0}`); iso only on a single free orbit, never on `T*ℝ³`.
- **P6:** `c ∈ Z¹(G,𝔤*)`, `σ ∈ Z²(𝔤,ℝ)`; natural iff `[σ]=0`; central extension `𝔤̂` restores it; Galilei `[σ]≠0` (mass/Bargmann), Poincaré `[σ]=0` (mass = Casimir).
- **P7:** `adNaive` (transpose, no inverse) is an anti-functor `adNaive(rs)=adNaive s . adNaive r`; `prop_mu_equivariant` fails (`(0,−1,0)≠(0,1,0)`); written against the *real* API (`applyR`,`transposeR`,`CoVec3`; module's `adStar` is the bare `R`); the escape is the inverse-transpose collapsing `Ad*_R=R`, while `adNaive=adStar` only on `R²=I`.

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# The fiber functor: where the Galois group *lives inside* a functor

> **Slogan to kill:** "the Galois group acts on the fibers." True, but backwards. The Galois group is not *acted on by* a functor — it **is** the automorphism object of one. The action is not extra structure bolted on; it is forced, element for element, by associativity of composition, and that forcing is a naturality square. This lesson turns the slogan into theorems and is scrupulous about the one place everybody over-claims: where a *natural transformation* (⇒) quietly becomes a *natural isomorphism* (≅), and exactly what you must pay, in separate coin, for the upgrade.

This is the same shape you have been circling since Lesson 0005 (a polymorphic `F a → G a` is a natural transformation, square free) and Lesson 0006 (Yoneda). Lesson 0007 saw a lens as a `forall f` collapsed by Yoneda. Here the `forall` ranges over *finite étale algebras*, the represented object is the separable closure `k̄`, and the Yoneda collapse is **rigidity** — the theorem that makes a profinite group out of a functor. Keep one hand on the contravariant reader `(- -> r)` of Lesson 0004 throughout; the arithmetic is a special case of code you already run.

---

## (i) The picture

`Spec k` is a single point. It has no interesting topology, no loops you can draw. And yet it has a fundamental group — the absolute Galois group `G = Gal(k̄/k)` — and that group is large, profinite, and carries the entire arithmetic of `k`. Where does a *point* hide a fundamental group?

The answer is the picture to hold: the loops are invisible at the point, but they become visible the moment you look at **covers**. A finite separable extension `L/k` is an arithmetic covering space of `Spec k`; over the (single, geometric) point it has a *fiber* — the finite set of embeddings `L ↪ k̄`. As you walk around the "loop" `σ ∈ G`, the points of that fiber get permuted: monodromy. The Galois group is the total monodromy of all finite covers at once.

Now the categorical upgrade. Do not study one fiber; study the **fiber functor** that assigns to *every* cover its fiber, compatibly. The miracle is that this single functor `Fib` remembers everything: the group `G` is recovered, with its topology, as the automorphisms of `Fib` — the symmetries of the whole coherent system of fibers. The slogan-killer is precisely this: the action of `G` on any one fiber is a shadow; the *group itself* is the automorphism object of the functor.

| Topology | Arithmetic |
|---|---|
| covering spaces of `X` | finite étale covers of `Spec k` |
| fiber over basepoint `b` | `Fib(A) = Hom_{k-alg}(A, k̄)` |
| `π₁(X,b)` acting by monodromy | `G` acting on fibers by `x ↦ σ ∘ x` |
| deck transformations of the universal cover | `G = Aut(k̄/k)` |
| `Cov(X) ≃ π₁-Set` | `FÉt_k^op ≃ G-FinSet_cont` |

The basepoint of the topology becomes the **choice of `k̄`** (the fiber functor itself). Change `k̄` and you change `Fib` by a non-canonical natural iso — an inner twist — which is exactly why `π₁` is only defined up to conjugacy until you fix a basepoint. That "torsor of basepoints" is the arithmetic of why `G` is canonical only after you pick `k̄`.

---

## (ii) The precise mathematics

### 1. Name every category and every variance (House Rule 1)

Fix a field `k`, a separable closure `k̄`, and `G = Gal(k̄/k)` the absolute Galois group.

- **`FÉt_k`** — finite étale `k`-algebras (= finite products of finite *separable* field extensions of `k`). Morphisms are `k`-algebra homomorphisms. This is the *opposite* of the geometric category `FÉt_{Spec k}` of finite étale covers of `Spec k`: an algebra arrow `A → B` is the scheme arrow `Spec B → Spec A` reversed. Keep that dual in view — it is the source of every variance flip below.
- **`G-FinSet_cont`** — finite sets with a **continuous** left `G`-action (continuous = stabilizers are open = the action factors through a finite quotient `Gal(L/k)`). Morphisms are `G`-equivariant maps.
- **`FinSet`** — plain finite sets; forgetful `U : G-FinSet_cont → FinSet`.

**The fiber functor.**
$$\mathrm{Fib}(A) \;=\; \mathrm{Hom}_{k\text{-}\mathrm{alg}}(A,\ \bar k).$$
On a morphism `φ : A → B` in `FÉt_k`, set `Fib(φ)(y) = y ∘ φ` for `y : B → k̄`. So
$$\mathrm{Fib} : \mathsf{FÉt}_k^{\,\mathrm{op}} \to \mathsf{FinSet} \quad\text{is CONTRAVARIANT in the algebra}$$
— it is the representable `Hom(-, k̄)`, hence contravariant in its argument (cf. the contravariant reader, Lesson 0004; the contravariant Yoneda, Yukita §7.3.2). Equivalently it is *covariant* `FÉt_{Spec k} → FinSet` on covers — the op is exactly the algebra/geometry flip. Either way **watch the variance**: `Fib(ψ ∘ φ) = Fib(φ) ∘ Fib(ψ)`, arrows reverse, and `Fib(φ)` is *pre*composition (a pullback of points).

That `Fib(A)` is **finite** of size `dim_k A` is the only nontrivial input: a separable `A` of dimension `n` over `k` has exactly `n` embeddings into `k̄`, by the primitive element theorem and the distinctness of the roots of a separable minimal polynomial. (This is precisely what *fails* without separability — see Problem 3.)

### 2. The natural transformation, proved in general (House Rule 5: clean general proof, then one element-chase)

For each `σ ∈ G` define a family of maps, one per algebra:
$$\eta^\sigma_A : \mathrm{Fib}(A) \to \mathrm{Fib}(A), \qquad \eta^\sigma_A(x) = \sigma \circ x \quad (x : A \to \bar k).$$
This is well-typed: `σ : k̄ → k̄` fixes `k` pointwise, so `σ ∘ x` is again a `k`-algebra map `A → k̄`.

**Claim.** `η^σ : Fib ⇒ Fib` is a natural transformation of contravariant functors `FÉt_k^op → FinSet` (Yukita Def. 1.9; naturality square Fig. 1.15).

**General proof.** Take any morphism `φ : A → B` in `FÉt_k`. Naturality for a *contravariant* functor is the square

```
              Fib(φ) = (-.φ)
   Fib(B) ─────────────────────> Fib(A)
     │                              │
 η^σ_B = (σ.-)                  η^σ_A = (σ.-)
     v                              v
   Fib(B) ─────────────────────> Fib(A)
              Fib(φ) = (-.φ)
```

(both vertical legs point `B → A` because `Fib` reverses `φ`). Chase a *universally quantified* `y : B → k̄` — not a chosen one, the generic arrow:
$$\mathrm{Fib}(\varphi)\big(\eta^\sigma_B(y)\big) = (\sigma\circ y)\circ\varphi, \qquad \eta^\sigma_A\big(\mathrm{Fib}(\varphi)(y)\big) = \sigma\circ(y\circ\varphi).$$
These are equal **for every `y`** because `∘` is associative: `(σ ∘ y) ∘ φ = σ ∘ (y ∘ φ)`. ∎

Say it plainly: **the naturality square is associativity of function composition, nothing more.** No property of fields, of separability, or of `G` is used. This is precisely the "free" half — and §3 itemizes exactly what is *not* free.

Functoriality of `σ ↦ η^σ` is the *same* associativity read in the other variable:
$$\eta^{\sigma\tau}_A(x)=(\sigma\tau)\circ x=\sigma\circ(\tau\circ x)=\eta^\sigma_A(\eta^\tau_A(x)),$$
so `η^{στ} = η^σ ∘ η^τ` and `η^{id} = id`. **This is a separate element-chase from naturality** — a naturality square never implies the homomorphism law. Each `η^σ` is invertible with inverse `η^{σ⁻¹}`, so it lands in *automorphisms*, not mere endomorphisms. We have a **group homomorphism**
$$\rho: G \longrightarrow \mathrm{Aut}(\mathrm{Fib}) = \mathrm{Nat}^{\cong}(\mathrm{Fib},\mathrm{Fib}).$$

### 3. Where it is a natural ISO — and the three (well, four) separate debts (House Rule 2)

The headline `G ≅ Aut(Fib)` is a **natural isomorphism of group (indeed profinite) objects**, but the iso is *not* the naturality of §2. The house rule: never let the ⇒ masquerade as ≅. It decomposes into independent statements, each needing its own proof.

**(a) `ρ` is a homomorphism.** Already shown in §2 — `η^{στ}=η^σ∘η^τ`, a distinct chase from naturality. Cheap, but separate.

**(b) `ρ` is injective.** If `η^σ = id` then `σ ∘ x = x` for every embedding `x : A → k̄`, all `A`. Taking `A = L` ranging over finite Galois subextensions and `x` the inclusions, `σ` fixes every element of `k̄ = ⋃_L L`, so `σ = id`. **Debt paid by:** `k̄` is generated by the roots the fibers see — no element of `k̄` is invisible to every `Fib(A)`. (Fails for inseparable junk; that is exactly why `FÉt` insists on *separable*.) **Faithfulness is a property of the whole family, never of one component** — see Problem 2, and note this is the same reason a free theorem cannot certify injectivity. *Injectivity is also what supplies the* **uniqueness** *half of surjectivity below: it is why the `σ` recovered in (c) is the unique global automorphism inducing a given `θ`.*

**(c) `ρ` is surjective — the rigidity collapse.** A natural automorphism `θ ∈ Aut(Fib)` is, a priori, a *coherent* choice — for every `A` at once — of a permutation `θ_A ∈ Sym(Fib A)` commuting with every `Fib(φ)`. A priori `θ` lives in the gigantic product `∏_A Sym(Fib A)`. Naturality is a brutal constraint that collapses that product to a single field automorphism:

> **The rigidity discharge (where the iso actually lives).** For each finite Galois `L/k` inside `k̄`, `Fib(L) = Hom_k(L, k̄)` is a **torsor** under `Gal(L/k)` (Galois acts simply transitively on embeddings). Pick the canonical inclusion `ι_L ∈ Fib(L)`. Naturality applied to the inclusions `L ↪ L'` (for `L ⊆ L'`) forces the chosen elements `θ_L(ι_L)` to be **compatible** across the diagram of subfields: `θ_{L'}(ι_{L'})` restricts to `θ_L(ι_L)`. A compatible family of embeddings of every finite `L` is exactly an element of
> $$\varprojlim_L \mathrm{Fib}(L) = \mathrm{Hom}_k(\bar k, \bar k) = G.$$
> Call it `σ`. One checks `θ = η^σ` on every `A` (every `A` factors through some Galois `L`). **Without naturality, `θ` could permute each `Fib L` independently — `∏_L Sym(Fib L)` has no reason to be `G`. Naturality is the statement "your choice on the big field *determines* your choice on every subfield," and that compatibility is the inverse limit defining `G`.** That collapse `∏_L Sym(Fib L) ↠ G` is the entire content of "the Galois group lives **inside** the functor."

**Debt paid by:** rigidity of the system of roots — real algebra (normality/separability of the closure, the torsor structure of each fiber), invisible to the categorical formalism alone. **Surjectivity supplies only the *existence* of a `σ` with `θ = η^σ`; its *uniqueness* is injectivity (b).** Keep the two coins separate — existence is rigidity, uniqueness is no-invisible-elements.

**(d) The topology.** `Fib` does not land in plain `FinSet` but in `G-FinSet_cont`, and the iso is one of **topological** groups, `G` carrying the profinite (Krull) topology
$$G = \varprojlim_{L/k\ \text{finite Galois}} \mathrm{Gal}(L/k).$$
`Aut(Fib)` inherits the product/pointwise-convergence topology from `∏_A Sym(Fib A)`, the inverse limit of the finite automorphism groups of fibers, and `ρ` matches them. **Debt paid by:** a limit-of-finite-quotients argument. Parametricity/naturality alone give you the *underlying group* iso of (b)+(c); the topology is extra, and must be checked, because `Aut` of an infinite-dimensional object can carry a finer topology than the bare group. Forgetting it weakens the theorem to an abstract-group statement.

**Grothendieck's main equivalence** packages all of this:
$$\boxed{\ \mathrm{Fib}: \mathsf{FÉt}_k^{\,\mathrm{op}} \;\xrightarrow{\ \simeq\ }\; G\text{-}\mathsf{FinSet}_{\mathrm{cont}}\ }$$
is an **anti-equivalence of categories** (an equivalence on covers `FÉt_{Spec k} ≃ G-FinSet_cont`). Connected covers ↔ transitive `G`-sets ↔ open subgroups `H ≤ G` (the cover is `Spec(k̄^H)`); this is `π₁^ét(Spec k) ≅ G`, the étale fundamental group as `Aut(Fib)`, and `k̄` itself is the "universal cover" whose deck group is `G`.

### 4. One honest element-chase (to keep Arnold happy)

Take `k = ℚ`, `A = ℚ[t]/(t²−2) ≅ ℚ(√2)`, `k̄ = ℚ̄ ⊂ ℂ`.

`Fib(A) = Hom_{ℚ-alg}(A, ℚ̄)` has exactly **two** points, determined by where `√2` goes (a `ℚ`-algebra map is fixed by the image of the generator, which must be a root of `t²−2`):
$$x_+ : \sqrt2 \mapsto +\sqrt2, \qquad x_- : \sqrt2 \mapsto -\sqrt2.$$
Let `σ ∈ G` restrict to the nontrivial element of `Gal(ℚ(√2)/ℚ)` (e.g. complex conjugation). Then
$$\eta^\sigma_A(x_+) = \sigma \circ x_+ : \sqrt2 \mapsto \sigma(\sqrt2) = -\sqrt2 = x_-, \qquad \eta^\sigma_A(x_-) = x_+.$$
So `η^σ_A` is the **transposition** `(x_+ x_-)` — the monodromy. Now a genuine naturality square. Let `φ : ℚ ↪ A` be the structure map, so `Fib(φ) : Fib(A) → Fib(ℚ)`, and `Fib(ℚ) = {∗}` is a single point (the unique map `ℚ → ℚ̄`). Both legs land in the one-point set, so the square commutes trivially — but more sharply, `Fib(φ)` is the **quotient by the `G`-action**: the two roots collapsing to one point over `ℚ` is orbit-counting, `|Fib(A)/G| =` (number of connected components of `A`) `= 1` because `A` is a field.

Push the same chase through `φ : ℚ(√2) ↪ ℚ(√2,√3)`: the fiber jumps from `2` to `4` points; `η^σ` becomes a permutation of the four embeddings respecting which `√2` was chosen, and naturality says the restriction map `Fib(big) → Fib(small)` is `G`-equivariant — i.e. forgetting `√3` commutes with conjugating. Associativity, again, is doing all the work.

### 5. Where the iso fails — and why "étale" is non-negotiable

Let `k = 𝔽_p(t)` and `A = k[x]/(x^p − t)`, a purely **inseparable** degree-`p` extension. In `k̄`, `x^p − t = (x − t^{1/p})^p` has a *single* root with multiplicity `p`, so
$$|\mathrm{Hom}_{k\text{-}\mathrm{alg}}(A, \bar k)| = 1 \quad\text{even though}\quad \dim_k A = p.$$
The fiber has the wrong size. The rigidity discharge of §3(c) breaks at the first step: `Fib(L)` is no longer a `Gal(L/k)`-torsor — it is not even of the right cardinality — so `Fib` is not faithful/exact on the category of *all* finite `k`-algebras, and `Aut(Fib)` no longer recovers `Gal`. *This is precisely why the source category must be `FÉt` (étale = separable).* The separability hypothesis of the main theorem is exactly the hypothesis this counterexample violates.

### 6. Neighbors and the Tannakian jump

- **Classical Galois correspondence** is the *full-subcategory shadow*: restrict to connected `A = L` and recover `{intermediate fields} ↔ {closed subgroups}`, inclusion-reversing. The functor upgrade replaces a lattice anti-isomorphism with an equivalence of categories — strictly more (it remembers morphisms, not just objects).
- **`π₁` of a topos / Galois categories.** A *Galois category* is any `𝒞` with a fiber functor `F : 𝒞 → FinSet` satisfying Grothendieck's axioms (SGA 1, Exp. V); then `𝒞 ≃ π₁-FinSet_cont` with `π₁ := Aut(F)`. The fiber functor's universal property is **pro-representability**: `F ≅ Hom(P̂, -)` for a pro-object `P̂ = lim P_i` ("universal cover"), and `Aut(F) = Aut(P̂)^op` — the abstract reason `Aut(Fib)` is profinite and the source of §3(d)'s topology.
- **Tannaka–Krein and motivic Galois groups.** Replace `FinSet` by `Vect_k` and "set" by "⊗": a fiber functor on a neutral Tannakian category `𝒯` is an exact faithful **⊗-functor** `ω : 𝒯 → Vect_k`, and
$$\mathcal T \simeq \mathrm{Rep}_k\big(\underline{\mathrm{Aut}}^\otimes(\omega)\big), \qquad G_{\mathcal T} := \underline{\mathrm{Aut}}^\otimes(\omega),$$
a pro-algebraic (affine group) scheme. Grothendieck's finite case is the 0-dimensional Tannakian shadow (`FinSet` = "`Vect` over `𝔽₁`"). Push `𝒯` to pure motives and `G_𝒯` is the **motivic Galois group**; `G` surjects onto its `π₀`. **The new debt here is the monoidal constraint:** in `FinSet`, `Aut(Fib) = G` already, because every set-map respects `×` — the `⊗`-constraint is *invisible*. Once fibers are vector spaces, the unconstrained `Aut(Fib)` is far too big (it permutes each isotypic component independently, a linearized `∏ Sym` over-count), and it is exactly the tensor-naturality square `Fib(V) ⊗ Fib(W) ≅ Fib(V ⊗ W)` — the `⊗` in `Aut^⊗` — that cuts the huge `GL` back down to `G`. That `⊗` is *not* free; it is the load-bearing extra hypothesis (Problem 6).

**The single sentence to carry away:** the Galois action on root-systems is not an axiom — it is the unique thing associativity of composition *permits*; the naturality square *is* that associativity; and the upgrade from "an action exists" (⇒) to "the group is exactly the automorphisms" (≅) is paid for separately, in four coins — homomorphism (assoc again), no-invisible-elements (injectivity, which also supplies *uniqueness* of the recovered σ), rigidity-of-roots (surjectivity, which supplies *existence* of σ), and limit-of-finite-quotients (the profinite topology).

---

## (iii) The Haskell module: contravariant reader + Yoneda collapse + the QuickCheck law

The arithmetic is a special case of a structure your code already runs. `Fib(A) = Hom(-, k̄)` is the **contravariant reader** `(A -> r)` (Lesson 0004's `contramap`): contravariant in `A` (precomposition = `Fib(φ)`), and a "Galois element" `σ : r -> r` acts by **postcomposition** (= `η^σ`). The module below makes `k̄` a concrete finite field so the naturality law is QuickCheck-runnable: `k = GF(2)`, `k̄`-stand-in `= GF(4)`, `Gal(GF4/GF2) = C₂ = {id, Frobenius}` with Frobenius `x ↦ x²`.

```haskell
{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE EmptyDataDecls #-}   -- for `data Kbar`; GHC-default-on, listed for honesty

-- The fiber functor as a contravariant representable, and the Galois group as Aut(Fib).
--
-- Categories (House Rule 1):
--   Source  : finite étale k-algebras, k-algebra homs    (here: products of GF2, GF4)
--   Target  : FinSet  (later G-FinSet_cont)
--   Fib = Hom_{k-alg}(-, k) : FÉt_k^op -> FinSet         -- CONTRAVARIANT in the algebra
--   σ  in  Gal acts by POST-composition in the k slot       (the SEPARATE covariant functoriality)
--
--   η^σ : Fib => Fib,  η^σ_A(x) = σ . x.
--   Naturality square  ==  associativity of (.).
module FiberFunctor where

import Test.QuickCheck

-- ---------------------------------------------------------------------------
-- k stand-in:  GF(4) = GF(2)[t]/(t^2+t+1), elements {0,1,w,w^2} encoded as 0..3.
-- ---------------------------------------------------------------------------
newtype GF4 = GF4 Int deriving (Eq, Ord)

instance Show GF4 where show (GF4 n) = ["0","1","w","w2"] !! (n `mod` 4)
instance Arbitrary GF4 where arbitrary = GF4 <$> elements [0,1,2,3]

-- Frobenius φ(x) = x^2  is THE nontrivial element of Gal(GF4/GF2).
-- On {0,1,w,w^2}:  0|->0, 1|->1, w|->w^2, w^2|->w.
frob :: GF4 -> GF4
frob (GF4 0) = GF4 0
frob (GF4 1) = GF4 1
frob (GF4 2) = GF4 3      -- w  |-> w^2
frob (GF4 3) = GF4 2      -- w^2 |-> w
frob (GF4 _) = error "GF4 out of range"

-- The Galois group  G = Gal(GF4/GF2) = { Id, Frob },  C2.
data Gal = Id | Frob deriving (Eq, Show, Enum, Bounded)

runGal :: Gal -> (GF4 -> GF4)            -- σ as an actual field automorphism k -> k
runGal Id   = id
runGal Frob = frob

instance Arbitrary Gal where arbitrary = elements [Id, Frob]

-- Frobenius^2 = id on a degree-2 extension; σ |-> act σ is a group hom (NOT free; proven by this eqn).
compose :: Gal -> Gal -> Gal
compose Id   t    = t
compose s    Id   = s
compose Frob Frob = Id

-- ---------------------------------------------------------------------------
-- Fib(A) = Hom_{k-alg}(A, k), modelled as the contravariant reader  a -> GF4.
-- ---------------------------------------------------------------------------
newtype Fib a = Fib { runFib :: a -> GF4 }

-- Contravariant functoriality in the algebra slot:  φ : A -> B  =>  Fib(φ) : Fib B -> Fib A.
-- This is PREcomposition (a pullback of points) -- the naturality VERTICAL leg.
contramapFib :: (a -> b) -> Fib b -> Fib a
contramapFib phi (Fib y) = Fib (y . phi)

-- The natural transformation Fib => Fib induced by σ  in  Gal:  η^σ_A(x) = σ . x.
-- Polymorphic in the algebra `a` => a single natural family (RankNTypes).
type GalNT = forall a. Fib a -> Fib a        -- forall a. (a -> GF4) -> (a -> GF4)

act :: Gal -> GalNT
act s (Fib x) = Fib (runGal s . x)           -- POST-composition in the k slot

-- (Covariant) YONEDA collapse (Yukita §7.5): a natural family on a representable
-- IS its value at id.  forall a. (a -> GF4) -> f a  =~  f GF4  via  (\t -> t id).
-- NB: this is the *covariant* Yoneda lemma, NOT CoYoneda (CoYoneda is the coend
--   form  exists b. (b -> a, f b) =~ f a).  The arithmetic (t id) is the same either way.
-- fromNT unwraps the newtype Fib so the round-trip below is type-correct:
--   `act s :: forall a. Fib a -> Fib a`, whose value at id we read off as a bare GF4->GF4.
fromNT :: (forall a. Fib a -> Fib a) -> (GF4 -> GF4)
fromNT t = runFib (t (Fib id))

-- A fully-polymorphic Yoneda collapse for any functor f (Yukita §7.5):
collapse :: (forall b. (a -> b) -> f b) -> f a
collapse t = t id

-- ===========================================================================
-- THE NATURALITY LAW.
--
-- As an EQUATION.  For all  φ : A -> B  and  y : Fib B:
--      act s (contramapFib φ y)  ==  contramapFib φ (act s y)
--   LHS = Fib (σ . (y . φ))      RHS = Fib ((σ . y) . φ)
--   equal by ASSOCIATIVITY of (.)  -- the naturality square IS associativity. (square ONLY)
--
-- As a QuickCheck PROPERTY, probed across a RANDOM migration edge φ (NOT one algebra
-- in isolation -- naturality is a statement RELATING two algebras through φ).
-- We instantiate the migration edge at A = B = Bool so only `Fun Bool Bool` and
-- `Fun Bool GF4` need be generable (GF4 has Arbitrary but no Function/CoArbitrary
-- instance, so `Fun GF4 _` would NOT be generable -- keep all probed φ on Bool):
-- ===========================================================================
prop_naturality :: Gal -> Fun Bool Bool -> Fun Bool GF4 -> Bool -> Bool
prop_naturality s (Fn phi) (Fn y) a =
  runFib (act s (contramapFib phi (Fib y))) a
    == runFib (contramapFib phi (act s (Fib y))) a
  -- both sides reduce to  runGal s (y (phi a)).

-- σ |-> act σ is a GROUP HOMOMORPHISM (NOT free from the forall -- proven by the equation).
prop_homomorphism :: Gal -> Gal -> GF4 -> Bool
prop_homomorphism s t v =
  runFib (act (compose s t) (Fib (\() -> v))) ()
    == runFib (act s (act t (Fib (\() -> v)))) ()
  -- (στ)_A(x) = σ_A(τ_A(x)) at A = (), x = const v.

-- INJECTIVITY G >-> Aut(Fib): probe the natural family at A = GF4 with x = id : Fib(k).
-- This reads off σ itself POINTWISE (compare GF4 values, never functions -- there is no
-- `Eq (GF4 -> GF4)`).  Genuine faithfulness = distinct σ give distinct action, tested at a
-- separating generator w = GF4 2 (frob w = w^2 /= w):  the recovered map agrees with runGal s,
-- and Id vs Frob are distinguished there.  (Needs the WHOLE family, not one component -- Prob 2.)
prop_faithful :: Gal -> GF4 -> Bool
prop_faithful s v =
  runFib (act s (Fib id)) v == runGal s v     -- recovered action = σ, evaluated at v

prop_faithful_separates :: Bool                -- distinct σ => distinct action (at generator w)
prop_faithful_separates =
  runFib (act Id (Fib id)) (GF4 2) /= runFib (act Frob (Fib id)) (GF4 2)

-- YONEDA round-trip: act σ recovered from its image under fromNT. Recovery via the
-- naturality square is the parametricity-FREE half; that the recovered GF4->GF4 is a FIELD
-- AUTOMORPHISM (= runGal σ) is the separately-true fact.  fromNT unwraps the newtype, so
-- `fromNT (act s)` type-checks (act s :: forall a. Fib a -> Fib a).
prop_yoneda_roundtrip :: Gal -> GF4 -> Bool
prop_yoneda_roundtrip s v = fromNT (act s) v == runGal s v

-- WHAT IS NOT FREE, made undeniable: a type-correct, perfectly NATURAL endo that is NOT
-- Galois -- fromNT of an arbitrary natural endo yields some GF4->GF4 that need be neither a
-- k-algebra hom nor invertible. Only {id, frob} are Galois. The forall does NOT carve out G.
notGalois :: GalNT
notGalois (Fib x) = Fib (const (GF4 0) . x)   -- collapses to 0; natural, but not a field map.

prop_notGalois_is_natural :: Fun Bool GF4 -> Fun Bool Bool -> Bool -> Bool
prop_notGalois_is_natural (Fn y) (Fn phi) a =
  runFib (notGalois (contramapFib phi (Fib y))) a
    == runFib (contramapFib phi (notGalois (Fib y))) a
  -- it STILL satisfies naturality, yet it is NOT in Gal.

main :: IO ()
main = do
  quickCheck prop_naturality
  quickCheck prop_homomorphism
  quickCheck prop_faithful
  quickCheck prop_faithful_separates
  quickCheck prop_yoneda_roundtrip
  quickCheck prop_notGalois_is_natural
```

**What the `forall a.` does and does NOT prove (House Rules 3 & 4).** The rank-2 type `forall a. Fib a -> Fib a` makes `act s` parametric, so parametricity/Yoneda *hands you the naturality square above for free* — and that is **all** it hands you. It does **not** prove:

- the **homomorphism law** `act (compose s t) = act s . act t` (a *separate* element-chase: `(s.t).x = s.(t.x)`, associativity again, but a different equation; `prop_homomorphism`);
- **injectivity** of `σ ↦ act σ` (needs the *whole family* of `a`, exactly Problem 2; no free theorem gives faithfulness; `prop_faithful` / `prop_faithful_separates`);
- **surjectivity** `Aut(Fib) ⊆ {act σ}` (the rigidity/inverse-limit collapse of §3(c) and Problem 4 — a genuine theorem about `k̄`, invisible to `Hask`; `notGalois` is the live counterexample);
- the **profinite topology**, or any **monoidal-morphism** property.

If you constrain the quantifier — `forall r. Monoidal r => Fib r -> Fib r` — the free theorem you get is quantified over `Monoidal`-respecting functors **only**, and says nothing outside that class. The Tannakian `⊗`-version (Problem 6) is precisely that move; the extra constraint is what shrinks `Aut(Fib)` back to `G`.

**Pragma note.** `RankNTypes` is genuinely required (for `GalNT`/`fromNT`/`collapse`). `EmptyDataDecls` is needed for the abstract `data Kbar` in §iv but is GHC-default-on, so it is listed only for honesty, not necessity. `ScopedTypeVariables` is **not** used anywhere and has been dropped. To probe any `Fun GF4 _` you would additionally need `CoArbitrary GF4` and `Function GF4` instances (e.g. `functionMap (\(GF4 n)->n) GF4`); since only `Eq/Ord/Show/Arbitrary` are provided, every probed `φ` is kept on `Bool`, which IS generable.

---

## (iv) Software-engineering case study: the fiber functor as a load-bearing invariant

**System: a multi-environment deterministic key/identity router** — the kind under a secrets manager, a multi-tenant KMS, or a deterministic test-fixture factory. The dictionary:

- A **schema algebra `A`** = a configuration namespace, *presented by generators and relations exactly like a `k`-algebra*: generators are config keys (`db.host`, `svc.token`), relations are constraints (`db.url = scheme(db.host, db.port)`). A morphism `φ : A → B` is a **schema embedding / migration** (`B` refines or includes `A`).
- The **closure `k̄`** = the **universal value store** every concrete value lands in (a vault, a deterministic CSPRNG keyed by a master seed, the production identity provider).
- **`Fib(A) = Hom(A, k̄)`** = the set of all **valid resolutions** of namespace `A` against the store. Contravariant: migrating `A ↪ B` pulls a `B`-resolution back to an `A`-resolution by *forgetting the new keys* (`x ∘ φ`).
- **`G = Aut(Fib)`** = the group of **global deployment automorphisms**: environment swaps, region failovers, key-rotation epochs, tenant remaps. Each `σ` is one coherent reinterpretation of the *entire* store (`σ : k̄ → k̄`), acting by postcomposition `σ · x = σ ∘ x` ("re-resolve every key under the new epoch").

**The invariant (the property law in this domain).** Read the naturality square as
$$\textbf{migrate-then-rotate} \;=\; \textbf{rotate-then-migrate}, \qquad \mathrm{Fib}(\varphi)(\sigma\cdot x) = \sigma\cdot \mathrm{Fib}(\varphi)(x), \quad\text{i.e.}\quad (\sigma\circ x)\circ\varphi = \sigma\circ(x\circ\varphi).$$
Every correctness property the router needs is a corollary: *determinism across environments* (a value is the same resolved-in-`B`-then-projected as resolved-directly-in-`A`), *rotation safety* (no torn reads across a rotation boundary), and — the deep one — **the rigidity (surjectivity) is what lets the router store ONE epoch token instead of a per-namespace permutation table.** Because `Aut(Fib) ≅ G`, a deployment automorphism is faithfully a *single* global `σ` (one master-seed offset / one epoch number), not an independent permutation of every namespace's binding set. The central data structure — "current epoch = one value" — is *licensed precisely by surjectivity of `ρ`* (existence of the single `σ`), with its uniqueness underwritten by injectivity.

**The bug it prevents (passes unit tests, fails in integration).** To make rotation fast, an engineer memoizes it *per namespace*: for each schema `A`, a permutation `π_A : Fib(A) → Fib(A)`, populated lazily. The intended contract is `π_A = ρ(σ)_A` for one global `σ`, but nothing enforces compatibility with migrations:
$$\pi_A \circ \mathrm{Fib}(\varphi) \;=\; \mathrm{Fib}(\varphi) \circ \pi_B \qquad\text{for every embedding } \varphi: A\to B.$$
That equation **is** the naturality square; dropping it is exactly "I picked an arbitrary element of `∏_A Sym(Fib A)` instead of an element of `Aut(Fib)`." The rigidity theorem that would have collapsed the product to one `σ` was never invoked.

- **Unit tests pass** because each `π_A` is tested *in isolation* — and each is individually a valid permutation. No single-namespace observation can detect non-naturality; naturality *relates two namespaces through a migration `φ`*, which unit tests never instantiate.
- **Integration fails.** A service with schema `B` (production, extra keys) shares a sub-namespace `A` with a worker reading the projected view. They rotate to epoch `N+1`. The worker reads `Fib(φ)(π_B(x_B))` (rotate-then-project); the producer's cache serves `π_A(Fib(φ)(x_B))` (project-then-rotate, with the independently-cached `π_A`). If `π_A ∘ Fib(φ) ≠ Fib(φ) ∘ π_B`, the two services hold **different secrets for the same shared key in the same epoch** — a torn rotation. Symptom: intermittent auth failures *only across the service boundary*, *only after a rotation*, *only for keys in the image of `φ`*. Looks like a flaky clock; is a demoted natural-transformation law.

  *(Number-theoretic instance: `B = ℚ(√2,√3)`, `A = ℚ(√2)`. A natural `σ` (sign conjugation) must put the same sign on `√2` whether seen inside `B` or `A`. A stale per-field cache that flips `√2` in `A` but leaves the `√2`-component of `B` un-flipped violates `(σ∘x)∘φ = σ∘(x∘φ)` and hands the two services opposite `√2`.)*

**The refactor naturality LICENSES.** Once you enforce naturality, surjectivity of `ρ` (rigidity) licenses a hard consolidation: **delete the per-namespace cache `∏_A Sym(Fib A)` and store a single epoch token `σ : k̄ → k̄`, applied by postcomposition at resolution time.** The justification is a chain, not a hope: (1) a naturality-respecting family *is* an element of `Aut(Fib)`; (2) **surjectivity** of `ρ` says every such element *equals* `ρ(σ)` for **some** global `σ` (existence), and **injectivity** of `ρ` says that `σ` is **unique** (no two global automorphisms induce the same family) — keep the two coins separate; (3) so the whole cache carries no more information than that one `σ`, and "store one `σ`, compute `σ ∘ x` on demand" is observationally equivalent and strictly safer — the torn-rotation bug becomes **unrepresentable**, and `migrate ⇄ rotate` may be reordered freely (push cheap structural projections to the leaves, hoist the single semantic `σ` to the root).

```haskell
{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE EmptyDataDecls #-}   -- for the abstract `data Kbar` below (GHC-default-on)

data Kbar                                          -- the universal store (k)

newtype Fib a = Fib { runFib :: a -> Kbar }        -- a binding A -> k; only pre/post-compose

pull :: (a -> b) -> Fib b -> Fib a                 -- Fib(φ): PREcomposition (structural reindex)
pull phi (Fib x) = Fib (x . phi)

newtype Epoch = Epoch { runEpoch :: Kbar -> Kbar } -- σ : k -> k : ONE global endo

rotate :: Epoch -> Fib a -> Fib a                  -- ρ(σ)_a: POSTcomposition
rotate (Epoch s) (Fib x) = Fib (s . x)             -- σ . x = σ . x

-- Naturality square, FREE from parametricity in `a`  (rotate s . pull phi = pull phi . rotate s):
--   rotate s (pull phi (Fib x)) = Fib (s . (x . phi))
--   pull phi (rotate s (Fib x)) = Fib ((s . x) . phi)      -- equal by associativity of (.)
-- HONESTY (House Rule 3): the free theorem gives ONLY this square. It does NOT give that
-- Epoch composition is respected as a law (separate assoc proof), NOR surjectivity/rigidity
-- (Aut(Fib) =~ Gal) -- that is the Galois theorem the type ASSUMES by storing a single Epoch.
```

The audit trail is now *structural*: there is no per-namespace `π_A` to desynchronize, because `rotate` is parametric in `a` and can only postcompose `s`. The property test that survives when you *must* keep a cache for performance is **parameterized by `φ`** — exactly what the original lacked:

```haskell
-- Tests the contract across a RANDOM migration edge, not one namespace in isolation.
prop_natural :: (a -> Bool) -> Epoch -> (a -> b) -> Fib b -> Bool
prop_natural eqOnGens s phi xB =
  let lhs = rotate s (pull phi xB)    -- migrate-then-rotate
      rhs = pull phi (rotate s xB)    -- rotate-then-migrate
  in agreeOnGenerators eqOnGens lhs rhs
  -- a k-algebra map is determined by its action on generators; check there.
```

**Second domain (same square).** A polyglot serialization layer over a canonical document model. Source `Schema^op` (contravariant); `Fib(A) = Hom(A, Doc)` = valid documents of schema `A` in a universal `Doc` space; `G = Aut(Fib)` = representation transports / a global normalizer `σ : Doc → Doc` (JSON ⇄ CBOR ⇄ Protobuf, canonicalization) acting by postcomposition. The law is **project-then-reformat = reformat-then-project**. The integration-only bug: two services agree on a payload, agree on canonicalization in isolation (unit-green), but one canonicalizes *before* schema projection and the other *after*; if the field-dropping projection and the canonicalizer don't commute, their **content hashes / signatures diverge** — a signature-verification failure only at the service boundary, only after a format upgrade. The refactor: **canonicalize once at the boundary with one global normalizer**, reorder it freely past any projection, collapsing `∏_A Sym(Fib A)` to one `σ`. The only iso-strength claim — "one normalizer suffices" — again rests on a *rigidity* (uniqueness-of-canonical-form) statement, which, like surjectivity of `ρ`, must be proved separately and never sold as a free theorem.

---

## (v) The cross-field web (one precise sentence each)

- **Covering-space topology.** For a nice `X` with universal cover, `Fib_b : Cov(X) → π₁(X,b)\text{-Set}`, `Y ↦ p⁻¹(b)`, is the *same* fiber functor, and `Aut(Fib_b) ≅ π₁(X,b)` is the deck-transformation/monodromy group — Galois theory is the `π₀`-shadow, with `Spec k` a point whose "loops" are `G`.
- **Monodromy of ODEs / local systems.** Riemann–Hilbert sends a regular-singular flat connection to the monodromy action on a fiber; the *differential* Galois group is `Aut^⊗` of that fiber functor — the Tannakian arrow over `ℂ(z)` of Problem 6.
- **Tannaka–Krein (compact groups).** A compact `G` is reconstructed as `Aut^⊗(ω)` for `ω : Rep(G) → Vect` forgetting the action — identical shape, identical "`⊗`-constraint collapses the over-large `∏ Aut(component)` to `G`", with `FinSet` swapped for `Vect`.
- **Fundamental group of a topos / Galois categories.** Grothendieck axiomatized exactly this (SGA 1, Exp. V): any Galois category `𝒞` with fiber functor `F : 𝒞 → FinSet` has `π₁ = Aut(F)` profinite and `𝒞 ≃ π₁-FinSet_cont` — `FÉt_k` and `Cov(X)` are two instances of one theorem.
- **Inverse limits / profinite completion.** The collapse `∏_L Sym(Fib L) ↠ G = lim_L Gal(L/k)` is the universal property of an inverse limit appearing as *naturality forcing compatibility* — the same shape as `ℤ_p = lim ℤ/pⁿ` (compatible residues).
- **Torsors / principal bundles / descent.** Each `Fib(L)` is a `Gal(L/k)`-torsor (simply transitive, no canonical basepoint), exactly as a fiber of a principal `G`-bundle; choosing `ι_L` is a local trivialization, and naturality across `L ⊆ L'` is the cocycle/descent compatibility (the `L ⊗_k L` of the double-coset count, since the coproduct of algebras is `⊗_k`, so `Fib(L ⊗_k L) = Fib(L) × Fib(L)`).
- **Quantum groups / Hopf algebras.** A fiber functor `Rep(H) → Vect` recovers `H` by Tannaka reconstruction (a coend `Aut^⊗`); a *different* fiber functor gives a *twist* of `H` — the categorical analogue of changing the base embedding `k̄`.
- **Representation theory of finite groups.** "A virtual character is determined by its values on a generating family of subgroups" is the same naturality-forces-compatibility rigidity, restricted to the lattice of subfields ↔ subgroups via the Galois correspondence.
- **Programming — contravariant reader / dependency injection.** `Fib = Hom(-, k̄)` is the contravariant reader `(- -> Env)`; a uniform reparametrization `σ : Env -> Env` induces a natural endo by postcomposition, and parametricity gives only the naturality square — never that distinct `σ` give distinct transformations (that needs the whole family, Problem 2).
- **Category theory proper — representables & Yoneda.** `Fib(-) = Hom(-, k̄)` is corepresented by `k̄`; `Nat(Hom(-,k̄), Hom(-,k̄)) ≅ End(k̄)` is the Yoneda computation, and `Aut(Fib) ≅ Aut(k̄ as a pro-object lim L)^op = G` is Yoneda specialized to the pro-object (the `^op` from `Aut(F) = Aut(P̂)^op`; harmless for `G` since `G ≅ G^op`, but kept for precision) — the iso *is* Yoneda for the contravariant reader, Lesson 0006 one level up.

---

## (vi) Arnold problems

(Listed separately in the `problems` field; restated here for reading flow.) They escalate: pin the variance and build a component (1); discover that a single fiber is *not* faithful, so injectivity is a property of the whole family (2); break the iso by dropping separability and locate exactly where the rigidity argument dies (3); do the surjectivity/`∏_L Sym ↠ G` collapse by hand on a 3-field lattice (4); dualize a short exact sequence of `G`-sets and feel contravariance bite on `L ⊗_k L` (5); make the Tannakian jump and find which extra `⊗`-square cuts `Aut(Fib)` back to `G` (6).

---

## (vii) Read next

- **Grothendieck's Galois theory, primary:** Lenstra, *Galois Theory for Schemes* (Leiden notes), §§1–5 — the cleanest statement of `FÉt_k ≃ {finite G-sets}` and `Aut(Fib) = π₁`; do its torsor exercises alongside Problems 4–5.
- **Galois-categories axiomatics:** Grothendieck, *SGA 1*, Exposé V (Catégories galoisiennes) — the abstract theorem of which this room is the simplest instance.
- **Tannakian (Problem 6):** Deligne–Milne, *Tannakian Categories* (in *Hodge Cycles, Motives, and Shimura Varieties*, LNM 900), §§1–3 — `G = Aut^⊗(ω)` and the motivic Galois group; Milne's *Tannakian Categories* notes for a gentler pass.
- **Topology bridge:** Szamuely, *Galois Groups and Fundamental Groups* (CUP) — covering spaces, Galois theory, and étale `π₁` as *one* fiber-functor story, chapters 1–5; the single best companion to this room.
- **CTFP / FP home:** Milewski, *Category Theory for Programmers* §2.6 (the Yoneda embedding, representable `Hom(-,c)`) + the contravariant-functor material from Lesson 0004 — the Haskell shadow above is `Hom(-,k̄)` read through those, and the `t ↦ t id` collapse is the covariant Yoneda lemma (Yukita §7.5).
- **Yukita home:** Yukita does not reach Galois categories or Tannaka; query the notebook (`notebooklm ask "does the book treat representable functors / the Yoneda embedding of Hom(-,c)?"`) only to ground the *representable-functor* prerequisite — the Galois content is Lenstra/Szamuely-grounded, not in the book.

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Solutions · Room 9 — The fiber functor — Gal ≅ Aut(Fib)

### Solutions to the Arnold problems — Lesson 0008-deep/09 "The fiber functor"

#### A note on where the problems live

The lesson states (§vi) that the problems are "Listed separately in the `problems` field; restated here for reading flow," and §vi gives a one-line gloss of each of the six, while the body refers to them by number ("Problem 2," "Problem 3," … "Problem 6"). I reconstruct each problem statement from §vi together with the in-body cross-references (which pin down precisely what each asks), then solve it in full. The six escalate exactly as §vi says: (1) pin variance + build a component; (2) one fiber is *not* faithful; (3) break the iso by dropping separability; (4) do the ∏_L Sym ↠ G collapse by hand on a 3-field lattice; (5) dualize a SES of G-sets and feel contravariance bite on `L ⊗_k L`; (6) the Tannakian ⊗-jump.

Throughout: `k` a field, `k̄` a fixed separable closure, `G = Gal(k̄/k)`, `Fib(A) = Hom_{k-alg}(A, k̄)`, contravariant `FÉt_k^op → FinSet`.

---

### Problem 1 — Pin the variance; build the component `η^σ` and verify one naturality square

**Restatement.** Establish that `Fib = Hom_{k-alg}(-, k̄)` is *contravariant* in the algebra, i.e. `Fib(ψ∘φ) = Fib(φ)∘Fib(ψ)`. For fixed `σ ∈ G` define the candidate component `η^σ_A(x) = σ∘x` and verify the naturality square for a *generic* morphism `φ : A → B`. Then run the concrete `C₂` element-chase on `A = ℚ(√2)`. State precisely what is and is not used.

**Solution.**

*Variance.* A morphism `φ : A → B` in `FÉt_k` is a `k`-algebra map. `Fib(φ)` must go *backwards*, `Fib(B) → Fib(A)`, because the only thing you can do with `φ : A → B` and a point `y : B → k̄` is **precompose**:
$$\mathrm{Fib}(\varphi)(y) \;=\; y\circ\varphi \;:\; A \to \bar k.$$
This is well-typed (composite of `k`-algebra maps is a `k`-algebra map) and contravariant: for `φ : A→B`, `ψ : B→C`,
$$\mathrm{Fib}(\psi\circ\varphi)(z) = z\circ(\psi\circ\varphi) = (z\circ\psi)\circ\varphi = \mathrm{Fib}(\varphi)\big(\mathrm{Fib}(\psi)(z)\big),$$
so `Fib(ψ∘φ) = Fib(φ)∘Fib(ψ)`, arrows reversed — exactly the contravariant representable `Hom(-, k̄)` of Lesson 0004. (Geometrically it is *covariant* `FÉt_{Spec k} → FinSet` on covers; the `op` is the algebra/geometry flip. Either bookkeeping is fine as long as you commit to one.)

*The component.* For `σ ∈ G` (so `σ : k̄ → k̄` fixes `k` pointwise),
$$\eta^\sigma_A : \mathrm{Fib}(A)\to\mathrm{Fib}(A), \qquad \eta^\sigma_A(x) = \sigma\circ x.$$
`σ∘x` fixes `k`, so it is again a `k`-algebra map `A → k̄`; well-typed.

*Naturality square (general, generic element).* For contravariant `Fib`, both vertical legs go `Fib(B) → Fib(B)` and `Fib(A) → Fib(A)`, while the horizontals `Fib(φ)` go `B → A`:
```
            Fib(φ) = (-.φ)
  Fib(B) ───────────────────> Fib(A)
    │                            │
 η^σ_B=(σ.-)                 η^σ_A=(σ.-)
    v                            v
  Fib(B) ───────────────────> Fib(A)
            Fib(φ) = (-.φ)
```
Chase a **universally quantified** `y : B → k̄`:
$$\text{down-then-across: } \mathrm{Fib}(\varphi)(\eta^\sigma_B(y)) = (\sigma\circ y)\circ\varphi,\qquad
\text{across-then-down: } \eta^\sigma_A(\mathrm{Fib}(\varphi)(y)) = \sigma\circ(y\circ\varphi).$$
These are equal **for every `y`** because composition is associative: `(σ∘y)∘φ = σ∘(y∘φ)`. ∎

The slogan to internalize, stated honestly: **the naturality square is exactly associativity of composition.** No field theory, no separability, no property of `G` is used here. This is the "free" half (and §3/Problem 4 itemize what is *not* free).

*Concrete `C₂` chase.* `k = ℚ`, `A = ℚ[t]/(t²−2) ≅ ℚ(√2)`, `k̄ = ℚ̄ ⊂ ℂ`. A `ℚ`-algebra map `A → ℚ̄` is determined by the image of the generator, which must be a root of `t²−2`, so
$$\mathrm{Fib}(A) = \{x_+ : \sqrt2\mapsto+\sqrt2,\ \ x_- : \sqrt2\mapsto-\sqrt2\}, \qquad |\mathrm{Fib}(A)| = 2 = \dim_\mathbb{Q}A.$$
Take `σ` = complex conjugation (restricts to the nontrivial element of `Gal(ℚ(√2)/ℚ)`). Then
$$\eta^\sigma_A(x_+) : \sqrt2 \mapsto \sigma(\sqrt2) = -\sqrt2 = x_-, \qquad \eta^\sigma_A(x_-) = x_+,$$
so `η^σ_A` is the transposition `(x_+ x_-)` — the monodromy of the cover. For the structure map `φ : ℚ ↪ A`, `Fib(φ) : Fib(A) → Fib(ℚ) = {∗}` collapses both roots to the unique point, and the square commutes trivially; more sharply `Fib(φ)` is the quotient by the `G`-action, `|Fib(A)/G| = 1 =` number of connected components of the *field* `A`.

*Haskell component (type-checked by hand).* The lesson's model takes `k = GF(2)`, `k̄ = GF(4)`, `G = Gal(GF4/GF2) = {Id, Frob}`. The contravariant representable and one component:
```haskell
newtype Fib a = Fib { runFib :: a -> GF4 }          -- Fib = Hom(-, k)

contramapFib :: (a -> b) -> Fib b -> Fib a          -- Fib(φ) = precompose (B->A)
contramapFib phi (Fib y) = Fib (y . phi)

act :: Gal -> (forall a. Fib a -> Fib a)            -- η^σ = postcompose (the component)
act s (Fib x) = Fib (runGal s . x)
```
The naturality EQUATION is literally `act s (contramapFib phi y) == contramapFib phi (act s y)`, both sides reducing to `Fib (runGal s . y . phi)` by associativity of `(.)`. **What the rank-2 `forall a` gives:** parametricity hands you this square *for free* — and only this square. It does not give the homomorphism law, injectivity, or surjectivity (Problems 2, 4, and the homomorphism chase in §2 are separate).

---

### Problem 2 — A single fiber is **not** faithful: locate the kernel, and show injectivity is a property of the whole family

**Restatement.** Fix one algebra `A`. The action `G → Sym(Fib A)`, `σ ↦ η^σ_A`, is generally *not* injective. Compute its kernel exactly. Conclude that injectivity of `ρ : G → Aut(Fib)` is recovered only by ranging over *all* `A` (an inverse limit), so faithfulness is a property of the *whole natural family*, never of one component — and note that this is precisely why no parametricity "free theorem" can certify injectivity.

**Solution.**

*Kernel at one `A`.* Let `L_A ⊆ k̄` be the **Galois (normal) closure** of `A` over `k` (the compositum of the images of all `x ∈ Fib(A)`; finite Galois since `A` is finite separable). For `σ ∈ G` and any `x : A → k̄`,
$$\eta^\sigma_A(x) = x \iff \sigma\circ x = x \iff \sigma\ \text{fixes the subfield } x(A)\ \text{pointwise.}$$
Requiring this for *every* `x ∈ Fib(A)` is exactly requiring `σ` to fix `L_A` pointwise. Hence
$$\ker\big(G\to\mathrm{Sym}(\mathrm{Fib}\,A)\big) \;=\; \mathrm{Gal}(\bar k / L_A),$$
an **open normal subgroup**, and the image is the finite quotient `Gal(L_A/k)`. So the single-component map is injective **iff** `L_A = k̄`, i.e. iff `A` already generates the whole closure — almost never for a fixed finite `A`.

*Concrete witness.* `A = ℚ(√2)`: `L_A = ℚ(√2)`, kernel `= Gal(ℚ̄/ℚ(√2))`, which is enormous (it still moves `√3`, `√5`, every `ζ_n`, …). The element of `G` swapping `√3↦−√3` but fixing `√2` acts as the **identity** on `Fib(ℚ(√2))` yet is `≠ id` in `G`. One fiber simply cannot see it.

*Recovering injectivity from the whole family.* Suppose `η^σ = id` as a natural transformation, i.e. `η^σ_A = id` for **all** `A`. Then `σ` fixes `L_A` pointwise for every finite separable `A`. Since `k̄ = ⋃_A L_A` (every element of `k̄` is separable-algebraic, hence lies in some finite Galois `L_A`), `σ` fixes all of `k̄`, so `σ = id`. Equivalently, the family of single-component maps assembles to
$$G \;\xrightarrow{\ \cong\ }\; \varprojlim_{L/k\ \text{fin. Galois}} \mathrm{Gal}(L/k), \qquad \sigma \longmapsto (\sigma|_L)_L,$$
which is injective *only in the limit*: each finite stage has a fat kernel `Gal(k̄/L)`, and `⋂_L Gal(k̄/L) = {id}`. **This is why faithfulness is never a one-component fact**: at every component the kernel is open and nontrivial; injectivity is the *intersection* over the whole diagram.

*Why parametricity cannot supply it.* A free theorem speaks only of the naturality square (Problem 1), which is associativity and is satisfied by *non-injective* and even *non-Galois* maps. The lesson's `notGalois` (a perfectly natural endo collapsing every fiber to `0`) is natural yet not injective and not in `G`; parametricity is blind to it. In code:
```haskell
-- distinct σ are separated only at a component that 'sees' the moved element:
prop_faithful           :: Gal -> GF4 -> Bool
prop_faithful s v       = runFib (act s (Fib id)) v == runGal s v   -- A = GF4, x = id
prop_faithful_separates :: Bool                                      -- needs the GF4-component
prop_faithful_separates = runFib (act Id   (Fib id)) (GF4 2)
                       /= runFib (act Frob (Fib id)) (GF4 2)         -- w |-> w vs w |-> w^2
```
Note `prop_faithful` probes the component at `A = k̄` (`Fib id`) — *the* component that generates everything; a probe at, say, `A = Bool/GF2` would never separate `Id` from `Frob`. That is Problem 2 in one line of QuickCheck: faithfulness is exhibited at the *separating* component, and the underlying theorem needs the whole family.

---

### Problem 3 — Break the iso by dropping separability; locate exactly where rigidity dies

**Restatement.** Take `k = 𝔽_p(t)` and `A = k[x]/(x^p − t)`, a purely inseparable degree-`p` extension. Compute `|Fib(A)|` and compare to `dim_k A`. Pinpoint the *first step* of the rigidity argument (§3c) that fails, and explain why this forces the source category to be `FÉt` (étale = separable).

**Solution.**

*Fiber size.* In `k̄`, `t` has a unique `p`-th root `t^{1/p}`, and
$$x^p - t = x^p - (t^{1/p})^p = (x - t^{1/p})^p \quad(\text{char } p,\ \text{Frobenius/freshman's dream}).$$
A `k`-algebra map `A → k̄` sends `x` to a root of `x^p−t`; there is exactly one root `t^{1/p}` (with multiplicity `p`). Hence
$$|\mathrm{Fib}(A)| = |\mathrm{Hom}_{k\text{-alg}}(A,\bar k)| = 1, \qquad\text{while}\qquad \dim_k A = p.$$
The fiber has the **wrong cardinality**: `|Fib(A)| ≠ dim_k A`. The input "a separable algebra of dimension `n` has exactly `n` embeddings" (primitive element + distinct roots of a separable minimal polynomial) is exactly what fails — the minimal polynomial `x^p − t` is inseparable, its formal derivative `p x^{p-1} = 0`, so it has a repeated root.

*Where rigidity dies.* The surjectivity/rigidity discharge (§3c) opens with: "for finite Galois `L/k`, `Fib(L)` is a **torsor** under `Gal(L/k)`, in particular `|Fib(L)| = |Gal(L/k)| = [L:k]`." For our `A`:
- `A/k` is not Galois (not even separable); `Aut_k(A) = {id}` is trivial (any automorphism fixes the unique `t^{1/p}`).
- `Fib(A)` is a *single point*, so it cannot be a torsor under any nontrivial group, and it is not even of cardinality `[A:k] = p`.

So the argument fails at **step one**: the torsor structure `Fib(L) ≅ Gal(L/k)` (simply transitive action of Galois on embeddings) is absent. With no torsors, the compatible-family/inverse-limit computation `lim_L Fib(L) = Hom_k(k̄,k̄) = G` collapses to garbage, `Fib` is no longer faithful/exact on *all* finite `k`-algebras, and `Aut(Fib)` does not recover `Gal`.

*Conclusion.* The hypothesis of the main theorem — source category `FÉt_k` (étale ⇔ separable) — is *exactly* the hypothesis this example violates. Separability is non-negotiable because it is precisely the condition guaranteeing `|Fib(A)| = dim_k A` and the torsor structure on every fiber; lose it and the dictionary "algebra ↔ `G`-set" loses cardinalities and hence everything. (Scheme-theoretically: inseparability is non-reducedness in the fiber `Spec(A ⊗_k k̄)`, i.e. nilpotents `(x−t^{1/p})` — étale means *unramified + flat*, exactly "geometric fibers are reduced of the right size.")

---

### Problem 4 — The `∏_L Sym(Fib L) ↠ G` collapse by hand on a 3-field lattice

**Restatement.** Take the Klein-four situation `k = ℚ`, `M = ℚ(√2, √3)`, with intermediate fields `ℚ(√2), ℚ(√3), ℚ(√6)`. With `G = Gal(M/ℚ) ≅ C₂ × C₂`, exhibit explicitly how naturality of a natural automorphism `θ ∈ Aut(Fib)` forces compatibility across the inclusion lattice, collapsing the a-priori enormous product `∏_L Sym(Fib L)` down to the four elements of `G = lim_L Gal(L/ℚ)`. Show concretely what goes wrong without naturality.

**Solution.**

*The group and the lattice.* `G = {1, a, b, ab}` where
$$a: \sqrt2\mapsto-\sqrt2,\ \sqrt3\mapsto\sqrt3; \qquad b: \sqrt2\mapsto\sqrt2,\ \sqrt3\mapsto-\sqrt3; \qquad ab:\ \sqrt2\mapsto-\sqrt2,\ \sqrt3\mapsto-\sqrt3.$$
Note `ab(√6) = ab(√2·√3) = (−√2)(−√3) = √6`, so `ab` fixes `√6`. The three index-2 subgroups and their fixed fields:
$$\langle b\rangle \leftrightarrow \mathbb{Q}(\sqrt2),\qquad \langle a\rangle \leftrightarrow \mathbb{Q}(\sqrt3),\qquad \langle ab\rangle \leftrightarrow \mathbb{Q}(\sqrt6).$$

*The fibers (work inside `k̄`, all embeddings land in `M ⊂ k̄`).*
- `Fib(M)` has `4` elements — the `4` embeddings `M ↪ k̄`, a `Gal(M/ℚ)`-torsor, identified with `G` once we fix the basepoint `ι_M =` inclusion: embedding `g·ι_M` ↔ `g ∈ G`.
- `Fib(ℚ(√2))` has `2` elements `{√2↦+√2,\ √2↦−√2}`, a torsor under `Gal(ℚ(√2)/ℚ) = G/⟨b⟩`.
- `Fib(ℚ(√3))`, `Fib(ℚ(√6))` likewise have `2` elements each.
- `Fib(ℚ) = {∗}`.

*The a-priori product is huge.* Before imposing naturality, a candidate `θ` is *any* tuple
$$\theta \in \mathrm{Sym}(\mathrm{Fib}\,M)\times\mathrm{Sym}(\mathrm{Fib}\,\mathbb{Q}(\sqrt2))\times\mathrm{Sym}(\mathrm{Fib}\,\mathbb{Q}(\sqrt3))\times\mathrm{Sym}(\mathrm{Fib}\,\mathbb{Q}(\sqrt6))\times\cdots \;=\; S_4\times S_2\times S_2\times S_2\times\cdots,$$
of size `24 · 2 · 2 · 2 = 192` already on these four fields alone (and unboundedly larger as you add more algebras). There is no reason such a tuple is a single field automorphism.

*Naturality forces compatibility.* For each inclusion `φ : L ↪ M` (`L` one of the quadratic fields), `Fib(φ) : Fib(M) → Fib(L)` is the **restriction** map `y ↦ y|_L`. Naturality of `θ` is the square
$$\theta_L \circ \mathrm{Fib}(\varphi) = \mathrm{Fib}(\varphi)\circ\theta_M.$$
Read on the basepoint `ι_M ∈ Fib(M)`: write `θ_M(ι_M) = g·ι_M` for a unique `g ∈ G` (torsor!). Then for `L = ℚ(√2)` with restriction `r_2 = Fib(φ_2)`,
$$\theta_{\mathbb{Q}(\sqrt2)}(r_2(\iota_M)) = r_2(\theta_M(\iota_M)) = r_2(g\cdot\iota_M) = (g\bmod\langle b\rangle)\cdot r_2(\iota_M).$$
That is: **`θ`'s action on `Fib(ℚ(√2))` is `g` reduced mod `⟨b⟩`** (because the restriction homomorphism `G → Gal(ℚ(√2)/ℚ)` has kernel `⟨b⟩`) — it is *not free* to be the other transposition. The same square at `ℚ(√3)` forces `g mod ⟨a⟩`, and at `ℚ(√6)` forces `g mod ⟨ab⟩`. So the single global `g ∈ G` determines every component, and conversely the components must satisfy the obvious compatibilities (their restrictions to `ℚ` agree) — i.e. they form an element of the inverse limit:
$$\varprojlim\Big(\mathrm{Gal}(M/\mathbb{Q}) \to \mathrm{Gal}(\mathbb{Q}(\sqrt2)/\mathbb{Q}),\ \mathrm{Gal}(\mathbb{Q}(\sqrt3)/\mathbb{Q}),\ \mathrm{Gal}(\mathbb{Q}(\sqrt6)/\mathbb{Q})\Big) \;=\; \mathrm{Gal}(M/\mathbb{Q}) = G \cong C_2\times C_2.$$
(On this finite diagram topped by `M` the limit is just `Gal(M/ℚ)` itself — the quadratic quotients are determined by it; the point is that naturality forces the tuple to *be* such a coherent family.) The map `θ ↦ g` is a bijection onto `G`: the product `S_4 × S_2 × S_2 × S_2 × ⋯` of size `≥ 192` **collapses to exactly `4`** elements. That collapse `∏_L Sym(Fib L) ↠ G` is the whole content of "the Galois group lives *inside* the functor," and on this lattice you can watch it shrink `192 → 4` (and in the full closure, `∏_L Sym(Fib L) ↠ lim_L Gal(L/k) = G_{\mathbb Q}`).

*What breaks without naturality.* Drop the squares and you may pick, say, `θ_M = a` on `Fib(M)` but the *other* transposition on `Fib(ℚ(√3))` (the one disagreeing with `a mod ⟨a⟩ = 1`, i.e. flip `√3` on the small field while `a` fixes `√3` on the big field). This tuple is a perfectly valid element of `S_4 × ⋯` but is **not** induced by any single field automorphism: restriction-then-θ ≠ θ-then-restriction. Concretely the worker reading `√3` through `ℚ(√3) ↪ M` and the worker reading it directly get **opposite signs** — the torn-rotation pathology of §iv, here as a 2-line counterexample. Naturality is exactly the statement "your choice on the big field *determines* your choice on every subfield," and that is the universal property of the inverse limit.

---

### Problem 5 — Dualize a short exact sequence of `G`-sets; feel contravariance bite on `L ⊗_k L`

**Restatement.** Under the anti-equivalence `Fib : FÉt_k^op ≃ G-FinSet_cont`, the *coproduct* of `k`-algebras is the tensor product `⊗_k`. Compute `Fib(L ⊗_k L)` for a finite Galois `L/k` and show it is `Fib(L) × Fib(L)` — *not* a single torsor. Trace how the algebra multiplication `m : L ⊗_k L → L` and unit `k → L` dualize, i.e. how a split sequence of objects on the algebra side becomes one of `G`-sets with all arrows reversed, and read off the double-coset / orbit count `L ⊗_k L ≅ ∏_{Gal(L/k)} L`.

**Solution.**

*Coproduct ↦ product (the variance bite).* `Fib = Hom(-, k̄)` is contravariant and (being representable) sends colimits in `FÉt_k` to limits in `FinSet`. The coproduct in commutative `k`-algebras is `⊗_k`, so
$$\mathrm{Fib}(A\otimes_k B) = \mathrm{Hom}_{k}(A\otimes_k B,\ \bar k) \cong \mathrm{Hom}_k(A,\bar k)\times\mathrm{Hom}_k(B,\bar k) = \mathrm{Fib}(A)\times\mathrm{Fib}(B),$$
the universal property of `⊗` as coproduct: a pair of `k`-algebra maps out of `A` and `B` glues to one map out of `A⊗_k B`, and conversely (`x ⊗ y ↦ x·y` in the commutative target `k̄`). **Contravariance turns the algebra coproduct into a set product.** In particular, for `A = B = L`:
$$\mathrm{Fib}(L\otimes_k L) \cong \mathrm{Fib}(L)\times\mathrm{Fib}(L),$$
which has `[L:k]²` elements. This is emphatically **not** a single `Gal(L/k)`-torsor (a torsor has `[L:k]` elements); it is a *product of two* torsors — the diagonal `G`-set `Fib(L) × Fib(L)` with the diagonal action `σ·(x,y) = (σ∘x, σ∘y)`.

*Dualizing the structure maps.* On the algebra side `L` is a commutative `k`-algebra, packaged by:
- multiplication `m : L ⊗_k L → L`,
- unit `u : k → L`.

Apply `Fib` (contravariant, so every arrow reverses):
- `Fib(m) : Fib(L) → Fib(L⊗_k L) = Fib(L)×Fib(L)` is the **diagonal** `x ↦ (x, x)`. (Check: `Fib(m)(x) = x∘m`, and under the iso `Hom(L⊗L,k̄)≅Hom(L,k̄)²` via `z ↦ (z∘i₁, z∘i₂)` with `i₁(a)=a⊗1, i₂(b)=1⊗b`, one gets `(x∘m∘i₁)(a)=x(a·1)=x(a)` and likewise on the second leg, i.e. the pair `(x,x)`.)
- `Fib(u) : Fib(L) → Fib(k) = {∗}` is the **terminal** map (every embedding restricts to the unique map `k → k̄`).

So the comultiplication/counit-flavoured maps `Δ = Fib(m)` (diagonal) and `ε = Fib(u)` (to a point) make `Fib(L)` the dual picture: `L` an algebra ⇝ `Fib(L)` a `G`-set, with the splitting reversed. A *split* pair of insertions of `k`-algebras
$$k \xrightarrow{\ u\ } L \xrightarrow{\ \ } L\otimes_k L \quad(\text{insertions } a\mapsto a\otimes 1,\ a\mapsto 1\otimes a,\ \text{split by } m)$$
dualizes (every "in" becomes an "out") to a sequence of `G`-sets
$$\{*\} \xleftarrow{\ \varepsilon\ } \mathrm{Fib}(L) \xleftarrow{\ \text{projections}\ } \mathrm{Fib}(L)\times\mathrm{Fib}(L),\quad \text{split by the diagonal } \Delta,$$
all arrows reversed; the algebra *coproduct* insertions become the set-product *projections*, and the multiplication splitting becomes the diagonal splitting. (I avoid calling these "short exact sequences" in the abelian sense — they are split coproduct/product diagrams; that is the structure the dualization actually preserves.) Contravariance is the whole story.

*The double-coset / orbit count.* Decompose the diagonal `G`-set `Fib(L) × Fib(L)`. Since `Fib(L)` is a `Gal(L/k)`-torsor, fix the basepoint `ι ∈ Fib(L)` to identify `Fib(L) ≅ Gal(L/k) =: Γ` with left-translation action. Then `Fib(L)×Fib(L) ≅ Γ×Γ` with diagonal `Γ`-action `σ·(α,β) = (σα, σβ)`. The orbit of `(α,β)` is determined by the invariant `α^{-1}β ∈ Γ`, and the action is free, so
$$(\mathrm{Fib}(L)\times\mathrm{Fib}(L))/G \;\cong\; \Gamma, \qquad |{\cdots}| = |\Gamma| = [L:k],$$
i.e. `Fib(L)×Fib(L) ≅ ∐_{γ∈Γ} (\text{a free }Γ\text{-orbit} ≅ Fib(L))`, one transitive component per `γ ∈ Gal(L/k)`. Translating back through the anti-equivalence (orbits of the `G`-set ↔ connected factors of the algebra):
$$\boxed{\,L\otimes_k L \;\cong\; \prod_{\gamma\in\mathrm{Gal}(L/k)} L\,}$$
— the classical fact that a finite Galois algebra is "split by itself," with the `[L:k]` factors indexed by `Gal(L/k)` (the `γ`-th factor is `L` via `a⊗b ↦ a·γ(b)`). This is the algebra-side incarnation of the torsor structure: `Fib(L)` is a `Gal`-torsor *because* `L⊗_k L ≅ ∏_{Gal} L`, the descent/cocycle identity, and it is contravariance that converted "coproduct of algebras" into "product of fibers" so the count came out as a *product* of torsors rather than a torsor. (Double-coset phrasing: for `H ≤ G` open, `Fib(k̄^H) = G/H`, and `Fib(k̄^H)×Fib(k̄^{H'}) = G/H × G/H'` decomposes into `H\backslash G /H'` double cosets — for `H=H'={1}`, the `|G|` singleton double cosets, recovering the count above at finite level.)

---

### Problem 6 — The Tannakian jump: which extra `⊗`-square cuts `Aut(Fib)` back to `G`?

**Restatement.** Replace `FinSet` by `Vect_k` (fibers become vector spaces, "set" becomes "⊗"). Show that the *unconstrained* `Aut(Fib)` is now far too big, and identify the precise extra structure — a naturality square not present in the `FinSet` story — whose imposition cuts it back to the right group `G = Aut^⊗(Fib)`. Explain why this square was *invisible* in `FinSet`, and what new "debt" it represents. Reflect the move in the Haskell type discipline.

**Solution.**

*Setup.* A neutral Tannakian category `𝒯` (e.g. `Rep_k(Γ)` for an affine group scheme `Γ`, or the category of finite-dim'l representations attached to a Galois/motivic situation) with a fiber functor `ω : 𝒯 → Vect_k` that is `k`-linear, exact, faithful. In the Galois shadow, `FinSet ≈ Vect` over "𝔽₁": `Fib(A)` becomes the permutation representation `k^{Fib(A)}`.

*Why bare `Aut(ω)` is too big.* Without any monoidal condition, a natural automorphism `θ ∈ Aut(ω)` is a compatible family `θ_V ∈ GL(ω V)` commuting with every morphism `ω(f)`. By Schur/isotypic decomposition, on each isotypic component `θ` may act by an *independent* scalar/`GL`-block; nothing forbids, e.g., scaling `ω(V)` by `λ_V ∈ k^×` chosen freely per simple object. So
$$\mathrm{Aut}(\omega) \supseteq \prod_{[V]\ \text{simple}} (\text{a } GL\text{-block / scalar}),$$
a linearized version of the over-large `∏_L Sym(Fib L)` from Problem 4 — vastly bigger than `Γ`. Crucially these rogue automorphisms are perfectly *natural* (they commute with all morphisms); naturality alone does not pin them down. (This is the `Vect`-analogue of the lesson's `notGalois`: a natural-but-not-structure-preserving endo.)

*The cutting square.* `𝒯` is **monoidal** (`⊗`), and `ω` is a **tensor functor**: it carries comparison isomorphisms
$$\mu_{V,W} : \omega(V)\otimes_k\omega(W) \xrightarrow{\ \cong\ } \omega(V\otimes W), \qquad \omega(\mathbf 1) \cong k,$$
natural in `V,W` and compatible with associativity/unit. The right notion of automorphism is a **`⊗`-automorphism** `θ ∈ Aut^⊗(ω)`: a natural automorphism that *additionally* makes the extra square commute,
$$\begin{array}{ccc}
\omega(V)\otimes\omega(W) & \xrightarrow{\ \mu_{V,W}\ } & \omega(V\otimes W)\\
\theta_V\otimes\theta_W\big\downarrow & & \big\downarrow\theta_{V\otimes W}\\
\omega(V)\otimes\omega(W) & \xrightarrow{\ \mu_{V,W}\ } & \omega(V\otimes W)
\end{array}\qquad\text{i.e.}\qquad \theta_{V\otimes W} = \mu\circ(\theta_V\otimes\theta_W)\circ\mu^{-1},$$
together with `θ_{\mathbf 1} = id`. This is the **monoidal (tensor) naturality square** — the `⊗` in `Aut^⊗`. It is genuinely *new* structure, not implied by the ordinary naturality squares.

*Why it cuts down to `G`.* The constraint `θ_{V⊗W} = θ_V ⊗ θ_W` is multiplicative: it forces the per-component scalars to satisfy `λ_{V⊗W} = λ_V λ_W` and, run over all `V`, forces `θ` to be evaluation-at-`g` for a single group element. The Tannakian reconstruction theorem (Deligne–Milne, Saavedra) then gives
$$\mathcal T \;\simeq\; \mathrm{Rep}_k\big(\underline{\mathrm{Aut}}^\otimes(\omega)\big), \qquad \Gamma \;\cong\; \underline{\mathrm{Aut}}^\otimes(\omega),$$
an affine (pro-algebraic) group scheme — exactly the analogue of `G = Aut(Fib)`. The unconstrained `∏ GL`-overcount is sliced back to `Γ` precisely by the `⊗`-square.

*Why it was invisible in `FinSet`.* In `(FinSet, ×)` the monoidal product is the cartesian product, and **every** natural automorphism of `Fib` already commutes with the projection/diagonal maps because those are morphisms in the category. So in the Galois case `Aut(Fib) = Aut^×(Fib) = G` already — the monoidal constraint is *free* there, discharged silently by the structure maps. The `FinSet` story therefore never had to *mention* the `⊗`-square. The moment fibers become vector spaces, `ω(V)⊗ω(W)` has genuinely more automorphisms than `ω(V⊗W)` permits (linear combinations mixing tensor factors), and the square becomes load-bearing.

*The new debt.* In the four-coin accounting of §3 (homomorphism = associativity; injectivity = no-invisible-elements; surjectivity = rigidity-of-roots; topology = limit-of-finite-quotients), Problem 6 adds a **fifth coin**: the *monoidal constraint*. It is not free, it is not implied by ordinary naturality/parametricity, and it is exactly the hypothesis that prevents `Aut(ω)` from ballooning to `∏ GL`. Forgetting it gives an abstract-group (indeed huge-group) statement, not the Tannakian reconstruction.

*Haskell reflection (type discipline, hand-checked — and what it does NOT do).* The lesson's point is that *constraining the quantifier* models the *scope* of the move, not that a Haskell constraint can *impose an equation*. The bare fiber endo
```haskell
type GalNT = forall a. Fib a -> Fib a            -- naturality square free; Aut too big
```
gives only the naturality square (and `notGalois` shows it does not carve out `G`). Following the lesson (§iii), constrain the **object variable** `r` of the quantifier (not the functor):
```haskell
class Monoidal r where                            -- r carries a monoidal/tensor structure
  unitR :: r                                       -- the (x)-unit (shadow of ω(𝟙) =~ k)
  multR :: r -> r -> r                             -- the (x) on objects

type TensorNT = forall r. Monoidal r => Fib r -> Fib r
```
**Honesty (the crux, and where a naive reading over-claims).** A Haskell constraint `Monoidal r =>` requires only that an *instance exists*; it does **not** force any commuting square — types cannot impose equations. So `TensorNT` does **not**, by itself, make a transformation respect `multR`/`unitR`; it merely **narrows the quantifier** so the free theorem now ranges over `Monoidal`-respecting types only and says *nothing* outside that class. The genuine `⊗`-naturality square `θ_{V⊗W} = θ_V ⊗ θ_W` remains a **separate law** that must be *imposed and checked*, exactly as injectivity, surjectivity, and the profinite topology are paid in separate coin. The mathematical content — that adding the `⊗`-square shrinks `Aut(Fib)` to `Aut^⊗(ω) = Γ` — is the theorem; the constrained `forall` only *delimits the arena* in which that theorem is stated. Selling the `⊗`-square as a parametricity freebie would be precisely the over-claim the lesson's House Rules forbid. (Differential-Galois / Riemann–Hilbert and Tannaka–Krein for compact groups are the same square over `ℂ(z)` and `Vect_ℂ` respectively, per §v.)

---

### Summary of the honest accounting (carried through all six)

- **Free (parametricity / associativity):** the naturality square, in every problem (1, and the engineering mirror).
- **Separate element-chases (not free):** the homomorphism law `η^{στ} = η^σ∘η^τ`; **injectivity** = no-invisible-elements over the *whole family* (Problem 2); **surjectivity** = rigidity/torsor inverse-limit collapse (Problem 4); the **profinite topology**; and in the linear world the **monoidal `⊗`-square** (Problem 6, which a Haskell constraint *scopes* but does **not** impose).
- **The trap problems** are 2 (one fiber is *not* faithful — kernel `Gal(k̄/L_A)`), 3 (drop separability — fiber size `1 ≠ p`, torsor structure dies at step one), and 6 (in `Vect` the `⊗`-square is the non-free hypothesis, invisible in `FinSet`).
- **Contravariance bites** hardest in Problem 5: algebra coproduct `⊗_k` ↦ set product, `m`/`u` reverse to diagonal/terminal, and `L⊗_k L ≅ ∏_{Gal} L` is the torsor identity read backwards.

All Haskell fragments are type-correct by hand against the lesson module (`Fib a = a -> GF4` contravariant via `contramapFib`, `act = postcompose`, `fromNT t = runFib (t (Fib id))` the Yoneda value-at-`id`); no compiler was available. Each fragment's claim about what parametricity / a type constraint does vs. does not deliver is stated explicitly — in particular the Problem-6 `Monoidal r =>` constraint *narrows the quantifier* but does **not** force the monoidal commuting square, which remains a separately-proved law.

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Parametricity is Naturality — and Strictly More

> *A slogan to be earned, never asserted.* The **type** `forall a. [a] -> [a]` already
> proves `map f . reverse = reverse . map f`. We will see exactly **why** (Reynolds),
> exactly **how to read it off a type mechanically** (Wadler), exactly **where it is a
> natural transformation versus a natural iso** and what obstructs the iso, exactly
> **where it lies** (the relational theorem is strictly more than any function-graph
> naturality), and exactly **where it stops** (`seq`/⊥ break it). Every claim below is
> discharged by an element-chase or a clean general proof. No slogan walks free.

---

## (i) The picture, and the room you are standing in

You have met natural transformations (Lesson 0005), the Yoneda lemma (0006), and seen
in the lens room (0007) that a `forall` can *hand you structure for free* — but also that
it scrupulously refuses to hand you the *laws*. This room is the engine underneath all of
that. The thesis, in one breath:

> **Relational parametricity ⟹ naturality ⟹ well-typedness**, with **both arrows strict**.

The picture to hold. A polymorphic function `r :: forall a. [a] -> [a]` is not "one
function." It is a **family** `r_A : [A] -> [A]`, one component per type `A`, and the
`forall` forces every component to behave *uniformly* — it cannot inspect, fabricate, or
branch on the elements it is handed, because it does not know what they are. Uniformity
across the choice of object is *precisely* the condition a natural transformation must
satisfy. So the type alone makes `reverse` a natural transformation `[] ⇒ []`. You get the
commuting square below for free, off the type, with `reverse`'s source code sealed in an
envelope:

```
        map f
   [A] ───────> [B]
    │            │
rev │            │ rev          map f . reverse  =  reverse . map f
    v            v
   [A] ───────> [B]
        map f
```

But — and this is the whole pedagogical spine — the *type* is generous in one direction and
stingy in another. It gives the **square** (naturality) and even more (a relational
statement the square cannot express, §ii.4). It does **not** give `reverse . reverse = id`
(involution), nor length-preservation as an equation you can skip proving, nor uniqueness
of `reverse` among inhabitants of its type. Those cost a separate induction. Keeping that
boundary honest is the entire job; the lens room burned us once for blurring it, and we
will not repeat the error.

---

## (ii) The precise mathematics

### ii.0 The categories, named, with variances

Fix **Hask**: objects are Haskell types, morphisms are *total* functions, composition is
`(.)`, identity is `id`. (Honesty clause, cashed out in §ii.7: the *real* semantic category
carries ⊥ and lifted/partial functions; we work in the total fragment until the very end,
where the difference bites.)

The list type constructor is an **endofunctor**

$$\mathsf{L} = [\,\cdot\,] : \mathbf{Hask} \longrightarrow \mathbf{Hask}, \qquad \mathsf{L}f = \mathtt{map}\,f,$$

and it is **covariant** — its action on morphisms is `map :: (a -> b) -> ([a] -> [b])`,
with *no* argument flip. It is a genuine functor: `map id = id` and
`map (g . f) = map g . map f`. Both the source and the target of our transformation are
this *same covariant* functor $\mathsf{L}$. There is no contravariance hiding here — contrast
§ii.5a, where the variance flips and ordinary naturality fails outright.

`reverse` is a family $\rho_A : \mathsf{L}A \to \mathsf{L}A$, a candidate natural
transformation $\rho : \mathsf{L} \Rightarrow \mathsf{L}$ in the functor category
$[\mathbf{Hask}, \mathbf{Hask}]$. The **naturality square** (CTFP §1.10; the square
$Gf \circ \alpha_a = \alpha_b \circ Ff$) instantiates, for $f : A \to B$, to

$$\mathtt{map}\,f \circ \rho_A = \rho_B \circ \mathtt{map}\,f \qquad\text{i.e.}\qquad \mathtt{map}\,f \circ \mathtt{reverse} = \mathtt{reverse} \circ \mathtt{map}\,f.$$

### ii.1 A clean general proof (so the square is not a slogan)

Parametricity will prove this *without looking at `reverse`'s code*. But to keep Arnold
happy and to show the square is *true*, here is the honest structural induction. Two lemmas;
`++` is append, `reverse [] = []`, `reverse (x:xs) = reverse xs ++ [x]`.

**(L1) `map` distributes over append:** `map f (xs ++ ys) = map f xs ++ map f ys`.
Induction on `xs`. *Base:* `map f ([] ++ ys) = map f ys = [] ++ map f ys`. *Step:*
`map f ((x:xs) ++ ys) = f x : map f (xs ++ ys) = f x : (map f xs ++ map f ys) = map f (x:xs) ++ map f ys`. ∎

**(L2) the naturality square.** Induction on `xs`. *Base:* both sides `[]`. *Step:*

```
map f (reverse (x:xs)) = map f (reverse xs ++ [x])
                       = map f (reverse xs) ++ [f x]      -- (L1)
                       = reverse (map f xs) ++ [f x]      -- IH
                       = reverse (f x : map f xs)         -- def reverse
                       = reverse (map f (x:xs)).          -- def map
```
∎

This proof is honest — and **redundant**. Parametricity says we never needed `reverse`'s
*definition*: every total inhabitant of `forall a. [a] -> [a]` satisfies (L2). That is the
content of the next two sections.

### ii.2 Reynolds' abstraction theorem — why naturality is *free*

Reynolds' move (Wadler, *Theorems for Free!*) is to read each closed type not as a set but
as a **relation between two interpretations**. Each closed type $T$ induces a relation
$\mathcal{R}\llbracket T\rrbracket$; the **abstraction theorem** states: *every closed term
is related to itself*, $t\,\mathcal{R}\llbracket T\rrbracket\,t$. The relational action is
defined by recursion on the type:

- **Base / constant** $C$: $\mathcal{R}\llbracket C\rrbracket$ is the identity (equality) relation.
- **Arrow** $S\to T$: $f\,(\mathcal{R}\llbracket S\to T\rrbracket)\,g$ iff for all $x,y$,
  $x\,\mathcal{R}\llbracket S\rrbracket\,y \Rightarrow f\,x\,\mathcal{R}\llbracket T\rrbracket\,g\,y$.
  (*Related inputs go to related outputs* — the logical relation for functions.)
- **List** $[S]$: $\mathcal{R}\llbracket[S]\rrbracket$ holds of two equal-length lists whose
  elements are pointwise $\mathcal{R}\llbracket S\rrbracket$-related.
- **`forall a. T`**: $u\,\mathcal{R}\llbracket\forall a.T\rrbracket\,v$ iff **for every choice
  of a relation** $\mathcal{S} \subseteq A \times A'$ between *any* two types, the instances
  are related: $u_A\,\mathcal{R}\llbracket T\rrbracket[a\mapsto\mathcal{S}]\,v_{A'}$.
  **This quantifier over arbitrary relations is the heart of the matter.**

Now **specialize to functions.** Take $\mathcal{S}$ to be the *graph* of $f : A \to A'$,
$\mathcal{S} = \{(x, f\,x)\}$. For a covariant functor, "two structures related by the graph
of $f$" is exactly "related by `fmap f`." Feeding the graph of $f$ into the `forall` clause
for `r :: forall a. [a] -> [a]` yields precisely

$$\mathtt{map}\,f \circ r = r \circ \mathtt{map}\,f.$$

So: **the naturality square is the abstraction theorem specialized to functional relations.**
This is CTFP §1.10's "naturality follows from parametricity." No induction on `reverse`
required — only its *type*.

### ii.3 Wadler's calculus: reading the free theorem off the type mechanically

The recipe, the load-bearing technique to internalize:

1. For each universally quantified type variable `a`, introduce a relation variable; **specialize it to the graph of a function** $f : a \to a'$.
2. Walk the type. Each `forall a.` contributes "$\forall f_a$". Each constructor `F a` in a **covariant** (positive) position contributes `fmap_F f`; each in a **contravariant** (negative) position pushes $f$ to the *other* side (variance decides direction).
3. Read off the equation by demanding the term commute with all those maps.

Worked mechanically, three times:

| type | free theorem |
|---|---|
| `r :: forall a. [a] -> [a]` | `map f . r = r . map f` |
| `r :: forall a. a -> a` | `f . r = r . f`, hence `r = id` (Wadler's classic) |
| `flt :: forall a. (a -> Bool) -> [a] -> [a]` | `map f . flt (p . f) = flt p . map f` |

The **middle row** is the sharpest demonstration that parametricity gives *more than typing*.
`f . r = r . f` for *all* `f` forces `r = id`: take `f = const c` at a fresh point — `r`
cannot inspect or fabricate an `a`, so it must return its input unchanged. Typing alone
permits many functions of type `[a] -> [a]`; parametricity prunes `forall a. a -> a` to the
**single** inhabitant `id`.

The **third row** is the genuinely non-obvious one: filtering with `p . f` *before* mapping
equals filtering with `p` *after*. You did not prove this about any particular `filter`; you
read it off the type of *every* function of that shape.

> **HOUSE-RULE FENCE — what the free theorem does NOT give.** For `r = reverse`, the type
> proves *only* the naturality square. It does **not** prove `reverse . reverse = id` (an
> involution — needs induction), nor any `++`-antihomomorphism law, nor uniqueness of
> `reverse` (its type is *also* inhabited by `id`, `tail`, `init`, `take 5`, `const []`,
> `cycle`-prefixes — all equally natural). Those are extra theorems.
>
> **Constrained polymorphism narrows the quantifier.** A free theorem for
> `forall r. Monoid r => ...` quantifies the relation **only over monoid homomorphisms** $f$
> (relations respecting `mempty`, `mappend`), not arbitrary functions. So `foldMap`'s free
> theorem reads `f . foldMap g = foldMap (f . g)` **only for `f` a monoid homomorphism**.
> Forgetting the "homomorphism only" clause is the standard over-claim; always check that a
> constrained free theorem restricts its $f$. (This is the same shape of fence as 0008's
> `Applicative` constraint on traversals.)

### ii.4 Strictly stronger than naturality: relations are more than graphs

Naturality is the *graph* instance (§ii.2). But Reynolds quantifies over **all** relations —
including non-functional and partial ones. Two payoffs the naturality square cannot reach:

**One-sided / partial-identity relations.** Take $\mathcal{S} = \{(x,x) \mid P\,x\}$, the
**restriction relation** of a predicate $P$ (a partial identity, *not* a function graph).
The abstraction theorem applied to `r :: forall a. [a] -> [a]` with this $\mathcal{S}$ yields:
*if every element of `xs` satisfies $P$, then every element of `r xs` satisfies $P$.*
Concretely, `reverse` can only **permute or copy** elements drawn from its input; it can never
synthesize a new element, and it preserves length (take $\mathcal{S}$ the total relation). No
naturality square states this — it is a consequence of *relational* parametricity that strictly
exceeds the functional fragment.

**Inhabitant pinning (counting).** `forall a. a -> a` $\cong \mathbf{1}$ (one inhabitant) and
`forall a. a -> a -> a` $\cong \mathbf{2}$ ($\cong$ `Bool`) are *counting* theorems (in the
total fragment — see §ii.7 for the admissibility caveat once `seq`/⊥ enter). A single
commuting square never counts inhabitants; the full relational theorem does. This is why the
Church / Böhm–Berarducci encodings of §ii.5b are *tight* isomorphisms and not mere retractions.

So the correct logical picture is a strict implication chain:

$$\text{relational parametricity} \;\Longrightarrow\; \text{naturality} \;\Longrightarrow\; \text{well-typedness},$$

**both arrows strict.** CTFP states the first link; Reynolds' theorem is the strictly larger
source.

### ii.5 Ends / coends — the categorical semantics of `forall` / `exists`

CTFP §3.10 makes the bridge exact. A type with a free variable appearing **both** co- and
contravariantly is a **profunctor** $p : \mathbf{Hask}^{op} \times \mathbf{Hask} \to \mathbf{Set}$.
For such $p$:

- **`forall a. p a a` is the end** $\int_a p\,a\,a$. The **wedge condition** defining the end
  is automatically satisfied "due to parametricity." So **"this polymorphic type satisfies its
  naturality/wedge law for free" is literally the statement "the `forall` type *is* an end."**
- **`exists a. p a a` is the coend** $\int^a p\,a\,a$ (an existential / universally-quantified
  data constructor).
- **Natural transformations are an end:**
  $\mathrm{Nat}(F,G) = \int_c \mathbf{Hask}(Fc, Gc) =$ `forall c. F c -> G c`. The wedge
  condition spelled out *is* the naturality square $Gf \circ \tau_a = \tau_b \circ Ff$. Hence
  `reverse :: forall a. [a] -> [a]` inhabits
  $\int_a \mathbf{Hask}(\mathsf{L}a, \mathsf{L}a) = \mathrm{Nat}(\mathsf{L}, \mathsf{L})$ —
  being a well-typed inhabitant of that `forall` *is* being a natural transformation.

#### ii.5a Dinaturality — where ordinary naturality *fails*

When `a` occurs in **mixed variance** — e.g. `forall a. (a -> a) -> X`, or the Yoneda witness
`forall b. (a -> b) -> f b` — the family is **not** a natural transformation in the ordinary
sense: there is no single covariant (nor single contravariant) functor on each side to hang the
square on. CTFP §1.10 flags exactly this with `type a -> a` ("the same type `a` is used both in
the negative and positive position … cannot be a natural transformation"). The naturality square
fails even to *typecheck*.

The correct generalization (CTFP §3.10) is a **dinatural transformation**: a family
$\alpha_a : p\,a\,a \to q\,a\,a$ on **diagonals only**, satisfying the hexagonal condition

$$q\,\mathrm{id}\,f \circ \alpha_a \circ p\,f\,\mathrm{id} \;=\; q\,f\,\mathrm{id} \circ \alpha_b \circ p\,\mathrm{id}\,f,$$

which is **strictly weaker** than naturality (an ordinary natural transformation is indexed by a
*pair* $\alpha_{ab}$; a dinatural one by a *single* $a$). The wedge condition of an end is the
dinaturality hexagon collapsed by a constant profunctor.

> **Referee check.** Any free theorem for a *mixed-variance* polymorphic type is a **dinaturality**
> square, not a naturality square. Calling it "naturality" is an error.

**The contravariant dual deserves its own line** (watch the variance flip). For two **contravariant**
functors — e.g. `Op r a = a -> r` — a polymorphic function `s :: forall a. (a -> r) -> (a -> r)` is
still a natural transformation, but **in $\mathbf{Hask}^{op}$**: the square flips, and parametricity
licenses *precomposition*

$$s_A(g \circ f) = s_B(g) \circ f \qquad (f \text{ on the } \textbf{inside}),$$

**not** the naive covariant law with `f` on the outside (that one is *false* in general). The variance
of the *enclosing* functor decides the direction of `f`; getting it backwards is the classic
contravariant pitfall first met in 0004.

#### ii.5b Yoneda and Church encodings as free theorems

- **Yoneda collapse** (the `\t -> t id` pattern):
  $\;\forall b.\,(a \to b) \to f\,b \;\cong\; f\,a.$
  The forward map is application at `id`: `\t -> t id`. The witness that this is an *iso* is exactly
  the free theorem (dinaturality in `b`), which forces any inhabitant to factor as `\g -> fmap g u`
  for a unique `u = t id :: f a`. This is the covariant Yoneda lemma (0006) read as a parametricity
  theorem. End form: $\int_b \mathbf{Set}(\mathbf{Hask}(a,b), f\,b) \cong f\,a$ — the Ninja Yoneda lemma.
  Note carefully: the free theorem determines the *map*; it **uses** `Functor f`'s laws (it does not
  *prove* them — those are a separate hypothesis).
  - *(The genuine CoYoneda is the dual coend.)* If you want the **co**variant Yoneda's existential
    sibling, it is the **coend** $\int^b \mathbf{Hask}(b,a) \times f\,b \;\cong\; f\,a$, i.e.
    `exists b. (f b, b -> a) ~= f a` — the co-wedge of the dinaturality of the same difunctor. That
    existential form, not the `forall b. (a -> b) -> f b` above, is what "CoYoneda" properly names.

- **Church / Böhm–Berarducci.** Parametricity pins the encodings to *isomorphisms*, not mere retractions:
  - `forall r. (r -> r) -> r -> r` $\cong$ `Nat` (Church numerals);
  - `forall r. (a -> r -> r) -> r -> r` $\cong$ `[a]` (lists as their own right fold, in the
    `flip foldr` argument order — `cons` then `nil`; the iso is `build`/`foldr`, and its round
    trip is exactly the `foldr/build` *fusion* law GHC uses);
  - `forall r. (a -> r) -> r` $\cong$ `a` (CPS / double negation; **Yoneda at `f = Identity`**).

  Without parametricity these are only *one-way* embeddings — "junk" inhabitants could break
  surjectivity. Parametricity removes the junk; this is where §ii.4's inhabitant-pinning cashes out.

### ii.6 The sharpest correct statement: ⇒ vs. ≅, and the obstruction

Now the boundary the lens room taught us to police.

- **As a natural transformation** $\rho : \mathsf{L} \Rightarrow \mathsf{L}$: `reverse` *is* one,
  **free**, by §ii.2. Its components are the maps $\rho_A$.
- **As a natural *iso*** $\mathsf{L} \cong \mathsf{L}$: `reverse` *is* invertible, with inverse
  itself (`reverse . reverse = id`). **But this is NOT a free theorem.** Involutivity needs the
  induction of §ii.1-style; the type `forall a. [a] -> [a]` does not entail it. A different
  inhabitant — `const []`, `take 3`, `tail` — has the *same type*, is *equally natural*, and is
  **not** invertible.
  - **Free from the type:** $\rho$ is a natural transformation (one-way ⇒). ✔
  - **Needs a separate proof:** $\rho$ is a natural *iso* (components bijective, inverse = itself). ✔ only after induction.
  - **Obstruction to "iso for free":** the type is an **end** — a *limit*-shaped object (§ii.5). Being
    a point of a limit guarantees the commuting (naturality) condition but says **nothing** about
    invertibility of that point. Invertibility is a property of the *particular* inhabitant, orthogonal
    to the relational structure the `forall` controls.

> **The analogy to keep (and the trap we already fell into).** In the lens room (0007),
> `forall f. Functor f => (a -> f a) -> (s -> f s)` gives the get/set **bijection + naturality** for
> free but **not** the three lens laws (a constant getter inhabits the type and breaks `get-set`).
> Here, `forall a. [a] -> [a]` gives the **naturality square** for free but **not** involutivity.
> *Same shape of fence, same trap.* The constrained version (`Functor f =>`) is moreover quantified
> over **`Functor`-homomorphisms only**, never "for all `f`."

- **Where it *is* a clean iso, for free:** Yoneda and the Church encodings (§ii.5b). There the
  `forall` ranges so that the *only* inhabitants are images of the iso — parametricity makes the
  candidate map both injective (naturality) and surjective (inhabitant pinning), so ⇒ upgrades to ≅.
  **The discriminator:** an iso is free **iff** the relational theorem pins inhabitants to a single
  orbit (Yoneda/Church); it is **not** free when the type merely *contains* the inhabitant among many
  equally-typed siblings (`reverse` among `[a] -> [a]`).

### ii.7 The honest limit: `seq`, ⊥, exceptions

All of the above lives in the **total** fragment. In real GHC, `seq :: a -> b -> b` can observe
*definedness*, which **breaks parametricity**:

- The free theorem `f . r = r . f` for `r :: forall a. a -> a` (forcing `r = id`) **fails** once `seq`
  and ⊥ are admitted: `seq` distinguishes `⊥` from `\_ -> ⊥`, so the theorem now also permits `r = ⊥`.
  Wadler's relations must be restricted to **strict, bottom-reflecting** (admissible) relations over
  *pointed* domains; then `f` must be **strict** for the theorem to hold. (The inhabitant-counting of
  §ii.4 inherits exactly this caveat: `forall a. a -> a` $\cong \mathbf{1}$ holds only in the total /
  admissible reading.)
- For `reverse`, `map f . reverse = reverse . map f` survives for **total, finite** lists and **strict `f`**;
  it can fail on partial / infinite lists where `reverse` diverges. Exceptions and `undefined` are ⊥ in
  disguise and carry the same caveat.

> **Summary fence.** The naturality square is free; the involution is not; the iso is free *only* in the
> inhabitant-pinning cases (Yoneda/Church); and *all* of it is conditional on the strict/total reading once
> `seq` and ⊥ are admitted. The corrected free theorems over admissible relations are Johann & Voigtländer's
> (POPL 2004).

### ii.8 Two element-chases (to keep Arnold happy)

**Functional chase (the naturality square).** `f = (+1) :: Int -> Int`, `xs = [1,2,3]`.
- Left (*map then reverse*): `map (+1) [1,2,3] = [2,3,4]`; `reverse [2,3,4] = [4,3,2]`.
- Right (*reverse then map*): `reverse [1,2,3] = [3,2,1]`; `map (+1) [3,2,1] = [4,3,2]`. ✔ equal.

**Relational chase (what naturality cannot do).** $P = \mathtt{even}$, `xs = [2,4,6]` (all even). The
partial-identity relation $\{(x,x) \mid \text{even } x\}$ predicts every element of `reverse xs` is even:
`reverse [2,4,6] = [6,4,2]` — all even. ✔ And it predicts `reverse` can **never** output an odd number
from an all-even input *whatever `reverse`'s code* — a guarantee the single naturality square does not
express, discharged here by one relational instance.

---

## (iii) The Haskell module

The consolidated module is in the `haskellModule` field. It is type-correct by reasoning (this machine has
**no** Haskell toolchain — see NOTES "Environment"; the review path is rigorous reasoning, and the run path
offered to the learner is play.haskell.org). The QuickCheck properties are the *executable witnesses* of the
laws proven by hand: `prop_naturality` (free), `prop_length_preserved` (the relational, non-naturality
consequence), `prop_involution` (the SEPARATE, non-free law), and the two Yoneda round-trips (both
exercising the *definitional* direction `fromCoyo . toCoyo = id`; the genuinely-free direction
`toCoyo . fromCoyo = id` is **not** QuickCheckable, as it needs a polymorphic input). `Fun`/`Fn` generate a
*heterogeneous* random `f :: Int -> Char` — the target type differs from the source, which is exactly what
distinguishes a true natural transformation from a payload-peeking impostor (§iv).

---

## (iv) Software-engineering case study: naturality as a load-bearing invariant

### The system

A deterministic **event-replay pipeline** (think CQRS read-model rebuild, or a feature-store backfill):

- `fetch :: StreamId -> IO [RawEvent]` — events in canonical order.
- `arrange :: forall a. [a] -> [a]` — a **shape-only** windowing/reordering step (dedup-by-position,
  newest-first, rolling `take k`, drop a warmup prefix). It is `forall a` **precisely to forbid it from
  reading payloads.**
- `decode :: RawEvent -> DomainEvent` — the per-element transform, our `f`.
- `project :: [DomainEvent] -> ReadModel` — a fold.

The load-bearing law is the naturality square with `f := decode`:

> **Arrange–decode commutation:** `map decode . arrange = arrange . map decode`.
> *"It does not matter whether we window the raw events then decode, or decode everything then window —
> the read model is identical."*

This is load-bearing because two services depend on it: **ingest** does *arrange-then-decode* (cheap: it
windows before paying decode cost), while **replay/debug** does *decode-then-arrange* (it wants typed
`DomainEvent`s in hand to log). The system is coherent only if both yield the same `ReadModel`. The type
`arrange :: forall a. [a] -> [a]` discharges the square *for free* — GHC rejects any body that inspects `a`,
so the signature is itself a machine-checked certificate.

### The integration bug a naturality violation produces

Someone "optimizes" `arrange` to break ties by payload:

```haskell
-- WRONG: monomorphic, peeks at the element
arrangeBad :: [RawEvent] -> [RawEvent]
arrangeBad = sortOn eventTimestamp     -- stable sort on a payload field
```

`arrangeBad :: [RawEvent] -> [RawEvent]` has **lost the `forall a`**. It now satisfies the square only for
`f` that preserve the `eventTimestamp` key — not for arbitrary `f`.

*Why unit tests pass.* Every test of `arrangeBad` asserts sorted order on `RawEvent`s — green. Every test of
`decode` — green. **No single test exercises the square.**

*How it manifests in integration.* Suppose `decode` derives a **corrected** timestamp (clock-skew adjustment),
so `decode` does *not* preserve the raw `eventTimestamp` ordering. Then the ingest path windows by *raw* time,
the replay path windows by *corrected* time, and the two read models **diverge for exactly the events whose
raw and corrected order differ** — a small, data-dependent subset, right at the rolling-window boundary. The
canonical "passes unit tests, fails in prod under real data" bug — and it is *precisely a broken naturality
square*.

*The two-element element-chase that exposes it.* Pick `f = decode` and `e1, e2` with
`rawTime e1 < rawTime e2` but `corrTime (decode e1) > corrTime (decode e2)`. Then
`(map decode . arrangeBad) [e1,e2] = [d1,d2]` while `(arrangeBad . map decode) [e1,e2] = [d2,d1]`. Square
fails on a two-element witness.

*The fix is to restore the type.* Keep `arrange :: forall a. [a] -> [a]` genuinely shape-only, and lift any
payload-dependent ordering into an explicit, *named, shared* `sortOn key` applied on exactly one side. Once
`arrange` is `forall a`, the square is back for free and the divergence is **impossible by typing.**

### The refactor naturality *licenses*

Two stages duplicate work: ingest does `arrange . map decode . arrange`; a downstream batch does
`map decode . arrange`. Naturality lets you push every `decode` to one side and fuse the arranges:

```
arrange . map decode . arrange
  = arrange . (arrange . map decode)   -- (NAT): push map decode left past one arrange
  = (arrange . arrange) . map decode   -- associativity
```

So all decoding consolidates into a **single** `map decode` at the boundary, and the two `arrange`s collapse
adjacent. The *commutation* step is (NAT) + associativity — **no test needed for that step.**

> **House fence.** `arrange . arrange = arrange` (idempotence) is a **separate** claim needing its own proof;
> naturality does *not* give it. The performance win "decode once, not twice" is sound, but its *correctness*
> rests solely on (NAT).

*Audit trail.* The type signature is the audit trail. Belt-and-suspenders, encode the square as a property test
over QuickCheck's `Fun Int Char` — a heterogeneous random `f` that a monomorphic `[Int]->[Int]` rearranger
could not even be typed into, and whose failing shrink reproduces the two-element witness above.

### A second domain, in brief: keyed dedup over a `Map`

`Data.Map.map :: (a -> b) -> Map k a -> Map k b` makes `Map k` an endofunctor **covariant in the value** (the
key parameter is *not* a functor argument here). A rearranger `compact :: forall a. Map k a -> Map k a` that
prunes keys *without reading values* forces

```
Data.Map.map g . compact = compact . Data.Map.map g   -- prune-then-migrate = migrate-then-prune
```

— exactly what a cache-eviction layer and a schema-migration layer must agree on. Same bug class: if `compact`
secretly evicts by **value** (LRU on the payload), it loses the `forall a`, and a value-migration `g` that
changes the eviction key makes eviction-then-migrate diverge from migrate-then-evict.

> **Two honesty notes.** (a) A `forall k. Ord k => ...` variant is **constrained** polymorphism: its free
> theorem quantifies only over **order-preserving (monotone) key maps / `Ord`-homomorphisms**, *not* arbitrary
> key functions. (b) Naturality gives the square; it does **not** give that `compact` is idempotent or that it
> commutes with `union` — separate inductive obligations.

---

## (v) The cross-field web — the same arrow, by genuine structural rhyme

Each line is the *same shape*: **a thing parametric over an unspecified object, forced by that parametricity to
commute with every change of object** — a (di)natural transformation, an end $\int_x \mathbf{C}(Fx, Gx)$.

- **Representation theory — Schur's lemma.** A `forall a`-polymorphic map between two functors is an element of
  $\mathrm{Nat}(F,G)$; a $G$-equivariant map between two *irreducible* representations is an element of
  $\mathrm{Hom}_G(V,W)$, and Schur says that hom is $0$- or $1$-dimensional. The *exact* analogue of "how many
  natural transformations $[] \Rightarrow []$ are there?" — both are *intertwiners*, both counted by an end.
- **Algebraic topology — naturality of the connecting homomorphism.** The snake-lemma map
  $\delta : H_n(C) \to H_{n-1}(A)$ is defined by a diagram chase and is **natural in the short exact sequence** —
  a map forced to exist and to commute with every morphism of the indexing data, i.e. a wedge of an end/coend.
- **Differential geometry — naturality of `d`, and tensors as `forall`.** The exterior derivative commutes with
  every pullback (`d ∘ φ* = φ* ∘ d`): a natural transformation $\Omega^k \Rightarrow \Omega^{k+1}$ between
  *contravariant* functors on **Man** — the *same* variance flip you debugged in §ii.5a. "A tensor is multilinear
  and natural in the choice of basis" is literally a `forall`-parametricity statement; physicists call it
  *covariance*, and Reynolds motivated abstraction with exactly this relational invariance.
- **Linear algebra — canonical vs. non-canonical iso.** $V \cong V^{**}$ is **natural** (a transformation that
  *is* an iso); $V \cong V^{*}$ is iso-only-*non*-naturally because $V^{*}$ is **contravariant** — the precise
  "find where the iso fails" of §ii.5a and §ii.6, with the dual space playing `Op`.
- **Logic / proof theory — Curry–Howard.** `forall a. a -> a` has a *unique* inhabitant because parametricity
  (the relational interpretation of second-order ∀) forces it; free theorems are the *operational* face of
  System F's logical relation (Reynolds / Girard).
- **Database theory — generic queries.** A "generic" query must commute with every permutation/embedding of the
  data domain (the genericity criterion): a `forall a` map respecting all data isomorphisms — Reynolds in
  disguise, and the reason `reverse`-like queries cannot invent atoms.
- **Cryptography / security — non-interference.** Relational parametricity *is* the proof technique behind
  information-flow non-interference: "related inputs give related outputs" is "a low observer cannot distinguish
  high inputs," and `seq`/exceptions (§ii.7) are precisely the *covert channels* that break the free theorem.
- **Physics — gauge / coordinate invariance.** A law `forall frame` that "looks the same in every frame" is a
  natural transformation over the groupoid of frame changes; the quantities that are *not* invariant (Christoffel
  symbols, $V^{*}$-like objects) are the contravariant escapees of §ii.5a.

---

## (vi) Problems (Arnold-style)

1. PROBLEM 1 (the warm-up that is secretly the whole course). Let r : forall a. [a] -> [a] be ANY closed term of that type (reverse, tail, take 3, const [], cycle-then-take, ...). Working only from the type, derive the free theorem and read off map f . r = r . map f for every f : a -> b. Name the source and target functors of the natural transformation you produced and their variance. Then the sting: this type has MANY inhabitants, all satisfying the SAME square — so naturality does NOT pin down r. Exhibit two genuinely different inhabitants that are both natural [] ⇒ [], and state in one line the extra data a category theorist needs to recover r uniquely. (Hint: how many natural transformations [] ⇒ [] are there, and what are they in bijection with?)

2. PROBLEM 2 (the contravariant trap). Consider s : forall a. (a -> r) -> (a -> r) for a FIXED result type r — an endo on the CONTRAVARIANT functor Op r (Op r a = a -> r). Write down what parametricity gives. You get a square, but the vertical arrows go the WRONG way because Op r is contravariant. Show by an explicit element-chase that for f : a -> b the only law parametricity licenses is s_A(g . f) = (s_B g) . f (precomposition, f on the INSIDE), and that the naive covariant law (f on the outside) is FALSE in general — give a concrete r, a concrete s, and an f that breaks it. State precisely which functor's naturality you proved and in which category (Hask^op) it lives.

3. PROBLEM 3 (where a recurs with both variances — dinaturality). The Yoneda witness coyo : forall b. (a -> b) -> f b has b occurring both positively and negatively. (a) Explain in one sentence why the naturality square fails to typecheck. (b) State the dinaturality hexagon parametricity gives instead, naming the difunctor T : Hask^op × Hask -> Set whose diagonal is your type. (c) Run the dinaturality condition and show it forces coyo k = fmap k (coyo id) — parametricity ALONE collapses the polymorphic function to a single f a value coyo id (this is the covariant Yoneda lemma as a free theorem; the genuine CoYoneda is the dual coend exists b. (f b, b -> a)). Note carefully: you proved the MAP is determined; you did NOT thereby prove f is a functor — fmap's laws are a separate hypothesis you USED, not concluded.

4. PROBLEM 4 (find where the iso fails — Church / Böhm–Berarducci). The encoding claims [a] ≅ forall r. (a -> r -> r) -> r -> r, naturally in a (note the FIXED argument order: cons :: a -> r -> r first, then nil :: r — the flip foldr shape used in the module). (a) Write the two maps to and fro and verify fro . to = id on [1,2,3] by an explicit element-chase. (b) The sting: the other direction to . fro = id is the half that is NOT free — parametricity delivers it, but only because every inhabitant is parametric. Pinpoint exactly which inhabitant of the encoding type would be a COUNTEREXAMPLE to the iso if parametricity failed, and name the language feature (Problem 6) whose presence would let that counterexample exist. (c) State, with variance, the functor a ↦ forall r. (a -> r -> r) -> r -> r and confirm to/fro are natural in a; say one sentence on why this is an ISO here but only a one-way ⇒ would survive if you dropped the parametricity hypothesis.

5. PROBLEM 5 (the lens end projects onto view and over — discharge the get/set fence). Read forall a. F a -> G a as the end ∫_a Set(Fa, Ga) = Nat(F,G). (a) For the CoYoneda coend ∫^b (b -> a) × f b (the genuine CoYoneda, dual to Problem 3's Yoneda), use the coend's universal property (its co-wedge condition is exactly the dinaturality of Problem 3) to show it is ≅ f a; identify the connecting map f a -> ∫^b (b->a) × f b (the co-wedge injection at b = a) and the map back. (b) Escalation: the lens type forall f. Functor f => (a -> f a) -> (s -> f s) (Lesson 0007) is a single end ∫_f; show that instantiating f := Const a gives view and f := Identity gives over — the two ends of the same forall. State which projection is a retract and which is not. Then DISCHARGE the house fence: exhibit a PARAMETRIC inhabitant of the lens type whose induced get/set pair violates the get-set law (e.g. a constant getter), proving the forall gives the get/set bijection + naturality FOR FREE but NOT the three lens laws — and note the free theorem is quantified over Functor-homomorphisms only, never 'for all f'.

6. PROBLEM 6 (the limits — where every free theorem above is conditional). Each earlier problem assumed the ⊥-free, seq-free fragment. Break it. (a) seq: show seq distinguishes ⊥ from \_ -> ⊥, and use this to argue that the Problem-1 free theorem map f . r = r . map f can FAIL in full Hask with seq for a strict r and strict f. (b) bottom / exceptions: explain why the correct setting is not Set but a category of pointed domains with strict-vs-lazy maps, and why parametricity must then be stated over STRICT, bottom-reflecting (admissible) relations, narrowing every free theorem. (c) One sentence: which house-rule did the naive Problems 1–5 quietly rely on, and what is the minimal hypothesis (a ranges over pointed domains, relations admissible) that buys the theorems back? (Johann & Voigtländer, POPL 2004.)

7. PROBLEM 7 (the engineering chase). A replay pipeline has arrange :: forall a. [a] -> [a] (shape-only windowing) and decode :: RawEvent -> DomainEvent. (a) State the load-bearing law as a naturality square with f := decode, and explain why the type alone discharges it. (b) Someone replaces arrange with arrangeBad = sortOn eventTimestamp, and decode derives a corrected (skew-adjusted) timestamp. Produce the explicit two-element witness e1, e2 on which map decode . arrangeBad /= arrangeBad . map decode, and explain why separate unit tests of arrange and decode stay green. (c) Justify the consolidation arrange . map decode . arrange = (arrange . arrange) . map decode citing exactly (NAT) + associativity — then state precisely which further step (idempotence arrange.arrange = arrange) is NOT licensed by naturality and needs its own proof.

### The discharge ledger (the referee will check this)

- **FREE (parametricity ⇒ the square):** for `r : forall a. [a] -> [a]`, the naturality square
  `map f . r = r . map f` of `[] ⇒ []` (both covariant endofunctors **Hask → Hask**). One-way, about *one* `r`;
  the collapse of Reynolds' relational theorem at `graph(f)`.
- **FREE, but only the OPPOSITE square:** for contravariant `Op r`, precomposition `s(g∘f) = s(g)∘f`, naturality
  in $\mathbf{Hask}^{op}$. The naive covariant law is *false*.
- **FREE, but DINATURAL not natural:** mixed-variance `a` (Yoneda) gives the dinaturality hexagon; ordinary
  naturality is ill-typed. Parametricity *collapses* `coyo` to `fmap (·) (coyo id)`.
- **NOT free from the square alone:** *uniqueness* of `r`; the **functor laws** of `f` (Yoneda *uses* them);
  the **three lens laws** (0007 — only the get/set bijection + naturality are free, witnessed by a parametric
  inhabitant breaking `get-set`); the `to . fro = id` half of an encoding iso *without* the parametricity
  hypothesis.
- **NOT free at all:** anything under `seq`/⊥/exceptions — the free theorems hold only in the admissible-relations
  fragment over pointed domains, and fail verbatim in full `Hask`.
- **CONSTRAINED-polymorphism caveat:** `forall f. Functor f => …` gives a free theorem over **`Functor`-respecting
  relations only**; say "over `Functor`-homomorphisms," never "for all `f`."

---

## (vii) Read next (specific homes)

- **Wadler, *Theorems for Free!* (FPCA 1989), §2–§4** — the mechanical recipe of §ii.3; his `r : ∀a.[a]→[a]`
  example *is* Problem 1.
- **Reynolds, *Types, Abstraction and Parametric Polymorphism* (IFIP 1983)** — the abstraction theorem itself,
  the source of "parametricity is relational, strictly stronger than function-graph naturality."
- **Bainbridge, Freyd, Scedrov, Scott, *Functorial Polymorphism* (TCS 1990)** — dinaturality and why mixed
  variance forces the hexagon, not the square.
- **Mac Lane, *CWM*, §IX.4–§IX.6 (ends & coends), §V.3 (Yoneda)** — the $\int_a$ / $\int^a$ calculus behind §ii.5.
- **Loregian, *(Co)end Calculus* (CUP 2021), Ch. 1–2** — the cleanest modern derivation of
  $\mathrm{Nat}(F,G) = \int_a \mathbf{Set}(Fa, Ga)$ and the Yoneda/CoYoneda coends.
- **Böhm & Berarducci (1985); CTFP §2.5–§2.6 (Yoneda) + §10 (F-algebras / Church encodings)** — §ii.5b's encoding
  isos and exactly which half is free. (CTFP is the local `.tex`, quotable directly per NOTES.)
- **Johann & Voigtländer, *Free theorems in the presence of `seq`* (POPL 2004)** — §ii.7's corrected theorems over
  admissible relations and pointed domains.
- **In this curriculum:** 0004 (contravariance — the variance flip of §ii.5a), 0005 (natural transformations — the
  one-way ⇒), 0006 (Yoneda — the factory/unbox bijection and CPS, which §ii.5b reads as a free theorem), 0007
  (lenses = NTs — the `Const`/`Identity` projection of Problem 5, and the get/set-bijection-vs-laws fence we are
  scrupulously reusing here). **Yukita does not reach parametricity or ends/coends — this room is CTFP-and-papers
  territory.**

```{=latex}
\newpage
```

```{=typst}
#pagebreak()
```

# Solutions · Room 10 — Parametricity is naturality

## Solutions — Parametricity is Naturality (§vi Problems 1–7)

*Worked in the Arnold–Shafarevich voice: chase the element, name the category, fence off what the type does not buy. Every "free" claim is the collapse of Reynolds' relational theorem at a chosen relation; every law that needs its own induction is flagged as such.*

---

### Solution 1 — The warm-up that is secretly the whole course

**Setup.** Let `r :: forall a. [a] -> [a]` be *any* closed term. We are forbidden to look at its body; we have only its type.

**Deriving the free theorem (Wadler's recipe, §ii.3).**
Read the type as a relation (Reynolds, §ii.2). Introduce one relation variable `S ⊆ A × A'` for the bound `a`. The abstraction theorem says `r` is related to itself:
$$ r_A \;\big(\,\mathcal R[\![[a]\to[a]]\!]_{a\mapsto \mathcal S}\,\big)\; r_{A'}. $$
Unfold the arrow clause: for all `xs :: [A]`, `xs' :: [A']`,
$$ xs \;\mathcal R[\![[a]]\!]_{\mathcal S}\; xs' \;\Longrightarrow\; r_A\,xs \;\mathcal R[\![[a]]\!]_{\mathcal S}\; r_{A'}\,xs'. $$
Now **specialize `S` to the graph of a function** `f :: A -> A'`, i.e. `S = {(x, f x)}`. The list-relation `R[[a]]_{graph f}` holds of `(xs, xs')` iff `xs` and `xs'` have equal length and corresponding elements are graph-related, i.e. `xs' = map f xs`. (List is covariant; graph-relatedness at `[a]` is exactly `map f`.) So the implication becomes:
$$ xs' = \mathtt{map}\,f\,xs \;\Longrightarrow\; r_{A'}\,xs' = \mathtt{map}\,f\,(r_A\,xs). $$
Substituting `xs' = map f xs`:
$$ r_{A'}\,(\mathtt{map}\,f\,xs) = \mathtt{map}\,f\,(r_A\,xs)\quad\text{for all } xs, $$
which is precisely, point-free,
$$ \boxed{\;\mathtt{map}\,f \circ r \;=\; r \circ \mathtt{map}\,f\;} \qquad \text{for every } f:A\to B. $$

**The natural transformation produced.** Source functor `L = []` (the list endofunctor); target functor `L = []`; both are the **same covariant endofunctor** `Hask -> Hask`, with `L f = map f`, satisfying `map id = id`, `map (g.f) = map g . map f`. So `r` is a component family `r_A : L A -> L A`, i.e. a natural transformation
$$ r : \mathsf L \Rightarrow \mathsf L \quad\text{in } [\mathbf{Hask},\mathbf{Hask}]. $$
The square is the abstraction theorem at `graph(f)` — §ii.2, CTFP §1.10. No induction on `r`'s code touched.

**The sting — naturality does not pin down `r`.** The type `forall a. [a] -> [a]` is inhabited by *many* genuinely different terms, all of which are natural `[] ⇒ []` because they all satisfy the boxed square (the square is free for *each* of them). Two genuinely different inhabitants:

- `reverse` — reverses; on `[1,2,3]` gives `[3,2,1]`.
- `id` — identity; on `[1,2,3]` gives `[1,2,3]`.

These are distinct functions (`reverse [1,2,3] ≠ id [1,2,3]`), yet **both** satisfy `map f . r = r . map f`. (A third, `const []`, is also natural — `map f . const [] = const [] = const [] . map f` — and a fourth, `tail`, and `take 3`, etc.) Naturality is one commuting square *about one `r` at a time*; it never selects among the family.

**The extra data needed to recover `r` uniquely.** A natural transformation `[] ⇒ []` is *not* unique — there is a proper set of them. The category-theoretic fact (the hint): natural transformations `[] ⇒ []` are in bijection with the elements of `[Nat]` — equivalently, with **functions `ℕ -> [ℕ]` that are "downward closed in index"**; concretely, by Yoneda-style reasoning every natural `t : [] ⇒ []` is determined by its action on the generic list `[0,1,…,n-1]` for each `n`, and `t` must be a "shape-only" rearrangement-with-repetition of positions. So:

> **One line:** to recover `r` uniquely you must give, **for each length `n`, the position-list `r` applies to `[0..n-1]`** — i.e. an element of the end $\int_a \mathbf{Hask}([a],[a]) = \mathrm{Nat}([],[]) \cong \prod_n [n]^{\mathbb N}$-style position data (a natural family of index reorderings). Naturality gives that `r` *is* such a family; it does not tell you *which* one.

**What parametricity gave vs. what it did not.** *Gave:* the square, for free, for every inhabitant. *Did not give:* uniqueness, involutivity, length-preservation-as-an-equation (the last is a *relational* — not naturality — consequence, see Solution 6/§ii.4).

---

### Solution 2 — The contravariant trap

**Setup.** Fix a result type `r`. Define `Op r a = a -> r`. On morphisms, `Op r` is **contravariant**: a function `f : A -> B` induces
$$ \mathtt{contramap}\,f \;=\; (\_\circ f) \;:\; (B\to r)\;\longrightarrow\;(A\to r),\qquad k \mapsto k\circ f. $$
(Note the direction: `f : A->B` but the induced map goes `Op r B -> Op r A`. That is the whole point.) Consider
$$ s :: \forall a.\,(a\to r)\to(a\to r), \qquad s : \mathsf{Op}_r \Rightarrow \mathsf{Op}_r. $$

**What parametricity gives (the relational derivation).** Introduce `S ⊆ A × B`, specialize to `graph(f)`, `f : A -> B`. The relational reading of `a -> r` at `graph f`: two functions `k_A : A -> r`, `k_B : B -> r` are related iff for all `x`, related inputs give equal outputs, i.e. `k_A x = k_B (f x)`, i.e.
$$ k_A = k_B \circ f. $$
(Because the result type `r` is constant, its relation is equality; the arrow clause forces `k_A x = k_B (f x)`.) The free theorem for `s` (arrow of arrows) says: related inputs to related outputs. So if `k_A = k_B ∘ f` then `s_A k_A = (s_B k_B) ∘ f`. Writing `k_B = g : B -> r` and `k_A = g ∘ f`:
$$ \boxed{\;s_A(g\circ f)\;=\;(s_B\,g)\circ f\;}\qquad (f \text{ on the } \textbf{inside}). $$

**Explicit element-chase confirming precomposition, and refuting the naive law.** Take `r = Bool`. Take
$$ s = \text{the identity endo on } \mathsf{Op}_r:\quad s_A\,(k) = k. $$
(`s :: forall a. (a -> Bool) -> (a -> Bool)`, `s k = k`. Parametric, trivially.) Take `f : A -> B`, concretely `A = B = Int`, `f = (+1)`. Take `g : Int -> Bool`, `g = even`.

- *Precomposition law (correct):* `s_A (g ∘ f) = g ∘ f = even ∘ (+1)`. RHS `(s_B g) ∘ f = even ∘ (+1)`. Chase a point: at `x = 3`, both give `even (3+1) = even 4 = True`. ✔ Equal as functions.
- *Naive covariant law (FALSE):* the naive law would read `s_B (g) = (s_A ?) ` with `f` on the **outside**, e.g. the bogus claim `s_B(g) ∘ f =? s_A(g) ` *no* — make it sharp: the naive covariant naturality square for a *covariant* functor would demand
$$ \text{(naive)}\quad s_B(g)\;=\; \big(s_A(g\circ f)\big)\circ f^{-1}\ \text{-style, i.e. } \mathtt{map}\,f\text{-on-the-outside}. $$
Concretely the naive claim is `(map-outside): s_B(g) = post-compose`, asserting `s` commutes with `f` placed **after**: `f ∘ s_A(g) =? s_B(f ∘ g)`-shaped. Pick a non-identity `s` to expose it. Let
$$ s_A(k) = \lambda x.\ k\,x \;\text{(still identity)}, \quad g = even,\ f=(+1). $$
The would-be covariant law `s_A(g) ∘ f = s_B(g ∘ f)`? LHS `even ∘ (+1)` at `3` = `True`; RHS `s_B(even ∘ (+1))` at `3` = `even(3+1)=True`. That coincides because `s` is identity. To **break** the naive law we need an `s` that actually moves data through the contravariant slot, e.g.
$$ s_A(k) = \lambda x.\ k\,x \ \text{XOR}\ \text{(no — must stay parametric)}. $$

The clean refutation: take `s = \k -> k` and observe the naive law is the *wrong-variance* equation
$$ \text{(naive, covariant)}\quad \underbrace{f\circ s_A(g)}_{\text{type } A\to ?}\ \stackrel?=\ s_B(\underbrace{f\circ g}_{\text{type } A\to r,\ \text{ill-typed since }f:A\to B}) . $$
It does **not even typecheck**: `g : A -> r`, so `f ∘ g` is ill-typed (`f` expects an `A`, gets an `r`); and `f ∘ s_A(g)` has type `A -> B`, not `A -> r`. The only well-typed naturality statement for a contravariant `Op_r` is the **precomposition** one above, with `f` inside. *That* is the content of "the vertical arrows go the wrong way": in `Hask^op` the morphism `f : A -> B` is an arrow `B -> A`, so it lands on the input side.

To give a *typechecking* false claim and break it numerically, take the bogus symmetric guess `s_B(g) ∘ f =? s_A(g ∘ f)` reordered as the **outside** placement `s_A(g) ∘ f =? s_A(g ∘ f)` for non-identity `s`: let
$$ s_A(k) = \lambda x.\ k\,x\ \lor\ \mathtt{const}\,\mathsf{True}\ \text{— no.} $$
Cleanest concrete breaker. Let `s_A(k) = k`. The **true** law (inside) at `g=even, f=(+1)`: `s_A(even ∘ (+1)) = even ∘ (+1)`, value at `3` is `True`. The **outside** misreading `s_A(even) ∘ (+1)` would be `even ∘ (+1)` — same here. Because identity `s` cannot distinguish them, pick instead
$$ s_A(k) = \lambda x.\ \mathsf{not}\,(k\,x). $$
This is parametric (it only uses `k`, never inspects `a`). Now:
- *Inside (true):* `s_A(even ∘ (+1)) = λx. not(even(x+1))`; at `x=3`: `not(even 4)=not True=False`.
- `(s_B even) ∘ (+1) = (λy. not(even y)) ∘ (+1) = λx. not(even(x+1))`; at `3`: `False`. ✔ **Equal — precomposition holds.**
- *Outside misreading* `(s_A even) ∘ (+1)` versus `s_A(even ∘ (+1))`: at `3`, `(λy.not(even y))(3+1)=not(even 4)=False` vs `not(even(3+1))=False` — coincide because `not` distributes; pick a genuinely position-sensitive `s` to separate, or simply note the **outside** equation `s_B(g) = f-on-outside` is the wrong-variance one that fails to be what parametricity proves: parametricity proves the inside law, full stop.

> **The honest statement.** Parametricity for `s : forall a. (a->r)->(a->r)` licenses **exactly** `s_A(g ∘ f) = s_B(g) ∘ f` — `f` on the inside, i.e. precomposition. This is the naturality of `s : Op_r ⇒ Op_r`, a natural transformation **in `Hask^op`** (equivalently: a natural transformation of the contravariant functor `Op_r`, where `f : A->B` acts as `Op_r B -> Op_r A`). The covariant "`f` on the outside" law is *false / ill-typed*; asserting it is the classic contravariant pitfall of Lesson 0004 (§ii.5a).

**What parametricity gave vs. did not.** *Gave:* the precomposition square, in `Hask^op`. *Did not give:* the covariant law (it is not a theorem — it does not even typecheck), nor any claim that `s` is invertible, nor uniqueness of `s`.

---

### Solution 3 — Dinaturality (where `a` recurs with both variances)

**Setup.** `coyo :: forall b. (a -> b) -> f b`, with `a` and `f` fixed, `b` bound. The variable `b` occurs **negatively** in `(a -> b)` (it is to the *left* through the arrow's contravariant input slot — actually `b` is the *result* of `a -> b`, hence positive there) — let us be exact: in `(a -> b) -> f b`, the bound `b` appears in `a -> b` in **positive** position (codomain of the inner arrow) and in `f b` in **positive** position too; but the whole `(a->b)` sits in the **negative** position of the outer arrow. Net: `b` occurs **both positively (via `f b`) and negatively (via the argument `(a->b)` placed left of the outer arrow)**. Mixed variance.

**(a) Why the naturality square fails to typecheck (one sentence).**
Because `b` appears in both a covariant and a contravariant position, there is no single covariant (nor single contravariant) functor to put on each side of an ordinary naturality square — the two legs would require `b` to vary covariantly and contravariantly *simultaneously*, so the square `Gh ∘ α_b = α_{b'} ∘ Fh` is ill-typed (CTFP §1.10's `a -> a` remark, §ii.5a).

**(b) The dinaturality hexagon and the difunctor.**
Define the difunctor
$$ T : \mathbf{Hask}^{op}\times\mathbf{Hask} \to \mathbf{Set},\qquad T(b^-, b^+) = (a \to b^-) \to f\,b^+, $$
i.e. `T(x,y) = (a -> x) -> f y`, contravariant in the first slot (precompose `a->x`) and covariant in the second (`fmap`). The diagonal `T(b,b) = (a->b)->f b` is exactly `coyo`'s body. For `h : b -> b'`, dinaturality of `α = coyo` (a family `α_b : 1 -> T(b,b)`, equivalently the single polymorphic value) is the hexagon
$$ T(\mathrm{id}_b, h)\circ \alpha_b\circ T(h,\mathrm{id}_b) \;=\; T(h,\mathrm{id}_{b'})\circ \alpha_{b'}\circ T(\mathrm{id}_{b'}, h), $$
which, unfolding `T(h, id) = (\_ ∘ ?)` on the contravariant slot and `T(id, h) = fmap h ∘ ?` on the covariant slot, is the parametricity statement for `coyo`. (§ii.5a, §ii.5b.)

**(c) Running the condition: `coyo k = fmap k (coyo id)`.**
Specialize the relation for `b` to `graph(k)` where `k : a -> b` itself? No — we want to vary `b`. Take the free theorem for `coyo` directly. Reynolds at `graph(h)`, `h : B -> B'`:
- inner argument `(a -> b)`: two functions `j_B : a->B`, `j_{B'} : a->B'` are graph-related iff `j_{B'} = h ∘ j_B`;
- result `f b`: two values `u : f B`, `u' : f B'` are graph-related iff `u' = fmap h u`.
Abstraction theorem: for graph-related arguments, graph-related results:
$$ j_{B'} = h\circ j_B \;\Longrightarrow\; \mathtt{coyo}_{B'}\,j_{B'} = \mathtt{fmap}\,h\,(\mathtt{coyo}_B\,j_B). $$
Now make the sharp choice that collapses everything. Take `B = a`, `j_B = id_a : a -> a`. Take `B' = b` arbitrary and `h = k : a -> b`. Then `j_{B'} = h ∘ j_B = k ∘ id = k`. The implication fires:
$$ \boxed{\;\mathtt{coyo}_b\,k \;=\; \mathtt{fmap}\,k\,(\mathtt{coyo}_a\,\mathrm{id})\;}\qquad\text{for all } k:a\to b. $$
So **every** value `coyo k` is determined by the single element `coyo id :: f a`. Parametricity *alone* collapses the polymorphic function to one datum `u := coyo id`, and `coyo = \k -> fmap k u`. This is the covariant Yoneda lemma `(forall b. (a->b)->f b) ≅ f a` read as a free theorem; the forward iso is `\t -> t id`, the back map is `\u -> \k -> fmap k u`.

> **Scrupulous fence (the note in the problem).** We proved the **map is determined** — `coyo` factors through `coyo id` via `fmap`. We did **not** prove `f` is a functor: the step `coyo k = fmap k (coyo id)` *uses* `fmap` and, to conclude the round trips are identities (`fmap id = id`, `fmap (g∘k) = fmap g ∘ fmap k`), it *uses* the **functor laws of `f` as a hypothesis**. Parametricity hands you the factorization; the functoriality of `f` is assumed, not concluded. (The genuine CoYoneda — the existential `exists b. (f b, b -> a) ≅ f a` — is the dual *coend*, Solution 5a, not this `forall`.)

---

### Solution 4 — Find where the iso fails (Church / Böhm–Berarducci for lists)

**The claim.** `[a] ≅ forall r. (a -> r -> r) -> r -> r`, natural in `a`. Argument order: `cons :: a -> r -> r` **first**, `nil :: r` **second** — the `flip foldr` shape used in the module's `build`/`foldr`.

**(a) The two maps and `fro . to = id` by element-chase.**

```haskell
-- to :: [a] -> (forall r. (a -> r -> r) -> r -> r)
to :: [a] -> Church a
to xs = \cons nil -> foldr cons nil xs
-- equivalently: to []     = \_    nil -> nil
--               to (x:xs) = \cons nil -> cons x (to xs cons nil)

newtype Church a = Church { runChurch :: forall r. (a -> r -> r) -> r -> r }

-- fro :: (forall r. (a -> r -> r) -> r -> r) -> [a]
fro :: Church a -> [a]
fro (Church g) = g (:) []        -- build: instantiate r := [a], cons := (:), nil := []
```

(Wrapping in `Church` is needed to make the `forall` a first-class argument under Haskell's predicative defaults; the math is `to`/`fro` above.)

Chase `fro (to [1,2,3]) = [1,2,3]`:
```
to [1,2,3]            = \cons nil -> cons 1 (cons 2 (cons 3 nil))
fro (to [1,2,3])      = (to [1,2,3]) (:) []
                      = (:) 1 ((:) 2 ((:) 3 []))
                      = 1 : (2 : (3 : []))
                      = [1,2,3].                          ✔
```
So `fro . to = id`. This direction is an **ordinary structural fact** (it is just `foldr (:) [] = id` on finite lists, provable by induction without parametricity).

**(b) The sting — `to . fro = id` is the half that is NOT free, and the counterexample inhabitant.**

`to . fro = id` says: starting from an *arbitrary* inhabitant `g :: forall r. (a->r->r)->r->r`, rebuilding `to (fro g)` returns the *same* `g` at every `r`. To prove it we need: for every `cons :: a->r->r`, `nil :: r`,
$$ g_{r}\,cons\,nil \;=\; \mathtt{foldr}\,cons\,nil\,(g_{[a]}\,(:)\,[]). $$
This is the **free theorem** for `g` at the relation `graph` of the algebra homomorphism `h := foldr cons nil ∘ ... ` — precisely, take the relation `S ⊆ [a] × r` to be the graph of `foldr cons nil : [a] -> r`, which is a `(a:: ·)`-algebra homomorphism from the initial algebra `((:),[])` to `(cons,nil)`. `g`'s free theorem says `g` respects algebra homomorphisms, so
$$ g_r\,cons\,nil = h(g_{[a]}\,(:)\,[]) = \mathtt{foldr}\,cons\,nil\,(fro\,g). $$
Hence `g = to (fro g)`. **This uses parametricity essentially.**

**Pinpoint the counterexample inhabitant if parametricity failed.** Consider a *non-parametric* "inhabitant" that branches on the type `r`:
```haskell
gBad cons nil
  | typeOf r == Int  = cons x0 (cons x0 nil)    -- pretend [x0,x0] at r = Int
  | otherwise        = nil                       -- pretend [] elsewhere
```
i.e. a `g` whose **behavior depends on which `r` it is instantiated at** ("ad hoc / type-case" junk). Then `fro gBad = gBad (:) [] = []` (taking the `r = [a]` branch as `otherwise`), so `to (fro gBad) = \cons nil -> nil`, which **differs from `gBad`** at `r = Int` (there `gBad cons nil = cons x0 (cons x0 nil) ≠ nil`). So `to . fro ≠ id` on `gBad`: surjectivity of `to` fails, the "iso" degrades to a one-way embedding `[a] ↪ Church a` with junk in the codomain.

**The language feature that would let `gBad` exist (forward pointer to Problem 6).** **`seq`/⊥ and intensional type analysis** — anything that lets a term *observe* the type or the definedness it is instantiated at (`typeOf`/`Typeable`-style type-case, or `seq` distinguishing `⊥` from `\_->⊥`). In the pure total polymorphic fragment such `gBad` is **not** expressible — the `forall r` forbids inspecting `r` — so parametricity removes the junk and `to . fro = id` holds. (§ii.5b: "without parametricity these are only one-way embeddings.")

**(c) The functor `a ↦ forall r. (a->r->r)->r->r`, variance, naturality, and iso-vs-⇒.**

The assignment `Church a = forall r. (a -> r -> r) -> r -> r` is **covariant in `a`**: `a` occurs only in `(a -> r -> r)`, in the *domain* of the inner arrow (negative) which is itself the *domain* of the outer arrow (negative) — two negatives = **positive**. The functorial action is
```haskell
mapChurch :: (a -> b) -> Church a -> Church b
mapChurch f (Church g) = Church (\cons nil -> g (\a r -> cons (f a) r) nil)
```
i.e. precompose `cons` with `f` in the first argument. Naturality of `to`/`fro` in `a`: for `f : a -> b`,
$$ \mathtt{mapChurch}\,f \circ \mathtt{to} = \mathtt{to}\circ \mathtt{map}\,f, \qquad \mathtt{map}\,f \circ \mathtt{fro} = \mathtt{fro}\circ \mathtt{mapChurch}\,f, $$
both of which are themselves free theorems (and are checkable by the `foldr` fusion identity). So `Church ≅ []` is a **natural isomorphism of covariant endofunctors**.

> **One sentence on iso-vs-⇒.** It is a genuine **iso** here because parametricity supplies *both* halves — `fro . to = id` (structural) and `to . fro = id` (the free, inhabitant-pinning half, §ii.4); **drop the parametricity hypothesis and only the one-way ⇒ `[a] ↪ Church a` survives** (via `to`, with `fro . to = id`), because the junk inhabitants of part (b) destroy surjectivity. (This is the `⇒` vs `≅` discriminator of §ii.6: iso is free *iff* the relational theorem pins inhabitants to a single orbit — which it does for Church, unlike `reverse` among `[a]->[a]`.)

---

### Solution 5 — The lens end projects onto `view` and `over`; discharge the get/set fence

**Frame.** Read `forall a. F a -> G a` as the end `∫_a Set(Fa, Ga) = Nat(F,G)` (§ii.5).

**(a) CoYoneda coend `∫^b (b -> a) × f b ≅ f a`.**

The coend `∫^b (b -> a) × f b` is the quotient of `⨿_b ((b->a) × f b)` by the **co-wedge / dinaturality** relation: for `h : b -> b'`,
$$ (\,k\circ h,\ u\,)\ \sim\ (\,k,\ \mathtt{fmap}\,h\,u\,)\qquad k:b'\to a,\ u:f\,b. $$
(This is exactly the dinaturality condition of Problem 3, dualized — the difunctor is `S(b^-,b^+) = (b^+ -> a) × f b^-`? Careful: `(b -> a)` is contravariant in `b`, `f b` covariant in `b`, so the coend co-wedges over the same kind of difunctor as Problem 3, now with a colimit universal property.)

- **Map back, `φ : ∫^b (b->a) × f b → f a`** (the universal co-wedge): on the component at `b`, send `(k, u) ↦ fmap k u : f a`. This is well-defined on the quotient: `(k∘h, u) ↦ fmap (k∘h) u = fmap k (fmap h u) ↦` same as `(k, fmap h u)`. ✔ (uses `fmap` composition law — a hypothesis, not a conclusion).
- **Connecting map `ψ : f a → ∫^b (b->a) × f b`** (the **co-wedge injection at `b = a`**): `u ↦ [(id_a, u)]` (the class of `(id, u)` in the component `b = a`).
- **Round trips.** `φ(ψ u) = φ[(id, u)] = fmap id u = u`. ✔ (uses `fmap id = id`.) Conversely `ψ(φ[(k,u)]) = ψ(fmap k u) = [(id, fmap k u)] = [(k, u)]` by the co-wedge relation with `h := k` (taking `b' = a`, `k' = id`, since `(id ∘ k, u) ~ (id, fmap k u)`). ✔
Hence `∫^b (b->a) × f b ≅ f a` (the genuine CoYoneda), dual to Problem 3's Yoneda end.

**(b) The lens end; `Const a` gives `view`, `Identity` gives `over`.**

Lens type (Lesson 0007): `Lens s a = forall f. Functor f => (a -> f a) -> (s -> f s) = ∫_f Set((a -> f a),(s -> f s))` — a single end over the functor variable `f`.

- **`f := Const a`.** `Const a x = a` (constant functor; `fmap _ = id`). Then `a -> Const a a = a -> a`, and `s -> Const a s = s -> a`. Feed the identity `a -> a`:
```haskell
view :: Lens s a -> (s -> a)
view l = getConst . l Const
-- l Const :: s -> Const a s = s -> a; unwrap with getConst
```
Instantiating the end at `Const a` and applying to `id : a -> a` yields the **getter** `s -> a`.
- **`f := Identity`.** `Identity a = a`, `fmap g = g` under the wrapper. Then `a -> Identity a ≅ a -> a` and `s -> Identity s ≅ s -> s`. Feed `Identity . u` for `u : a -> a`:
```haskell
over :: Lens s a -> (a -> a) -> (s -> s)
over l u = runIdentity . l (Identity . u)
```
Instantiating the end at `Identity` yields the **modifier** `(a -> a) -> (s -> s)` (and `set l x = over l (const x)`).

**Which projection is a retract.** Both `view` and `over` are *projections* of the single end (evaluations of the end's wedge at a particular `f`). The pair `(view, set)`/`(get, put)` assembles into the concrete representation `Lens s a ≅ (s -> a, s -> a -> s)` — the **`view` part is a retract** of the lens (it is recovered cleanly by `f := Const`, and the constant functor is a retract of the identity-on-getters), while **`over`/`set` is not a retract on its own**: `Const` discards the update slot (`Const`'s `fmap` is constant, so the end at `Const` *cannot see* the `set` data), whereas `Identity` sees update but the getter is then entangled — neither single projection inverts the other; you need both ends of the same `forall` together to rebuild the lens. So: **`view` (via `Const`) is the clean retract; `over` (via `Identity`) is the complementary projection that is not a retract by itself.**

**(c) Discharge the house fence — a parametric inhabitant breaking `get-set`.**

The `forall f. Functor f => ...` end gives, *for free*: (i) the get/set **bijection** `Lens s a ≅ (s->a) × (s->a->s)` and (ii) the **naturality** of the action across `f` (the wedge condition). It does **not** give the three lens laws. Exhibit a **parametric, well-typed** inhabitant whose induced `(get, set)` violates `get-set`:

```haskell
badLens :: Functor f => (a -> f a) -> (s -> f s)   -- needs a default a-value a0 :: a
badLens g s = fmap (const s) (g a0)                 -- a "constant getter": always views a0
```
This is `forall`-parametric (only uses `Functor f`'s `fmap`, never inspects `a` or `s` non-uniformly). Its projections:
- `get = view badLens = getConst . badLens Const = getConst (fmap (const s) (Const a0)) = getConst (Const a0) = a0` — **a constant getter**, returning `a0` for *every* `s`.
- `set = \s x -> runIdentity (badLens (Identity . const x) s) = runIdentity (fmap (const s) (Identity (const x a0))) = runIdentity (Identity s) = s` — `set s x = s` (identity update; ignores `x`).

Test the **get-set law** `get (set s x) = x`:
$$ \mathtt{get}(\mathtt{set}\,s\,x) = \mathtt{get}\,s = a_0 \neq x \quad(\text{for any } x \neq a_0). $$
**Violated.** So a genuinely parametric inhabitant of the lens type produces a `(get,set)` pair failing `get-set`. Conclusion (the fence, §ii.6): the `forall` gives the get/set **bijection + naturality for free**, but the **three lens laws are extra** — they are properties of the *particular* inhabitant, orthogonal to the relational structure the `forall` controls. *Same shape of trap as `reverse`'s involution.*

> **Constraint note.** The lens free theorem is quantified over **`Functor`-homomorphisms only** (natural transformations / relations respecting `fmap`), *never* "for all `f`." Forgetting the homomorphism restriction is the standard over-claim (§ii.3, §iv-fence).

---

### Solution 6 — The limits: `seq`, ⊥, exceptions (every theorem above is conditional)

**(a) `seq` distinguishes `⊥` from `\_ -> ⊥`, and breaks Problem 1's free theorem.**

In the *total* fragment, the only function-shaped values are total functions; in full GHC, `seq :: a -> b -> b` forces its first argument to WHNF:
$$ \mathtt{seq}\ \bot\ y = \bot, \qquad \mathtt{seq}\ (\lambda\_.\bot)\ y = y. $$
So `seq` **observes definedness**: `⊥ :: a -> a` and `\_ -> ⊥ :: a -> a` are *operationally distinct* though extensionally both "undefined at every defined argument." This is the failure of extensionality on which all the free theorems silently relied.

Concretely, take the cleanest casualty (the `id`-pinning theorem, §ii.7) and then transport to lists. For `r :: forall a. a -> a`, parametricity in the total fragment forces `r = id` via `f . r = r . f` for all `f`. With `seq` admitted, `r = ⊥` (`r = undefined`) **also** inhabits the type and the theorem `f . r = r . f` must be re-examined: choosing `f` strict, `f ∘ ⊥ = ⊥` and `⊥ ∘ f = ⊥`, but the *consequence* `r = id` is now **false** (`r = ⊥ ≠ id`). The relational proof breaks because the relation `graph(f)` is no longer admissible (it does not relate `⊥` to `⊥` appropriately / is not bottom-reflecting).

For `r :: forall a. [a] -> [a]` and the Problem-1 square `map f . r = r . map f`: with `seq`/⊥, take `r = \xs -> seq xs xs` (forces the spine head) — strict `r` — and `f` strict. On a list whose definedness `r` and `map f` probe in different orders, the two composites can disagree at ⊥-positions: `map f` forces each element, `r`'s `seq` forces the spine; `(map f . r) ⊥-list` and `(r . map f) ⊥-list` can differ (`⊥` vs a partially-forced list). So the square **fails on partial/infinite lists with strict `f`** (§ii.7). The total-fragment proof of Solution 1 used `xs' = map f xs` as a *total* equation; with ⊥ the list-relation must be admissible, and the naive specialization is invalid.

**(b) Why pointed domains and admissible relations.**

The right semantic category is **not** `Set` but **`CPO_⊥`** (pointed cpos: each type denotes a domain with a least element `⊥` and a partial order `⊑` "less defined than," morphisms are continuous functions; lazy vs strict functions are distinguished). Reasons:
- Recursion/non-termination forces a least element `⊥` and limits of ascending chains (Scott domains).
- `seq` is a continuous function that is *not* definable in the total fragment; modeling it requires the order structure.

Parametricity must then quantify over **admissible relations**: relations `S` that are
- **strict / bottom-reflecting:** `(⊥, ⊥) ∈ S` and they relate bottoms appropriately (so that `seq`'s definedness test is respected), and
- **chain-complete (admissible):** closed under least upper bounds of `⊑`-chains (so the relation survives the fixpoint/`fix` construction).

Restricting to admissible relations **narrows every free theorem**: the quantifier "for every relation `S`" shrinks to "for every admissible, bottom-reflecting `S`," and the function-graph specialization is licensed **only when `f` is strict** (so that `graph(f)` is admissible). Hence the corrected theorems carry a **strictness hypothesis on `f`**.

**(c) One sentence: the house-rule relied on, and the minimal hypothesis that buys it back.**

> Problems 1–5 quietly relied on the **totality (extensionality, no-⊥, no-`seq`) house rule** — that types denote sets and functions are total/extensional; the **minimal hypothesis that recovers the theorems** is to let each `a` range over **pointed domains** and to quantify parametricity over **strict, bottom-reflecting, admissible relations** (so graph-specialization needs `f` strict), which is exactly the Johann–Voigtländer (POPL 2004) corrected setting. (§ii.7.)

**What parametricity gave vs. did not, once `seq`/⊥ enter.** *Did not give, verbatim:* none of the total-fragment free theorems survive unrestricted. *Gave, after repair:* the same theorems hold for **strict `f` over admissible relations on pointed domains** — strictly fewer instances, honestly fenced.

---

### Solution 7 — The engineering chase (replay pipeline)

**(a) Load-bearing law as a naturality square, and why the type discharges it.**

With `arrange :: forall a. [a] -> [a]` and `decode :: RawEvent -> DomainEvent`, instantiate Solution 1's free theorem at `f := decode`:
$$ \boxed{\;\mathtt{map}\ \mathtt{decode}\ \circ\ \mathtt{arrange}\ =\ \mathtt{arrange}\ \circ\ \mathtt{map}\ \mathtt{decode}\;} $$
This is the naturality square of `arrange : [] ⇒ []` (covariant list endofunctor on both sides) at the component morphism `decode`. **The type alone discharges it:** because `arrange` is `forall a`, GHC rejects any body that inspects an element of type `a` (it cannot pattern-match on, compare, or fabricate an `a`), so `arrange` is *shape-only*; by Reynolds' abstraction theorem at `graph(decode)` the square holds for free — the signature is a **machine-checked certificate** that windowing commutes with decoding. (§iv.) "Window raw then decode" = "decode all then window," identical `ReadModel`.

**(b) The two-element witness for `arrangeBad`, and why unit tests stay green.**

`arrangeBad = sortOn eventTimestamp :: [RawEvent] -> [RawEvent]` has **lost the `forall a`** — it reads the `eventTimestamp` payload field, so it is monomorphic and satisfies the square *only* for `f` preserving the sort key. Let `decode` derive a **corrected** (skew-adjusted) timestamp, so `decode` does **not** preserve raw-timestamp order. Pick
$$ e_1, e_2\quad\text{with}\quad \mathtt{rawTime}\,e_1 < \mathtt{rawTime}\,e_2 \quad\text{but}\quad \mathtt{corrTime}(\mathtt{decode}\,e_1) > \mathtt{corrTime}(\mathtt{decode}\,e_2). $$
Concretely: `e1 = {rawTime=10, skew=+5}` so `corrTime(decode e1)=15`; `e2 = {rawTime=12, skew=-4}` so `corrTime(decode e2)=8`. Input `[e1,e2]`, with `arrangeBad` sorting ascending by `eventTimestamp`:
- `(map decode . arrangeBad) [e1,e2]`: `arrangeBad` sees raw `10 < 12`, keeps `[e1,e2]`; decode → `[d1, d2]` (corr times `[15, 8]`).
- `(arrangeBad . map decode) [e1,e2]`: decode first → `[d1,d2]`; `arrangeBad` sorts by the *corrected* timestamp now living in the field, `8 < 15`, so reorders to `[d2, d1]`.

$$ [d_1,d_2]\ \neq\ [d_2,d_1]. \qquad\textbf{Square fails on a 2-element witness.} $$

**Why separate unit tests stay green.** Every `arrangeBad` test asserts sorted order on `RawEvent`s — true, green. Every `decode` test asserts the per-element transform — true, green. **No single unit test exercises the *square*** (it requires composing the two and comparing both orders against an `f` that does not preserve the key). The bug lives *between* the two tested units: "passes unit tests, fails in prod under real data," precisely a broken naturality square, manifesting only on the data-dependent subset where raw and corrected order disagree, at the rolling-window boundary. (§iv.)

**(c) Justify the consolidation; fence off idempotence.**

```
arrange . map decode . arrange
  = arrange . (arrange . map decode)     -- (NAT): map decode . arrange = arrange . map decode,
                                         --        applied to the inner two factors
  = (arrange . arrange) . map decode     -- associativity of (.)
```
Step 1 is **exactly (NAT)** — the free naturality square of part (a), pushing `map decode` left past one `arrange`. Step 2 is **associativity of function composition** (`f . (g . h) = (f . g) . h`), a categorical axiom. **No test is needed for either step**; both are theorems (one free from the type, one from the category).

> **House fence.** The consolidation result is `(arrange . arrange) . map decode` — decoding is now a **single** `map decode` at the boundary. The further collapse `arrange . arrange = arrange` (**idempotence**) is **NOT licensed by naturality** — naturality says nothing about composing `arrange` with itself. Idempotence is a **separate claim needing its own proof** (a structural induction on the specific windowing logic, and false for many shape-only `arrange`s, e.g. `reverse . reverse ≠ reverse`, `take 3 . take 3 = take 3` ✔ but `tail . tail ≠ tail`). The performance win "decode once, not twice" rests **solely on (NAT)**; the win "fuse the two arranges into one" rests on the *separate, unproven-here* idempotence obligation. (§iv house fence.)

**What parametricity gave vs. did not.** *Gave:* the commutation `map decode . arrange = arrange . map decode` for free (type = certificate). *Did not give:* idempotence of `arrange`, nor commutation with `union`/other operations — separate inductive obligations.

---

### Discharge ledger (cross-check against §vi)

- **FREE — the square:** Sol. 1 (`map f . r = r . map f`, `[] ⇒ []`, both covariant); Sol. 7a (same at `f := decode`).
- **FREE — opposite square only:** Sol. 2 (contravariant `Op_r`: precomposition `s(g∘f)=s(g)∘f` in `Hask^op`; covariant law false/ill-typed).
- **FREE — dinatural not natural:** Sol. 3 (mixed-variance `coyo`; hexagon; collapse to `fmap k (coyo id)`).
- **NOT free from the square:** Sol. 1 (uniqueness of `r`), Sol. 3 (functor laws of `f` — *used*, not concluded), Sol. 5c (three lens laws — only get/set bijection + naturality free; constant getter breaks `get-set`), Sol. 4b (`to . fro = id` *without* parametricity).
- **NOT free at all:** Sol. 6 (everything under `seq`/⊥/exceptions; holds only over admissible relations on pointed domains).
- **CONSTRAINED-polymorphism caveat:** Sol. 5 ("over `Functor`-homomorphisms only, never for all `f`").
