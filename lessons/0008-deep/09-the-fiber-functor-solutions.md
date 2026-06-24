## Solutions to the Arnold problems — Lesson 0008-deep/09 "The fiber functor"

### A note on where the problems live

The lesson states (§vi) that the problems are "Listed separately in the `problems` field; restated here for reading flow," and §vi gives a one-line gloss of each of the six, while the body refers to them by number ("Problem 2," "Problem 3," … "Problem 6"). I reconstruct each problem statement from §vi together with the in-body cross-references (which pin down precisely what each asks), then solve it in full. The six escalate exactly as §vi says: (1) pin variance + build a component; (2) one fiber is *not* faithful; (3) break the iso by dropping separability; (4) do the ∏_L Sym ↠ G collapse by hand on a 3-field lattice; (5) dualize a SES of G-sets and feel contravariance bite on `L ⊗_k L`; (6) the Tannakian ⊗-jump.

Throughout: `k` a field, `k̄` a fixed separable closure, `G = Gal(k̄/k)`, `Fib(A) = Hom_{k-alg}(A, k̄)`, contravariant `FÉt_k^op → FinSet`.

---

## Problem 1 — Pin the variance; build the component `η^σ` and verify one naturality square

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
            Fib(φ) = (-∘φ)
  Fib(B) ───────────────────▶ Fib(A)
    │                            │
 η^σ_B=(σ∘-)                 η^σ_A=(σ∘-)
    ▼                            ▼
  Fib(B) ───────────────────▶ Fib(A)
            Fib(φ) = (-∘φ)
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
newtype Fib a = Fib { runFib :: a -> GF4 }          -- Fib = Hom(-, k̄)

contramapFib :: (a -> b) -> Fib b -> Fib a          -- Fib(φ) = precompose (B→A)
contramapFib phi (Fib y) = Fib (y . phi)

act :: Gal -> (forall a. Fib a -> Fib a)            -- η^σ = postcompose (the component)
act s (Fib x) = Fib (runGal s . x)
```
The naturality EQUATION is literally `act s (contramapFib phi y) == contramapFib phi (act s y)`, both sides reducing to `Fib (runGal s . y . phi)` by associativity of `(.)`. **What the rank-2 `forall a` gives:** parametricity hands you this square *for free* — and only this square. It does not give the homomorphism law, injectivity, or surjectivity (Problems 2, 4, and the homomorphism chase in §2 are separate).

---

## Problem 2 — A single fiber is **not** faithful: locate the kernel, and show injectivity is a property of the whole family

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
                       /= runFib (act Frob (Fib id)) (GF4 2)         -- w ↦ w vs w ↦ w²
```
Note `prop_faithful` probes the component at `A = k̄` (`Fib id`) — *the* component that generates everything; a probe at, say, `A = Bool/GF2` would never separate `Id` from `Frob`. That is Problem 2 in one line of QuickCheck: faithfulness is exhibited at the *separating* component, and the underlying theorem needs the whole family.

---

## Problem 3 — Break the iso by dropping separability; locate exactly where rigidity dies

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

## Problem 4 — The `∏_L Sym(Fib L) ↠ G` collapse by hand on a 3-field lattice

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

## Problem 5 — Dualize a short exact sequence of `G`-sets; feel contravariance bite on `L ⊗_k L`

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

## Problem 6 — The Tannakian jump: which extra `⊗`-square cuts `Aut(Fib)` back to `G`?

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
  unitR :: r                                       -- the ⊗-unit (shadow of ω(𝟙) ≅ k)
  multR :: r -> r -> r                             -- the ⊗ on objects

type TensorNT = forall r. Monoidal r => Fib r -> Fib r
```
**Honesty (the crux, and where a naive reading over-claims).** A Haskell constraint `Monoidal r =>` requires only that an *instance exists*; it does **not** force any commuting square — types cannot impose equations. So `TensorNT` does **not**, by itself, make a transformation respect `multR`/`unitR`; it merely **narrows the quantifier** so the free theorem now ranges over `Monoidal`-respecting types only and says *nothing* outside that class. The genuine `⊗`-naturality square `θ_{V⊗W} = θ_V ⊗ θ_W` remains a **separate law** that must be *imposed and checked*, exactly as injectivity, surjectivity, and the profinite topology are paid in separate coin. The mathematical content — that adding the `⊗`-square shrinks `Aut(Fib)` to `Aut^⊗(ω) = Γ` — is the theorem; the constrained `forall` only *delimits the arena* in which that theorem is stated. Selling the `⊗`-square as a parametricity freebie would be precisely the over-claim the lesson's House Rules forbid. (Differential-Galois / Riemann–Hilbert and Tannaka–Krein for compact groups are the same square over `ℂ(z)` and `Vect_ℂ` respectively, per §v.)

---

## Summary of the honest accounting (carried through all six)

- **Free (parametricity / associativity):** the naturality square, in every problem (1, and the engineering mirror).
- **Separate element-chases (not free):** the homomorphism law `η^{στ} = η^σ∘η^τ`; **injectivity** = no-invisible-elements over the *whole family* (Problem 2); **surjectivity** = rigidity/torsor inverse-limit collapse (Problem 4); the **profinite topology**; and in the linear world the **monoidal `⊗`-square** (Problem 6, which a Haskell constraint *scopes* but does **not** impose).
- **The trap problems** are 2 (one fiber is *not* faithful — kernel `Gal(k̄/L_A)`), 3 (drop separability — fiber size `1 ≠ p`, torsor structure dies at step one), and 6 (in `Vect` the `⊗`-square is the non-free hypothesis, invisible in `FinSet`).
- **Contravariance bites** hardest in Problem 5: algebra coproduct `⊗_k` ↦ set product, `m`/`u` reverse to diagonal/terminal, and `L⊗_k L ≅ ∏_{Gal} L` is the torsor identity read backwards.

All Haskell fragments are type-correct by hand against the lesson module (`Fib a = a -> GF4` contravariant via `contramapFib`, `act = postcompose`, `fromNT t = runFib (t (Fib id))` the Yoneda value-at-`id`); no compiler was available. Each fragment's claim about what parametricity / a type constraint does vs. does not deliver is stated explicitly — in particular the Problem-6 `Monoidal r =>` constraint *narrows the quantifier* but does **not** force the monoidal commuting square, which remains a separately-proved law.
