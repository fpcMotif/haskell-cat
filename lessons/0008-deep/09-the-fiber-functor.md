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
              Fib(φ) = (-∘φ)
   Fib(B) ─────────────────────▶ Fib(A)
     │                              │
 η^σ_B = (σ∘-)                  η^σ_A = (σ∘-)
     ▼                              ▼
   Fib(B) ─────────────────────▶ Fib(A)
              Fib(φ) = (-∘φ)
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
--   Fib = Hom_{k-alg}(-, k̄) : FÉt_k^op -> FinSet         -- CONTRAVARIANT in the algebra
--   σ ∈ Gal acts by POST-composition in the k̄ slot       (the SEPARATE covariant functoriality)
--
--   η^σ : Fib ⇒ Fib,  η^σ_A(x) = σ ∘ x.
--   Naturality square  ≡  associativity of (∘).
module FiberFunctor where

import Test.QuickCheck

-- ---------------------------------------------------------------------------
-- k̄ stand-in:  GF(4) = GF(2)[t]/(t²+t+1), elements {0,1,w,w²} encoded as 0..3.
-- ---------------------------------------------------------------------------
newtype GF4 = GF4 Int deriving (Eq, Ord)

instance Show GF4 where show (GF4 n) = ["0","1","w","w2"] !! (n `mod` 4)
instance Arbitrary GF4 where arbitrary = GF4 <$> elements [0,1,2,3]

-- Frobenius φ(x) = x²  is THE nontrivial element of Gal(GF4/GF2).
-- On {0,1,w,w²}:  0↦0, 1↦1, w↦w², w²↦w.
frob :: GF4 -> GF4
frob (GF4 0) = GF4 0
frob (GF4 1) = GF4 1
frob (GF4 2) = GF4 3      -- w  ↦ w²
frob (GF4 3) = GF4 2      -- w² ↦ w
frob (GF4 _) = error "GF4 out of range"

-- The Galois group  G = Gal(GF4/GF2) = { Id, Frob },  C2.
data Gal = Id | Frob deriving (Eq, Show, Enum, Bounded)

runGal :: Gal -> (GF4 -> GF4)            -- σ as an actual field automorphism k̄ → k̄
runGal Id   = id
runGal Frob = frob

instance Arbitrary Gal where arbitrary = elements [Id, Frob]

-- Frobenius² = id on a degree-2 extension; σ ↦ act σ is a group hom (NOT free; proven by this eqn).
compose :: Gal -> Gal -> Gal
compose Id   t    = t
compose s    Id   = s
compose Frob Frob = Id

-- ---------------------------------------------------------------------------
-- Fib(A) = Hom_{k-alg}(A, k̄), modelled as the contravariant reader  a -> GF4.
-- ---------------------------------------------------------------------------
newtype Fib a = Fib { runFib :: a -> GF4 }

-- Contravariant functoriality in the algebra slot:  φ : A → B  ⇒  Fib(φ) : Fib B → Fib A.
-- This is PREcomposition (a pullback of points) — the naturality VERTICAL leg.
contramapFib :: (a -> b) -> Fib b -> Fib a
contramapFib phi (Fib y) = Fib (y . phi)

-- The natural transformation Fib ⇒ Fib induced by σ ∈ Gal:  η^σ_A(x) = σ ∘ x.
-- Polymorphic in the algebra `a` ⇒ a single natural family (RankNTypes).
type GalNT = forall a. Fib a -> Fib a        -- ∀a. (a -> GF4) -> (a -> GF4)

act :: Gal -> GalNT
act s (Fib x) = Fib (runGal s . x)           -- POST-composition in the k̄ slot

