# The connecting homomorphism ∂ : Hₙ(X,A) ⇒ Hₙ₋₁(A) is a natural transformation

> **One-line thesis.** The boundary map ∂ : Hₙ(X,A) → Hₙ₋₁(A) looks, in the textbook, like a recipe with a choice baked into it — *"lift a relative cycle, take its honest boundary, descend."* The recipe's choices cancel; what remains is a **natural transformation between two homology functors**, and that single fact upgrades the long exact sequence from a string of groups attached to one pair into a **functor valued in the category of long exact sequences**. Strip the topology and the very same transformation is produced, mechanically, by the **Snake Lemma** in any abelian category. This is the homological face of the principle Lesson 0005 sold you: *a uniformly-defined polymorphic arrow is a natural transformation, and naturality is what makes diagram-chases legal.* And it carries the same scrupulous boundary Lesson 0007 drew for lenses — *the `forall` hands you the square for free; it never hands you the laws.*

---

## (i) The picture, and why ∂ is the load-bearing rung

Homology measures holes. A *pair* `(X,A)` with `A ⊆ X` measures holes of `X` **relative to** `A` — cycles that are allowed to have a boundary, as long as that boundary slips into `A`. So a class in `Hₙ(X,A)` is "almost a cycle": its only failure to close happens down inside `A`. The connecting map ∂ does the obvious, indispensable thing: it **reads off that failure**. It takes a relative `n`-cycle and returns the genuine `(n−1)`-cycle that is its boundary, living one floor down, in `A`.

That is why ∂ *drops a dimension*, and why it is the rung that glues the three homologies of a pair into one long exact sequence:

```
··· → Hₙ(A) → Hₙ(X) → Hₙ(X,A) ──∂──► Hₙ₋₁(A) → Hₙ₋₁(X) → ···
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
            ∂_{(X,A)}
 Hₙ(X,A) ───────────► Hₙ₋₁(A)
    │                       │
 f_*│                       │ (f|_A)_*
    ▼                       ▼
 Hₙ(Y,B) ───────────► Hₙ₋₁(B)
            ∂_{(Y,B)}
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
∂_{(Y,B)} ∘ f_*  =  (f|_A)_* ∘ ∂_{(X,A)}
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
