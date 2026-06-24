# Worked solutions — Frobenius $\mathrm{Frob}:\mathrm{Id}\Rightarrow\mathrm{Id}$ on $\mathbf{CRing}_p$

Solutions are numbered to match P1–P7 of §VI. Throughout, $p$ is prime, $\mathbf{CRing}_p$ is the category of commutative rings of characteristic $p$ (= commutative $\mathbb F_p$-algebras), morphisms are unital ring homomorphisms, and $\mathrm{Frob}_R(x)=x^p$.

---

## P1 — The freshman, made to sweat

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

## P2 — Naturality is the hom-law in disguise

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

## P3 — Find where the iso fails, twice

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

## P4 — The single "inverse Frobenius" is NOT natural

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

## P5 — Relative vs absolute Frobenius; the square that does not commute on the nose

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

## P6 — Compute the connecting map (Artin–Schreier)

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

## P7 — The Haskell honesty audit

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
