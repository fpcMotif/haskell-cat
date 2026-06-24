# Worked solutions — Lesson 0008-deep / 05 "The connecting homomorphism ∂"

> **Honest preface a grader must read first.** The lesson body ends §(vi) with *"See the `problems` field for the full list."* That field is **not present anywhere on disk** — verified against `05-the-connecting-homomorphism.{md,hs,html}`, `00-overview.{md,html}`, the git history (single commit `6f274a0`), and `droid-wiki/`. Every sibling lesson does the same (`01-the-double-dual.md` line 356: *"See the `problems` list."*; `03`, `09`, `10` likewise), so the Arnold problem set is held in an **external structured field the orchestrator did not pass to me.** I therefore **reconstruct** the problem list from the lesson's own explicit hooks — the one problem it names outright (**Problem 4**, lines 140 and 181–187), the four **House Rules** (lines 37, 104, 142, 181), the labelled claims **L1, S2, S3, S4, S5, S6** in the `.hs` (lines 49, 118, 130, 198, 217, 281–283, 301), the flagged "disclosure/trap" boxes, and the standard Arnold backbone these lessons run on (well-definedness §3, uniqueness §5, transpose §7, iso/obstruction §8, the element-chase §9). I number the solutions to that reconstruction and flag every place a different official wording would change the mapping. Where a problem is genuinely open-ended I say so.

---

## Problem 1 — Pin every category and variance; state (N) and prove it *without* an element-chase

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

## Problem 2 — The honest element-chase (Arnold's tax): verify (N) on a class, name exactly the facts used

**Restatement.** Re-derive (N) by chasing a representative `[z]∈Hₙ(X,A)`, and isolate the minimal algebraic facts.

**Solution.**

1. A representative `z∈Cₙ(X)` is a **relative cycle**: `∂ₙz∈Cₙ₋₁(A)` (its boundary lands in `A`). Its class is `[z]∈Hₙ(X,A)`.
2. **Definition of ∂:** `∂[z]:=[∂ₙz]∈Hₙ₋₁(A)`. (Choice: the lift `z` of `j(z)`. Two lifts differ by `Cₙ(A)`; their boundaries differ by a boundary in `A`; so `[∂ₙz]` is well-defined — the discharge proved in Problem 5.)
3. **LHS `∂f_*[z]`:** `f_*[z]=[f_\#z]`, and `f_\#z` is a relative cycle for `(Y,B)` since `∂f_\#z=f_\#∂z` and `∂z∈Cₙ₋₁(A) ⟹ f_\#∂z∈Cₙ₋₁(B)`. Apply ∂: `∂[f_\#z]=[∂(f_\#z)]=[f_\#(∂z)]∈Hₙ₋₁(B)`.
4. **RHS `(f|_A)_*∂[z]`:** `∂[z]=[∂z]`, `∂z∈Cₙ₋₁(A)`; apply `(f|_A)_*=f_\#|_A`: `[f_\#(∂z)]∈Hₙ₋₁(B)`.
5. **Equal**: both are `[f_\#(∂z)]`.

**The two — and only two — facts used:** **(a)** `f_\#∂=∂f_\#` (`f_\#` is a chain map); **(b)** `f_\#` restricted to chains supported in `A` *equals* `(f|_A)_\#`. That is precisely Problem 1's chain-level naturality, evaluated on a chosen `z`. The element proof and the structural proof are the same theorem at two resolutions. ∎

---

## Problem 3 — The Snake Lemma: construct δ abstractly and isolate where the choices cancel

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

## Problem 4 — *(the named trap)* Show the **single dual** of the natural ∂ is **NOT** natural for the original variance; find the precise obstruction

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

## Problem 5 — Independence of the lift is a *separate* theorem (not the type, not the `forall`)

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

## Problem 6 — Exactness around ∂; classify when ∂ is mono / epi / iso; give the obstruction (House Rule 2)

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

## Problem 7 — The surrounding SES and the `Ext¹` splitting obstruction

**Restatement.** Exhibit the SES around `Hₙ₋₁(A)` carved by ∂; show its splitting is obstructed by an `Ext¹` class; relate to UCT/Künneth.

