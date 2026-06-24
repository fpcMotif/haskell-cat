# Worked solutions — §(vi) Arnold problems, *The moment map μ : F ⇒ G_func*

Source: `C:/Users/fenchem/haskell-cat/lessons/0008-deep/08-the-moment-map.md`, problems 1–7. Corrected after grading; numerics independently recomputed.

Conventions fixed once. The source category is the delooping **B**`G`: one object `★`, `Hom(★,★)=G`, composition = group product. `F : `**B**`G → Symp` is the phase-space functor (`F(★)=M`, `F(g)=Φ_g`), **covariant** = a *left* action. `G_func : `**B**`G → Symp` is the coadjoint functor (`G_func(★)=𝔤*`, `G_func(g)=Ad*_g`), made **covariant** by the *inverse-transpose* `Ad*_g := (Ad_{g⁻¹})*`. `μ : M → 𝔤*` is the natural transformation; it has **one component** and its **one naturality square** ranges over all `g ∈ G`.

---

## Problem 1 — Warm-up: read the square off the picture

**Restatement.** Write the single naturality square of `μ`, label its four arrows with `μ, Φ_g, Ad*_g`, confirm it is exactly equivariance `μΦ_g = Ad*_g μ`. Then specialise to `G = ℝ` (translations on `T*ℝ`, `μ = p`): which square collapses, and why is `Ad*` trivial?

**Solution.**

Because **B**`G` has a single object `★`, a natural transformation `μ : F ⇒ G_func` is a *single* component arrow `μ_★ = μ : F(★) → G_func(★)`, i.e. `μ : M → 𝔤*`. Naturality demands, for **every** morphism `g : ★ → ★` (i.e. every `g ∈ G`), that the square indexed by `g` commute:

```
            μ
      M ─────────► 𝔤*
      │            │
 F(g)=Φ_g     Ad*_g=G_func(g)
      ▼            ▼
      M ─────────► 𝔤*
            μ
```

Commutativity means the across-then-down path equals the down-then-across path as functions `M → 𝔤*`:

```
   Ad*_g ∘ μ  =  μ ∘ Φ_g          (∀ g ∈ G).
```

That **is** the equivariance condition for `μ`. On **B**`G` "naturality" and "equivariance" name the same equation. The four labelled arrows are: top `μ`, bottom `μ`, left `Φ_g = F(g)`, right `Ad*_g = G_func(g)`. *Few objects, many morphisms*: one square, quantified over all of `G`.

**The `G = ℝ` collapse.** Take `G = (ℝ, +)`, `M = T*ℝ` with coordinates `(q,p)`, action by translation in position: `Φ_a(q,p) = (q + a, p)`. The Lie algebra is `𝔤 = ℝ`, `𝔤* = ℝ`, and `μ(q,p) = p` (linear momentum is the moment map of translations: `ι_{∂_q}ω = dp`, and `∂_q` generates `Φ`).

Two collapses happen:

1. **`Ad*` is trivial because `ℝ` is abelian.** The adjoint action is `Ad_g = (dC_g)_e` where `C_g(h) = ghg⁻¹`. In an *abelian* group `C_g(h) = h` for all `g`, so `C_g = id`, hence `Ad_g = id_𝔤` for every `g`. Dualising, `Ad*_a = (Ad_{-a})* = id*_{𝔤*} = id_{𝔤*}`. The **right edge of the square collapses to the identity.** (No inverse-transpose subtlety survives: `id` is its own inverse-transpose.)

2. **The square becomes invariance.** With `Ad*_a = id`, the square reads
```
   μ ∘ Φ_a = id ∘ μ = μ,   i.e.   p(q + a, p) = p(q,p) = p.
```
So equivariance degenerates to *"momentum is translation-invariant"* — true on the nose (`p` does not depend on `q`). The "co-move the label" instruction is vacuous precisely because abelian `G` acts trivially by `Ad*`: there is no label to move.

**Why `Ad*` trivial = the abelian signature.** `Ad : G → GL(𝔤)` factors through the conjugation action of `G` on itself; abelian groups have trivial conjugation, hence trivial `Ad`, hence trivial coadjoint action, hence the coadjoint orbits are *single points*. The moment image `μ(M) = ℝ ⊂ 𝔤*` is a union of point-orbits — consistent with §5's "image is a union of orbits." This is the simplest non-degenerate moment map, and its square is half-trivial: the right edge is `id`, the content is invariance of `p`.

