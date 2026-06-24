# The determinant is a natural transformation — and exactly where it stops being an iso

> *Prerequisites in this curriculum.* Lesson 0005 taught the bare naturality square (a polymorphic `F a → G a` is natural, the square free). Lesson 0006 taught Yoneda — a natural transformation into a representable functor *is* a single distinguished element. Lesson 0007 taught the discipline that matters most here: **parametricity hands you the square, never the laws.** This room is the first time we leave the category **Hask** entirely and run those exact theorems in a genuinely arithmetic category, `CRing → Grp`. Same machine, new building.

You met the determinant as a formula. Forget the formula for a moment. The determinant is a single arrow in a diagram of *functors*, and almost everything true about it — that it survives reduction mod $p$, that it detects invertibility, that $\det(AB)=\det A\,\det B$, that it is "the" abelianization of the general linear group — is a statement about *that diagram*. We read $\det$ the way 0005 read a polymorphic function and 0007 read a lens: as a natural transformation whose *square* you get for free, sitting on top of group/ring laws you must still earn by hand. The whole lesson hangs on keeping those two layers — the free square and the earned laws — scrupulously apart.

---

### 1. The picture: one arrow, two functors, a volume scalar

Here is the motivating image. A matrix $A$ over a ring $R$ is a linear map $R^n \to R^n$. It does one geometric thing to oriented volume: it scales it by a single number. That number is $\det A$. Now change the ring — reduce the integer entries mod $p$, split a big modulus into CRT shards, embed a field into an extension. The matrix moves to a new ring; *its volume-scalar moves with it, along the very same ring map.* "Compute the scalar, then change base" equals "change base, then compute the scalar." That commuting square — drawn once, true for every matrix and every ring map at once — is the entire content of the sentence "$\det$ is natural in the ring."

```
              det_R
   GL_n(R) ─────────────▶ R^×
      │                     │
GL_n(φ)│                     │ φ|_{R^×}   =  𝔾_m(φ)
      ▼                     ▼
   GL_n(S) ─────────────▶ S^×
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