-- (Covariant) YONEDA collapse (Yukita §7.5): a natural family on a representable
-- IS its value at id.  ∀a. (a -> GF4) -> f a  ≅  f GF4  via  (\t -> t id).
-- NB: this is the *covariant* Yoneda lemma, NOT CoYoneda (CoYoneda is the coend
--   form  ∃b. (b -> a, f b) ≅ f a).  The arithmetic (t id) is the same either way.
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
-- As an EQUATION.  For all  φ : A → B  and  y : Fib B:
--      act s (contramapFib φ y)  ==  contramapFib φ (act s y)
--   LHS = Fib (σ . (y . φ))      RHS = Fib ((σ . y) . φ)
--   equal by ASSOCIATIVITY of (.)  — the naturality square IS associativity. (square ONLY)
--
-- As a QuickCheck PROPERTY, probed across a RANDOM migration edge φ (NOT one algebra
-- in isolation — naturality is a statement RELATING two algebras through φ).
-- We instantiate the migration edge at A = B = Bool so only `Fun Bool Bool` and
-- `Fun Bool GF4` need be generable (GF4 has Arbitrary but no Function/CoArbitrary
-- instance, so `Fun GF4 _` would NOT be generable — keep all probed φ on Bool):
-- ===========================================================================
prop_naturality :: Gal -> Fun Bool Bool -> Fun Bool GF4 -> Bool -> Bool
prop_naturality s (Fn phi) (Fn y) a =
  runFib (act s (contramapFib phi (Fib y))) a
    == runFib (contramapFib phi (act s (Fib y))) a
  -- both sides reduce to  runGal s (y (phi a)).

-- σ ↦ act σ is a GROUP HOMOMORPHISM (NOT free from the forall — proven by the equation).
prop_homomorphism :: Gal -> Gal -> GF4 -> Bool
prop_homomorphism s t v =
  runFib (act (compose s t) (Fib (\() -> v))) ()
    == runFib (act s (act t (Fib (\() -> v)))) ()
  -- (στ)_A(x) = σ_A(τ_A(x)) at A = (), x = const v.

-- INJECTIVITY G ↪ Aut(Fib): probe the natural family at A = GF4 with x = id : Fib(k̄).
-- This reads off σ itself POINTWISE (compare GF4 values, never functions — there is no
-- `Eq (GF4 -> GF4)`).  Genuine faithfulness = distinct σ give distinct action, tested at a
-- separating generator w = GF4 2 (frob w = w² ≠ w):  the recovered map agrees with runGal s,
-- and Id vs Frob are distinguished there.  (Needs the WHOLE family, not one component — Prob 2.)
prop_faithful :: Gal -> GF4 -> Bool
prop_faithful s v =
  runFib (act s (Fib id)) v == runGal s v     -- recovered action = σ, evaluated at v

prop_faithful_separates :: Bool                -- distinct σ ⇒ distinct action (at generator w)
prop_faithful_separates =
  runFib (act Id (Fib id)) (GF4 2) /= runFib (act Frob (Fib id)) (GF4 2)

-- YONEDA round-trip: act σ recovered from its image under fromNT. Recovery via the
-- naturality square is the parametricity-FREE half; that the recovered GF4->GF4 is a FIELD
-- AUTOMORPHISM (= runGal σ) is the separately-true fact.  fromNT unwraps the newtype, so
-- `fromNT (act s)` type-checks (act s :: forall a. Fib a -> Fib a).
prop_yoneda_roundtrip :: Gal -> GF4 -> Bool
prop_yoneda_roundtrip s v = fromNT (act s) v == runGal s v

-- WHAT IS NOT FREE, made undeniable: a type-correct, perfectly NATURAL endo that is NOT
-- Galois — fromNT of an arbitrary natural endo yields some GF4->GF4 that need be neither a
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

data Kbar                                          -- the universal store (k̄)

newtype Fib a = Fib { runFib :: a -> Kbar }        -- a binding A -> k̄; only pre/post-compose

pull :: (a -> b) -> Fib b -> Fib a                 -- Fib(φ): PREcomposition (structural reindex)
pull phi (Fib x) = Fib (x . phi)

newtype Epoch = Epoch { runEpoch :: Kbar -> Kbar } -- σ : k̄ -> k̄ : ONE global endo

rotate :: Epoch -> Fib a -> Fib a                  -- ρ(σ)_a: POSTcomposition
rotate (Epoch s) (Fib x) = Fib (s . x)             -- σ · x = σ ∘ x

-- Naturality square, FREE from parametricity in `a`  (rotate s . pull phi = pull phi . rotate s):
--   rotate s (pull phi (Fib x)) = Fib (s . (x . phi))
--   pull phi (rotate s (Fib x)) = Fib ((s . x) . phi)      -- equal by associativity of (.)
-- HONESTY (House Rule 3): the free theorem gives ONLY this square. It does NOT give that
-- Epoch composition is respected as a law (separate assoc proof), NOR surjectivity/rigidity
-- (Aut(Fib) ≅ Gal) — that is the Galois theorem the type ASSUMES by storing a single Epoch.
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