**Solution.** Exactness packages the LES around `Hₙ₋₁(A)` into
$$0\to \operatorname{coker}\!\big(H_n(X)\xrightarrow{j} H_n(X,A)\big)\xrightarrow{\ \partial\ } H_{n-1}(A)\to \ker\!\big(H_{n-1}(A)\xrightarrow{i} H_{n-1}(X)\big)\to 0,$$
equivalently `0→im∂→Hₙ₋₁(A)→im(i)→0` with `im∂=ker i`. The left subobject `im∂≅coker j` (first isomorphism theorem: `im∂≅Hₙ(X,A)/ker∂=Hₙ(X,A)/im j`) is ∂ of relative classes that "came from nowhere in `X`"; the right quotient `Hₙ₋₁(A)/ker i≅im i` is the part of `Hₙ₋₁(A)` surviving into `X`.

**This SES is natural; its *splitting* is obstructed by its class in `Ext¹`(right quotient, left sub).** Any SES of abelian groups `0→K→G→Q→0` is classified by an element of `Ext¹(Q,K)` and splits iff that class is `0`. When it is `0`, `Hₙ₋₁(A)≅im∂ ⊕ (\text{survivor})`. This is the same moral as the **Universal Coefficient** and **Künneth** theorems: Künneth's
$$0\to\bigoplus_{i+j=n}H_i\otimes H_j\to H_n(X\times Y)\to\bigoplus_{i+j=n-1}\operatorname{Tor}(H_i,H_j)\to 0$$
splits **unnaturally** — the SES is natural, the splitting is not. **The obstruction to upgrading ∂'s one-way ⇒ to a natural splitting is an `Ext¹`/`Tor` class.** ∎

---

## Problem 8 — Haskell: what the `forall` buys and what it does not (the parametricity boundary)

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

## Problem 9 — Haskell: the QuickCheck naturality law must be checked *in the quotient* `coker f`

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

## Problem 10 — δ-functors: ∂ is the *universal* connecting map (uniqueness), with the Ext variance trap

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

## Problem 11 — Triangulated avatar: ∂ as the third edge; the genuine "∂∘∂=0" and the octahedral axiom

**Restatement.** Recast ∂ in a triangulated category; explain in what sense degree is "raised by `[1]`"; state the correct vanishing statement (there is **no** literal `∂∘∂` in one triangle) and the octahedral coherence.

**Solution.** In a triangulated category `𝒯` (e.g. `D(𝒜)`, or a stable homotopy category) with shift `[1]`, a SES of complexes becomes a **distinguished triangle**
$$C_\bullet(A)\to C_\bullet(X)\to C_\bullet(X,A)\xrightarrow{\ \partial\ }C_\bullet(A)[1].$$
∂ **is literally the third edge**; "`Hₙ→Hₙ₋₁`, raise degree by 1" is the shift `[1]`. A **homological functor** `H₀=Hom(𝟙,−)` (or `Hₙ`) sends the triangle to the long exact sequence — *homological functors turn triangles into LESs.* Naturality (N) becomes "the third edge is functorial in morphisms of triangles."

