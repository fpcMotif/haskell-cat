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
   M ─────────► 𝔤*                  =  co-move the measurement"
   │            │
 Φ_g          Ad*_g                 μ ∘ Φ_g  =  Ad*_g ∘ μ     (∀ g ∈ G)
   ▼            ▼
   M ─────────► 𝔤*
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
Ad*_g := (Ad_{g⁻¹})* ,        Ad*_{gh} = Ad*_g Ad*_h .
```

That single `g⁻¹` — the self-duality iso of **B**`G` from §0 — is what converts the transpose's reversed variance back into a genuine covariant functor.

> **Variance #2.** Drop the inverse and `g ↦ (Ad_g)*` is an **anti**-homomorphism: it is a functor on **B**`G^op`, *not* on **B**`G`. The naturality square below would then be off by a transpose. This is a real, common bug, not a pedantry. We will turn it into Problem 2 and make it executable in the module's comments.

### §2. The moment map is a natural transformation μ : F ⇒ G_func

A **moment map** is a smooth `μ : M → 𝔤*`. As data over **B**`G` it has one component `μ_★ = μ`, and the *only* naturality square is the one indexed by the morphisms `g`:

```
        μ                                    μ ∘ Φ_g = Ad*_g ∘ μ
   M ─────────► 𝔤*                            (∀ g ∈ G)
   │            │
 Φ_g          Ad*_g
   ▼            ▼
   M ─────────► 𝔤*
        μ
```

**This equation is *equivariance*, and equivariance is *literally* the naturality condition.** Nothing more is asserted.

**General proof of naturality — no element selected.** A natural transformation `μ : F ⇒ G_func` between functors out of **B**`G` is, by definition, a single arrow `μ : F(★) → G_func(★)` such that for *every* morphism `g`, `G_func(g) ∘ μ = μ ∘ F(g)`. Substituting the functor values gives `Ad*_g ∘ μ = μ ∘ Φ_g` for all `g`. Conversely any equivariant `μ` supplies such an arrow. Therefore, as an *equality of two families of functions*,

```
{ equivariant moment maps M → 𝔤* }  =  Nat(F, G_func).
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
> {μ_ξ, μ_η} = μ_{[ξ,η]}        ∀ ξ, η ∈ 𝔤,
> ```
> i.e. `μ̂ : (𝔤, [·,·]) → (C^∞(M), {·,·})` is a **homomorphism of Lie algebras**. This is the bracket-level avatar of the naturality square — *still just equivariance*, now linearised. It is **not** a free theorem: `forall` is blind to the Lie bracket, and the identity needs the *symplectic form* (to form `{·,·}`), not merely the action.
>
> **(N2) Conservation — a SEPARATE hypothesis.** Let `H ∈ C^∞(M)` be a Hamiltonian. Its flow conserves `μ_ξ` iff `(d/dt)μ_ξ = {μ_ξ, H} = 0`. If `H` is **`G`-invariant** (`H ∘ Φ_g = H`, equivalently `{H, μ_ξ} = 0` ∀`ξ`, equivalently `X_ξ H = 0`), then *every* component `μ_ξ` is conserved. **Invariance of the dynamics ⇒ conservation of the moment map.** That is Noether.

**The punchline this room exists to protect.** Naturality of `μ` (= equivariance, = N1) is a statement about the *symmetry functor alone*; it does **not** mention `H`. Conservation (N2) is an *extra* fact, contingent on a `G`-invariant `H`. You can have a perfectly equivariant `μ` and a non-invariant `H` under which **nothing** is conserved (Problem 3 builds exactly this: gravity `V(x) = x₃` on `T*ℝ³`, where `L₃` survives but `L₁` does not). **The arrow `μ` exists structurally; conservation is what the physics adds.** The naturality square is free *as a definition*; `{H, μ_ξ} = 0` is a theorem requiring the invariance hypothesis. Never conflate them.

### §4. Worked physical instance: angular momentum, and why it is a *pseudovector*

Take `M = T*ℝ³` with `(q, p)`, `ω = Σ dqⁱ ∧ dpᵢ`, and `G = SO(3)` acting by `Φ_R(q, p) = (Rq, Rp)`. Identify `𝔰𝔬(3) ≅ ℝ³` via `ξ ↦ ξ̂` (`ξ̂ v = ξ × v`), and `𝔰𝔬(3)* ≅ ℝ³` by the Killing form. The moment map is

```
μ(q, p) = q × p = L  (angular momentum),    μ_ξ = ξ · (q × p).
```

Equivariance reads `μ(Rq, Rp) = Ad*_R μ(q, p)`. For `SO(3)`, under these identifications `Ad*_R` becomes plain rotation `R` (because `R⁻ᵀ = R` for orthogonal `R`), so the claim is `(Rq) × (Rp) = R(q × p)`.

**Pseudovector / SO(3)-not-O(3).** The cross product obeys, for any `A ∈ O(3)`,

```
(Aq) × (Ap) = (det A) · A(q × p).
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
   ≡  fuse . map angularMomentum . map (rotateState R)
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