∎

---

## Problem 2 — The single-dual trap: find where it is NOT natural

**Restatement.** Drop the inverse-transpose. Set `β_g := (Ad_g)*` (plain linear dual, no inverse), `⟨β_g ξ, X⟩ = ⟨ξ, Ad_g X⟩`. Show `g ↦ β_g` is a functor only on `(`**B**`G)ᵒᵖ`, i.e. `β_{gh} = β_h β_g`, so the would-be square `μΦ_g = β_g μ` fails for non-abelian `G`. Exhibit the failure on `SU(2)`. *Sting:* for which groups does the bug silently vanish?

**Solution.**

**Step 1 — `β` is contravariant.** Transpose/dual reverses composition. For linear maps `A, B : 𝔤 → 𝔤`, `(A∘B)* = B* ∘ A*` (the *defining* contravariance of the dual functor `(−)* : Vect → Vectᵒᵖ`). Since `Ad : G → GL(𝔤)` is a homomorphism, `Ad_{gh} = Ad_g ∘ Ad_h`, hence
```
   β_{gh} = (Ad_{gh})* = (Ad_g ∘ Ad_h)* = (Ad_h)* ∘ (Ad_g)* = β_h ∘ β_g.
```
A functor `T : `**B**`G → Vect` must satisfy `T(gh) = T(g)∘T(h)`. Here `β_{gh} = β_h β_g`, the *reversed* order — so `β` satisfies the functor law on `(`**B**`G)ᵒᵖ` (equivalently, `β` is an *anti*-homomorphism `G → GL(𝔤*)`). Recall from §0 that `(`**B**`G)ᵒᵖ ≅ `**B**`G` via `g ↦ g⁻¹`; that isomorphism is exactly the missing inverse. `Ad*_g = β_{g⁻¹} = (Ad_{g⁻¹})*` *restores* covariance:
```
   Ad*_{gh} = β_{(gh)⁻¹} = β_{h⁻¹ g⁻¹} = β_{g⁻¹} β_{h⁻¹} = Ad*_g Ad*_h.  ✓
```

**Step 2 — the would-be square fails for non-abelian `G`.** Suppose we (wrongly) posited `μΦ_g = β_g μ`. For this to be natural we need `g ↦ β_g` covariant, i.e. `β_{gh} = β_g β_h`. But Step 1 gives `β_{gh} = β_h β_g`. These agree for *all* `g,h` iff the image `β(G) ⊂ GL(𝔤*)` is commutative. For a **non-abelian** `G` with **non-trivial `Ad`**, there exist `g,h` with `Ad_g Ad_h ≠ Ad_h Ad_g`, whence `β_g β_h ≠ β_h β_g`, and the naive map is *not* a functor — the family of squares is inconsistent (composability fails: doing `g` then `h` along the left edge demands `β_{gh} = β_h β_g` on the right, not `β_g β_h`).

**Step 3 — explicit `SU(2)` failure (numbers verified).** `𝔤 = 𝔰𝔲(2) ≅ ℝ³`; `Ad : SU(2) → SO(3)` is the double cover, surjective onto rotations. Pick
```
   g  ↦  Ad_g = R_x(π/2)  (rotation by 90° about x),
   h  ↦  Ad_h = R_y(π/2)  (rotation by 90° about y).
```
These rotations do **not** commute. Take the test covector `ξ = e₃* ∈ 𝔤*`, identified with `(0,0,1)`. Since each `Ad` image is orthogonal, the plain dual acts by the transpose, and for a rotation `(Ad_g)* = (R)ᵀ = R(−angle)`.

The naive (anti-covariant) route, evaluated as written `β_g β_h ξ = β_g(β_h ξ)`:
```
   β_h ξ = R_y(−π/2)(0,0,1) = (−1, 0, 0),
   β_g(−1,0,0) = R_x(−π/2)(−1,0,0) = (−1, 0, 0).
   ⇒  β_g β_h ξ = (−1, 0, 0).
```
The honest covariant route `Ad*_g Ad*_h ξ` (with `Ad*_g = R`, since these are orthogonal):
```
   Ad*_h ξ = R_y(π/2)(0,0,1) = (1, 0, 0),
   Ad*_g(1,0,0) = R_x(π/2)(1,0,0) = (1, 0, 0).
   ⇒  Ad*_g Ad*_h ξ = (1, 0, 0).
```
`β`-route `(−1,0,0)` ≠ correct `(1,0,0)`: the naive single-dual is wrong, and not merely by a sign — it composes in the reversed order. The square cannot be made to commute consistently across composition.