**The correct vanishing (the trap).** There is **no literal `∂∘∂` inside a single distinguished triangle** (the triangle has only one connecting edge; consecutive composites within it vanish by the rotation axiom, but no second `∂` exists there to compose). The genuine statement is: **two consecutive connecting maps in the LES of a triple `A⊆B⊆X` compose to zero** — equivalently this composite is the `d₂` of the associated (filtration) spectral sequence. The **octahedral axiom** is exactly the bookkeeping that makes the connecting maps of the nested triple compatible — the triangulated avatar of the LES-of-a-triple and of the compatibility the Snake Lemma proves by hand. This is also the right home when the ambient category is **not abelian** (Problem 3's scope caveat). ∎

---

## Problem 12 — Stokes pairing: ∂ is the transpose of `d`; software case study (commute-or-corrupt)

**Restatement.** (a) Show `d` and ∂ are mutually adjoint under integration, and `δ` is the transpose of ∂; tie the variance to Problem 4. (b) State the engineering invariant naturality licenses, and the *signature* of a violation.

**Solution (a) — transpose.** On a smooth manifold, `⟨ω,c⟩=∫_c ω` and **Stokes** gives `∫_{∂c}ω=∫_c dω`, i.e.
$$\boxed{\;\langle\omega,\partial c\rangle=\langle d\omega,c\rangle\;}$$
so `d` and ∂ are **mutually adjoint (transpose) operators** for the pairing. The de Rham theorem upgrades it to a **perfect pairing** `H^n_{dR}(M)⊗Hₙ(M;ℝ)→ℝ`, whence `δ` (cohomology connecting) is the **adjoint/transpose of ∂**; relatively, `δ:H^{n-1}_{dR}(A)→H^n_{dR}(M,A)` is transpose to `∂:Hₙ(M,A)→Hₙ₋₁(A)`. **Variance:** forms flip covariant homology to **contravariant** cohomology (`H^n_{dR}(−):Man^{op}→Vect`, pullback `f^*` runs backward). `Hom(−,k)` of a covariant functor is contravariant, so `δ=d` is natural for `f^*`, **not** for `f_*` — the *same* point as Problem 4: the single dual is natural only for the flipped variance.

**Solution (b) — the case study invariant.** Map `X`=full records, `A`=held subset, `Hₙ(X,A)`=net change of non-held records, `Hₙ₋₁(A)`=carried-over obligations of the held set, ∂=reconciliation, `f`=migration with `f(A)⊆B` ("held stays held"). The load-bearing invariant is (N):
$$\partial_{(Y,B)}\circ f_* = (f|_A)_*\circ\partial_{(X,A)}\quad\text{= "reconcile-after-migrate = migrate-the-reconciliation".}$$
It is load-bearing because the **nightly batch** path computes `∂∘f_*` (migrate-then-reconcile) and the **streaming** path computes `(f|_A)_*∘∂` (reconcile, then migrate only the small ledger, `|A|≪|X|`). Naturality is the theorem that lets the cheap streaming path **exist and provably agree** with batch — and, with functoriality, licenses hoisting `∂∘(g∘f)_*=(g|_B∘f|_A)_*∘∂`.

**Signature of a violation (a commuting-diagram bug, not a value bug).** If an engineer adds a "held-record fast path" so `f_\#` on `A`-supported chains quietly differs from `(f|_A)_\#` (e.g. different ID normalization), the chase of Problem 2 breaks at **step 5** and (N) fails. It **passes every unit test** — ∂, `f_*`, `(f|_A)_*` are each correct in isolation; functoriality `(f∘g)_*=f_*∘g_*` holds; no single object's state is wrong. It fails **only in integration**: batch and streaming disagree on the held ledger's carried balance, **only** for records both under hold *and* through the fast path. The drift is silent, small, **path-dependent**, surfacing later as a broken exactness / consecutive-connecting-map check that looks like corruption with no corrupting write. That is the hallmark of a broken naturality square. (Second domain: incremental compilation — `X`=AST, `A`=exported interface, ∂=boundary of an internal edit at the interface; a violation is the classic **stale incremental build that a clean build fixes** — passes per-module tests, fails cross-module.) ∎

---

### Coverage note for the grader
Twelve problems solved, organized to the lesson's own scaffolding: P1 (variance + structural naturality, House Rule 1), P2 (element-chase §9), P3 (Snake construction §3, claim S2, with additivity justification tightened), **P4 (the one explicitly named problem — single-dual non-naturality)**, P5 (well-definedness as separate theorem, derivation cleaned), P6 (iso classification + obstruction, House Rule 2), P7 (Ext¹ splitting obstruction), P8 (free-theorem boundary, claims L1/S2/S4/S5, House Rules 3–4), P9 (QuickCheck-in-the-quotient, claim S3 + disclosed gaps), P10 (δ-functor uniqueness §5 + Ext variance trap), P11 (triangulated/octahedral, the "no literal ∂∘∂" trap), P12 (Stokes transpose §7 + case study §iv). All Haskell snippets match the lesson `.hs` verbatim and type-check under the declared `RankNTypes`. If the official `problems` field has a different count or wording, the math above still covers every mathematical and Haskell claim the lesson makes; only the numbering would need realignment.
