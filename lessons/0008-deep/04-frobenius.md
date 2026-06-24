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
f (frob x) = f (x · x · … · x)        -- p factors, def of frob
           = f x · f x · … · f x      -- f preserves (·), p−1 times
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