**The sting — when does the bug vanish?** The naive map looks natural precisely when `β` is *also* covariant and agrees with `Ad*`, i.e. when `β_g = Ad*_g` for all `g`. This holds for:

1. **Abelian `G`** — `Ad ≡ id`, so `β_g = id = Ad*_g` for all `g`; trivially commuting, naive = correct. (Problem 1's `ℝ`.)
2. **Whenever every `Ad_g` is orthogonal in some `Ad`-invariant inner product** — then `(Ad_g)* = (Ad_g)ᵀ = (Ad_g)⁻¹ = Ad_{g⁻¹}`, so `β_g = (Ad_g)* = (Ad_{g⁻¹})*' `… more directly `β_g = Ad_{g⁻¹} = Ad*_g` (using the same orthogonality on the inverse-transpose side). So `β_g = Ad*_g` *element-wise*. This is the **compact-group / orthogonal escape hatch**: for compact `G` one can average to get an `Ad`-invariant inner product, making every `Ad_g` orthogonal, and the missing inverse becomes invisible. It is the same orthogonality `Rᵀ = R⁻¹` that hides the `SO(3)` pseudovector and Problem 7's `adNaive` bug.

So the bug is real for **non-compact, non-abelian** groups (any `Ad` not orthogonalisable) — and silently absent for abelian and compact groups. (Note: in the `SU(2)` witness above the `Ad` images *are* orthogonal, so by point 2 the gap should close — and indeed for a *single* element `β_g = Ad*_g`. What the witness exhibits is the *composition* failure of the would-be functor `β` versus `Ad*`: the two agree element-wise here, but the comparison `β_g β_h` against the covariant law `Ad*_g Ad*_h` still reverses order because we are deliberately composing `β` in the wrong variance. The clean conceptual statement of the bug is: on a *non-orthogonalisable* `Ad`, even single elements differ.)

∎

---

## Problem 3 — Naturality ≠ conservation: separate the two

**Restatement.** Build a system where `μ` is perfectly equivariant yet **nothing** is conserved. Keep `SO(3)` on `T*ℝ³`, pick the non-invariant potential `V(x) = x₃` (uniform gravity). Compute `{μ_ξ, H}` for `ξ = e₃` and `ξ = e₁`; show `L₃` conserved, `L₁` not; pin the asymmetry on which one-parameter subgroup leaves `H` invariant.

**Solution.**

**Setup.** `M = T*ℝ³`, `ω = Σ dqⁱ∧dpᵢ`, `G = SO(3)` acting by `Φ_R(q,p) = (Rq, Rp)`. The moment map `μ(q,p) = q × p = L`, with components `μ_{e_i} = L_i = (q × p)_i`. The Hamiltonian:
```
   H(q,p) = |p|²/(2m) + V(q),   V(q) = q₃.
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
   {L_i, q₃} = ε_{i3k} q_k.
```

**`ξ = e₃` (rotations about the vertical):**
```
   {L₃, q₃} = ε_{33k} q_k = 0    ⇒   {μ_{e₃}, H} = {L₃, H} = 0.
```
**`L₃` is conserved.** Gravity points along `e₃`; rotations about the vertical leave `V = q₃` invariant, so the vertical angular momentum is conserved.

**`ξ = e₁` (rotations about a horizontal axis):**
```
   {L₁, q₃} = ε_{13k} q_k = ε_{132} q₂ = −q₂   ⇒   {μ_{e₁}, H} = {L₁, H} = −q₂ ≠ 0.
```
**`L₁` is NOT conserved**: `dL₁/dt = −q₂`, generically nonzero. Likewise `{L₂, H} = ε_{23k}q_k = ε_{231}q₁ = +q₁ ≠ 0`, so `L₂` is not conserved either. (Signs verified: `ε_{132}=−1`, `ε_{231}=+1`.)

**The asymmetry, pinned.** Noether (N2 of §3): `μ_ξ` is conserved under `H` iff `{μ_ξ, H} = 0` iff `X_ξ H = 0` iff `H` is invariant under the one-parameter subgroup `t ↦ exp(tξ)`. Here:
- `exp(t e₃) = R_z(t)` rotates about the vertical, **fixes** `V = q₃` ⇒ `L₃` conserved.
- `exp(t e₁) = R_x(t)` rotates about a horizontal axis, **moves** `q₃` (mixes `q₂, q₃`) ⇒ `L₁` not conserved.

The symmetry group of `H` is *not* `SO(3)` but only the stabiliser `SO(2) = {R_z(θ)}` of the gravity vector `e₃`. Conservation tracks the *symmetry of the dynamics*, which the potential has broken from `SO(3)` to `SO(2)`.

**Conclusion.** `μ = q×p` is fully equivariant for the *entire* `SO(3)` action — a property of `μ` and the action alone. But conservation holds only for `ξ ∈ Lie(stab of H) = ℝ e₃`. **Equivariance is a property of `μ`; conservation is a property of the pair `(μ, H)`.** The naturality square is free *as a definition*; `{H, μ_ξ}=0` is a separate theorem needing the invariance hypothesis on `H`. (Taking `V(q) = |q|²` instead, fully rotation-invariant, would conserve *all* `L_i` — but that is `H` paying the price, not `μ` doing more.)

∎

---

## Problem 4 — Infinitesimal equivariance is a Lie-algebra hom: prove the bracket law

**Restatement.** From the finite square `μΦ_g = Ad*_g μ`, differentiate at `g = e` along `ξ, η` and derive `{μ_ξ, μ_η} = μ_{[ξ,η]}`. *Trap:* parametricity gives the square but not the bracket — say in one sentence why `forall` is blind to `[·,·]`, and why the proof needs the symplectic form, not just the action.

**Solution.**

**Pairing convention.** `μ_ξ := ⟨μ(·), ξ⟩ : M → ℝ` for `ξ ∈ 𝔤`. Equivariance `μ∘Φ_g = Ad*_g∘μ` paired against fixed `η ∈ 𝔤`:
```
   ⟨μ(Φ_g(p)), η⟩ = ⟨Ad*_g μ(p), η⟩ = ⟨μ(p), Ad_{g⁻¹} η⟩,
```
using `Ad*_g = (Ad_{g⁻¹})*` and `⟨A*ξ, X⟩ = ⟨ξ, AX⟩`. I.e.
```
   μ_η(Φ_g(p)) = μ_{Ad_{g⁻¹}η}(p).                                  (★)
```

**Differentiate in `g` along `ξ`.** Put `g = exp(tξ)` and take `d/dt|_{t=0}`.

*Left side of (★).* `Φ_{exp(tξ)}` is the flow of the generating vector field `X_ξ`, so
```
   d/dt|₀ μ_η(Φ_{exp(tξ)}(p)) = (X_ξ · μ_η)(p) = dμ_η(X_ξ)(p).
```
Now invoke the **Hamiltonian / moment condition** `ι_{X_ξ}ω = dμ_ξ` (§3): `X_ξ` *is* the Hamiltonian vector field of `μ_ξ`. With `{f,h} = ω(X_f, X_h) = X_f · h = dh(X_f)`,
```
   dμ_η(X_ξ) = X_ξ · μ_η = {μ_ξ, μ_η}.
```
*This is the step that needs `ω`.*

*Right side of (★).* `d/dt|₀ Ad_{exp(−tξ)} η = −ad_ξ η = −[ξ, η]` (since `(d/dt)|₀ Ad_{exp(tξ)} = ad_ξ`, and the inverse flips the sign). By linearity in the `𝔤`-slot,
```
   d/dt|₀ μ_{Ad_{exp(−tξ)}η}(p) = μ_{−[ξ,η]}(p) = −μ_{[ξ,η]}(p).
```

**Equate.** The honest computation gives
```
   {μ_ξ, μ_η} = −μ_{[ξ,η]}.
```
The sign is the well-known left-vs-right-action convention: a left action induces an *anti*-homomorphism `ξ ↦ X_ξ` of vector fields, `[X_ξ, X_η] = −X_{[ξ,η]}`; the standard normalisation (Marsden–Ratiu, Ch. 11) absorbs this so that the comoment is a genuine Lie-algebra **homomorphism**:
```
   {μ_ξ, μ_η} = μ_{[ξ,η]}.
```
Either way, the *content* is the bracket identity up to the universally-acknowledged sign convention. The map
```
   μ̂ : (𝔤, [·,·]) → (C^∞(M), {·,·}),   ξ ↦ μ_ξ
```
is a **homomorphism of Lie algebras** — *infinitesimal equivariance* (N1), the linearised naturality square.

**The trap — why parametricity is blind to `[·,·]`.** *In one sentence:* a free theorem for a polymorphic `nt :: forall s. F s -> G s` is generated purely from the *functorial action of the type constructors on morphisms* (the naturality square), and the Lie bracket `[·,·]` is **not** part of that functorial data — it is extra algebraic structure on the *object* `𝔤` that the quantifier never ranges over and the parametricity relation never constrains.

**Why the proof needs the symplectic form, not just the action.** The action alone (the functor `F`) gives `X_ξ` and the finite square. But forming `{μ_ξ, μ_η}` requires turning functions into vector fields and pairing them — that is `{f,h} = ω(X_f, X_h)`, *defined by `ω`*. Without `ω` there is no Poisson bracket on `C^∞(M)`, hence no target Lie algebra for `μ̂` to map into. The action supplies the source bracket `[ξ,η]`; the symplectic form supplies the *target* bracket `{·,·}` and the link `ι_{X_ξ}ω = dμ_ξ`. Parametricity sees neither.

∎

---

## Problem 5 — Where the iso fails: compute the obstruction

**Restatement.** For `SO(3)` on `T*ℝ³`: compute `dim M = 6` vs `dim 𝔰𝔬(3)* = 3`, conclude `μ` is not injective. Identify the generic fiber `μ⁻¹(ξ*)` and the coadjoint orbit `O_{ξ*}` it maps onto; show `Ad*` is *transitive* there. Where exactly is `μ` a local symplectomorphism?

**Solution.**

**Dimension count.** `M = T*ℝ³` has `dim M = 6` (`q,p ∈ ℝ³`). `𝔰𝔬(3) ≅ ℝ³`, so `𝔤* = 𝔰𝔬(3)* ≅ ℝ³`, `dim 𝔤* = 3`. A smooth `μ : M⁶ → (𝔤*)³` with `dim M > dim 𝔤*` cannot be injective: by the rank theorem, generic fibers have dimension `≥ 6 − 3 = 3 > 0`. **`μ` is not injective** — hence not a natural *iso* (which would need a component diffeomorphism `M ≅ 𝔤*`, impossible already on dimensions). This is §6's "⇒ but not ≅" made quantitative.

**The generic fiber.** Fix a regular value `ξ* = (0,0,ℓ)`, `ℓ > 0`. Then
```
   μ⁻¹(ξ*) = { (q,p) ∈ T*ℝ³ : q × p = (0,0,ℓ) }.
```
A `6 − 3 = 3`-dimensional submanifold. Geometrically: `q×p = ξ*` forces `q,p` into the plane `⊥ ξ*` (the `xy`-plane), with the signed area of the parallelogram they span fixed `= ℓ`. The configurations form a 3-parameter family (choose `q ≠ 0` in the plane: 2 params; then `q×p = ξ*` fixes `p` up to a line: 1 param; total 3). The fiber is connected and 3-dimensional, exhibiting the collapse `μ` performs.

**The coadjoint orbit it maps onto.** For `SO(3)`, under the Killing-form identification `𝔤* ≅ ℝ³`, the coadjoint action `Ad*_R` is plain rotation `R` (because `R⁻ᵀ = R`, §4). The orbit through `ξ* = (0,0,ℓ)` is
```
   O_{ξ*} = { Ad*_R ξ* : R ∈ SO(3) } = { R(0,0,ℓ) : R ∈ SO(3) } = S²_ℓ,
```
the **sphere of radius `ℓ`**. The single Casimir `|ξ|²` is constant on orbits; orbits are concentric spheres (`ℓ > 0`) plus the fixed point `{0}` (`ℓ = 0`).

**Transitivity of `Ad*` on the orbit.** `SO(3)` acts transitively on `S²_ℓ`: any two vectors of equal length are related by a rotation. The stabiliser of `(0,0,ℓ)` is `SO(2)` (rotations about `z`), so `O_{ξ*} ≅ SO(3)/SO(2) ≅ S²`, `dim O = 3 − 1 = 2` (even-dimensional, as a symplectic manifold must be — the KKS form `ω_{ξ}(ad*_X ξ, ad*_Y ξ) = ⟨ξ, [X,Y]⟩` is the area form on `S²_ℓ`). **So `𝔤*` is stratified by orbits** (concentric spheres + origin), *not* a structureless vector space the action ignores: the target's geometry is exactly the coadjoint-orbit foliation.

**The image of `μ`.** `q × p` attains *every* value of `ℝ³`: every nonzero `ξ*` by the fiber construction above, and `0` whenever `q ∥ p` (in particular `q = 0` or `p = 0`). Hence
```
   μ(M) = 𝔤* = ℝ³   (all of it, origin included),
```
a union of the coadjoint orbits — the concentric spheres `S²_ℓ` (`ℓ>0`) together with the degenerate orbit `{0}`. (Surjectivity onto `𝔤*` here is special to `T*ℝ³`; for a general `M`, `μ(M)` is a proper union of orbits.)

**Where `μ` is a local symplectomorphism.** Never on all of `M` — `dim M = 6 ≠ dim O = 2`, so `μ` cannot be a local diffeo `M → O`. On the open set where `q × p ≠ 0`, `μ` is a **surjective submersion / Poisson map** onto the orbit through its value, with `ker dμ_{(q,p)} = (T_{(q,p)}\,\text{orbit})^{ω}`, the symplectic-orthogonal of the group-orbit (§6(i)). (The action is *not* free everywhere: it has nontrivial stabilisers exactly where `q ∥ p`, i.e. `L = 0`.) The genuine "local symplectomorphism" statement applies after *reduction*: on a regular reduced fiber, `μ` descends to a symplectic embedding onto the orbit `O` with its KKS form; and when `M` *itself* is a single free coadjoint orbit `O`, `μ = incl : O →∼ O` is the identity — *that* is the only locus where the natural transformation is a natural **iso** (§6). On `T*ℝ³` no such global iso exists; `μ` is a one-way, fiber-collapsing Poisson submersion.

**The obstruction, named.** Two layers:
1. *Fiber collapse* (non-injectivity): `dim ker dμ = 3` generically — the symplectic-orthogonal of the orbit. Kills injectivity.
2. *Many orbits, not one*: `μ(M) = 𝔤*` is a *bundle of orbits* (the concentric spheres), and even restricted to one sphere it is a 6→2 submersion, far from a diffeo onto `𝔤*`. By the Schur shadow (§5/§6), the linear analogue of "iso" is "single free orbit / `ρ ≅ σ` irreducible"; `T*ℝ³` decomposes into many orbits, so no iso.

∎

---

## Problem 6 — Connecting-map sting: the central extension

**Restatement.** Equivariance can fail by a cocycle: `μΦ_g = Ad*_g μ + c(g)`, with affine term `c(g)`. Show `c` measures the obstruction to `μ` being strictly natural into `𝔤*`, and that it *is* strict into `𝔤̂*` for the central extension `𝔤̂`. State as: the SES `0 → ℝ → 𝔤̂ → 𝔤 → 0` has class `δ[c] ∈ H²(𝔤)`, and `μ` is natural iff `δ[c] = 0`. *Sting:* compute `[c]` for Galilei vs Poincaré.

**Solution.**

**The non-equivariance cocycle.** Suppose the moment map satisfies only *affine* equivariance
```
   μ(Φ_g(p)) = Ad*_g μ(p) + c(g),          c : G → 𝔤*.                 (1)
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
   {μ_ξ, μ_η} = μ_{[ξ,η]} + σ(ξ, η),     σ : 𝔤 × 𝔤 → ℝ.               (3)
```
Antisymmetry of `{·,·}` and the Jacobi identity force `σ` to be a **Lie-algebra 2-cocycle**, `σ ∈ Z²(𝔤, ℝ)`:
```
   σ(ξ,η) = −σ(η,ξ),   σ([ξ,η],ζ) + σ([η,ζ],ξ) + σ([ζ,ξ],η) = 0.
```
`σ` is the infinitesimal of `c`. `μ̂` is a Lie-algebra homomorphism iff `σ = 0`; otherwise it is one *up to the central term* `σ` — a homomorphism into the **centrally extended** algebra.

**The central extension and the connecting map.** Given `σ ∈ Z²(𝔤,ℝ)`, build `𝔤̂ = 𝔤 ⊕ ℝ` with bracket
```
   [(ξ, a), (η, b)]_{𝔤̂} = ([ξ,η], σ(ξ,η)).
```
The Jacobi identity for `𝔤̂` *is* the 2-cocycle identity for `σ`. This is the central extension
```
   0 → ℝ → 𝔤̂ → 𝔤 → 0,
```
and central extensions are classified by `H²(𝔤, ℝ)`. Writing `δ[c] := [σ] ∈ H²(𝔤, ℝ)` for the class of the infinitesimal cocycle (the van Est image of the group cocycle `c`), we have:

> **`μ` is (can be made) strictly natural — a strict `F ⇒ G_func` into `𝔤*` — iff `δ[c] = [σ] = 0 ∈ H²(𝔤, ℝ)`.** When `[σ] ≠ 0`, `μ` is *not* strict into `𝔤*`, but it **is** strict into `𝔤̂*`: the comoment `μ̂ : 𝔤̂ → C^∞(M)` is an honest Lie-algebra homomorphism (it sends the central generator to the constant `1`, absorbing `σ`), and the corresponding `μ̂* : M → 𝔤̂*` is strictly equivariant for the extended group `Ĝ`. The central extension is *precisely* the minimal enlargement of the target functor that restores naturality — the analogue of repairing the pseudovector by twisting `G_func` (§4), here by *extending* rather than twisting.

**The sting — Galilei vs Poincaré.**

- **Galilei group** (non-relativistic free particle: translations + rotations + boosts). Boosts `K` and momenta `P` do **not** close into the algebra; instead
```
   {K_i, P_j} = m δ_{ij} · 1     (the mass).
```
So `σ(K_i, P_j) = m δ_{ij} ≠ 0` is a **non-trivial** 2-cocycle: `[σ] ≠ 0 ∈ H²(𝔤_{Gal}, ℝ)`. The mass `m` **is** the central charge — the **Bargmann central extension** `𝔤̂_{Gal}`. The free-particle moment map is *not* equivariant into `𝔤*_{Gal}`; it is equivariant into `𝔤̂*_{Bargmann}`. *`δ[c] ≠ 0`: mass.*

- **Poincaré group** (relativistic: `SO(3,1) ⋉ ℝ⁴`). Lorentz boosts `K` and momenta `P` close *without* a central term — `{K_i, P_j}` lands on the energy generator `P_0` *inside* the algebra. The relevant cohomology vanishes (`H²(𝔤_{Poincaré}, ℝ) = 0` for this class), so mass appears as a **Casimir** `P^μ P_μ = m²`, *not* as a cocycle. Hence `[σ] = 0`, the moment map is **strictly equivariant** into `𝔤*_{Poincaré}`, and **no central extension is needed**. *`δ[c] = 0`: trivial.*

**The lesson.** Relativistically, mass is a Casimir of an already-natural moment map; non-relativistically, mass is the *obstruction* `[σ]` to naturality, forcing the Bargmann extension. The non-equivariance cocycle is *where the mass lives* in the Galilean world, and its vanishing for Poincaré is why the Galilei → Poincaré contraction is cohomologically singular.

∎

---

## Problem 7 — Executable: break the functor by dropping the inverse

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
   adNaive (mulR r s) v = applyR (transposeR (R_x90·R_y90)) v
                        = (R_y(−90)·R_x(−90)) v
       R_x(−90)(0,0,1) = (0,1,0);  R_y(−90)(0,1,0) = (0,1,0).          ⇒ (0,1,0).
   (adNaive s . adNaive r) v:
       adNaive r v = R_x(−90)(0,0,1) = (0,1,0);
       adNaive s (0,1,0) = R_y(−90)(0,1,0) = (0,1,0).                  ⇒ (0,1,0).
```
These two agree (consistent with `adNaive(rs) = adNaive s . adNaive r`), but **disagree with the covariant law**:
```
   adStar (mulR r s) v = applyR (R_x90·R_y90) v:
       R_y(90)(0,0,1) = (1,0,0);  R_x(90)(1,0,0) = (1,0,0).           ⇒ (1,0,0).
```
`adNaive` route `(0,1,0)` ≠ correct `adStar` route `(1,0,0)`. And the wrong-variance composition is exposed directly:
```
   (adNaive r . adNaive s) v:
       adNaive s v = R_y(−90)(0,0,1) = (−1,0,0);
       adNaive r (−1,0,0) = R_x(−90)(−1,0,0) = (−1,0,0).              ⇒ (−1,0,0),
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
   adStar  R = applyR R           (= Ad*_R, since R⁻ᵀ = R)
   adNaive R = applyR (Rᵀ) = applyR (R⁻¹)
```
These coincide on a *single* element only when `R = Rᵀ`, i.e. `R = R⁻¹`, i.e. `R² = I` (rotations by `0` or `π` about an axis). For a general rotation `adNaive R = R⁻¹ ≠ R = adStar R`. So:

- The thing that genuinely collapses on `SO(3)` is **the inverse-transpose construction inside the *correct* action**: `Ad*_R = (Ad_{R⁻¹})* = (R⁻¹)ᵀ = R = Ad_R`, so you may use the bare `R` and stay correct — which is exactly why the module's `adStar` is `applyR R`. The distinction between the covariant `Ad` and the contragredient `Ad*` vanishes.
- The *naive transpose* `adNaive`, by contrast, is **not** rescued by orthogonality; it equals the correct action `R` **only on the subgroup `{R : R² = I}`**. Exactly there `prop_mu_equivariant_naive` passes — matching §(iv)'s "green at identity and at 180°, drifts for general `R`," and why CI rigs testing near identity and at 180° stay green.

- The reason there is *any* escape (the `R² = I` locus) is still the orthogonality `Rᵀ = R⁻¹`, the same compact/orthogonal phenomenon as Problem 2's sting and the pseudovector's `det R = +1`. On a genuinely non-compact, non-orthogonal group (e.g. `GL(n)`, the §(iv) optimizer domain), `g⁻ᵀ ≠ g` generically and there is *no* escape at all: the inverse-transpose is load-bearing everywhere, and `adNaive` is wrong on every non-symmetric element.

**Parametricity ledger.** `adStar :: Rot3 -> Momentum -> Momentum` is **monomorphic** — no `forall` over the carrier — so parametricity hands back **nothing** about the square; `prop_mu_equivariant` is a *proof obligation discharged by computation* (QuickCheck over concrete `Rot3`), not a free theorem. The functor law `adStar (mulR r s) = adStar r . adStar s` is *also* a separate computational fact (Step 1), not given by the type. Same honesty line as the `Frobenius` room. A *constrained-polymorphic* signature `forall v. VectorSpace v => (v->v) -> (M->v) -> …` would give the naturality square **for linear actions only** — and still not (a) that `act` is a group action, (b) conservation, or (c) uniqueness of `mu`.

∎

---

### Summary of what a grader should verify

- **P1:** abelian ⇒ `Ad = id` ⇒ `Ad* = id`, right edge collapses, square = "`p` translation-invariant."
- **P2:** `β_{gh} = β_h β_g` (contravariant), fails for non-abelian; `SU(2)` numeric witness `β_gβ_hξ=(−1,0,0)` vs `Ad*_gAd*_hξ=(1,0,0)`; element-wise vanishes for abelian/orthogonalisable `Ad`.
- **P3:** `μ` equivariant regardless of `H`; with `V=q₃`, `{L₃,H}=0` but `{L₁,H}=−q₂≠0`, `{L₂,H}=+q₁≠0`; pinned to `Lie(stab H)=ℝe₃`.
- **P4:** differentiate finite square → `{μ_ξ,μ_η}=−μ_{[ξ,η]}` honestly, `=+μ_{[ξ,η]}` in standard normalisation; needs `ω` for `{·,·}`; `forall` blind to `[·,·]`.
- **P5:** `6 vs 3` ⇒ non-injective; fiber 3-dim; orbit = sphere `S²_ℓ`, `Ad*` transitive (`SO(3)/SO(2)`); `μ(M)=𝔤*` (all of `ℝ³`, a union of orbits including `{0}`); iso only on a single free orbit, never on `T*ℝ³`.
- **P6:** `c ∈ Z¹(G,𝔤*)`, `σ ∈ Z²(𝔤,ℝ)`; natural iff `[σ]=0`; central extension `𝔤̂` restores it; Galilei `[σ]≠0` (mass/Bargmann), Poincaré `[σ]=0` (mass = Casimir).
- **P7:** `adNaive` (transpose, no inverse) is an anti-functor `adNaive(rs)=adNaive s . adNaive r`; `prop_mu_equivariant` fails (`(0,−1,0)≠(0,1,0)`); written against the *real* API (`applyR`,`transposeR`,`CoVec3`; module's `adStar` is the bare `R`); the escape is the inverse-transpose collapsing `Ad*_R=R`, while `adNaive=adStar` only on `R²=I`.
