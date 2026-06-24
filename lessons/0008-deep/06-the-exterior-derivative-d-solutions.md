## Worked solutions — §VI Arnold problems, "The exterior derivative `d : Ω^k ⇒ Ω^{k+1}`"

Standing conventions (Arnold–Shafarevich house style): I name the category `Man∞` (objects: smooth manifolds; morphisms: smooth maps), packaged as the contravariant de Rham functors `Ω^k : Man∞^op → Vect_ℝ` whose action on a morphism `f : M → N` is the pullback `f* : Ω^k(N) → Ω^k(M)`. The transformation under test is `d : Ω^k ⇒ Ω^{k+1}`, natural in `M`, with naturality square (★): `d_M(f*ω) = f*(d_N ω)`. I chase elements, never hide behind a diagram.

---

### Problem 1 — The defining chase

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

### Problem 2 — `d²=0` is Clairaut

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

### Problem 3 — grad/curl/div are one operator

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

### Problem 4 — The circle obstructs the iso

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

### Problem 5 — Pullback is contravariant; chase functoriality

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

### Problem 6 — The parametricity boundary, by counterexample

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

### Problem 7 — Maxwell / gauge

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

### Problem 8 — Cartan, by hand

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

### Summary of the eight

1. Both routes give `(x−y)\,dx∧dy`; the chain rule is concentrated in `f*(dv)=d(xy)`.
2. `d(dg)=0` for `g=x²yz³`; three cancelling pairs, each a Clairaut equality (`2xz³`, `6xyz²`, `3x²z²`).
3. `curl grad(xyz)=0`; `ω=−y\,dx+x\,dy` has `dω=2\,dx∧dy ≠ 0`, so it is *not closed* — invisible to `H¹` (honest sting: the un-normalized field is the wrong witness).
4. The normalized angle form is closed but `∮=2π≠0`, hence not exact ⇒ `H¹_dR(ℝ²∖{0})≠0`; this is a **surjectivity** failure of `d`, the obstruction to a global angle.
5. `f*(dg)=d(g∘f)=(2t+3t²)\,dt`; `(g∘f)*=f*∘g*` with composition order flipped (contravariance).
6. The zero map and every `λd` are natural ⇒ naturality underdetermines `d`. They are one line, `{λd : λ∈ℝ}` (the zero map is its `λ=0` point); the KMS/Palais classification says that line is the *whole* space of ℝ-linear natural operators. *Only* the degree-0 normalization (i) selects `λ=1` and so kills both `0` and `2d` (not `d²=0`, which every `λd` satisfies). `Hask`→Yoneda, manifolds→KMS.
7. `dF=d²A=0` and `d(A+dχ)=dA` both rest on the *single* axiom `d²=0`; gauge invariance *is* curl-grad = 0.
8. `ι_X ω = dy` (via the `(−1)^{|α|}` graded-Leibniz rule), `d ι_X ω = 0`, `ι_X dω = 0`, so `L_X(dx∧dy)=0`, matching `φ_s*ω = ω` (translation preserves area).
