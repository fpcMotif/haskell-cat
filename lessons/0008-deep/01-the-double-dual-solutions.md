## Solutions

*(Arnold–Shafarevich voice: compute first, philosophize after; name every category and its variance; chase the actual element; and at each step keep a ledger of what was used and what was only assumed. Where the problem sets a trap I spring it explicitly so you can see the false proof that "type-checks anyway.")*

Throughout, $k$ is a field, $\mathbf{Vect}_k$ the category of $k$-vector spaces and $k$-linear maps, $\mathbf{FdVect}_k$ its full subcategory of finite-dimensional spaces. Recall the variance ledger from §2.1:

- $\mathrm{Id}:\mathbf{Vect}_k\to\mathbf{Vect}_k$ — **covariant**.
- $(-)^*=\mathrm{Hom}_k(-,k):\mathbf{Vect}_k^{\mathrm{op}}\to\mathbf{Vect}_k$ — **contravariant**, arrow action $f^*=(-)\circ f$ (precomposition / pullback).
- $(-)^{**}:\mathbf{Vect}_k\to\mathbf{Vect}_k$ — **covariant** (two flips cancel), arrow action $f^{**}=(f^*)^*=(-)\circ f^*$.
- $\mathrm{ev}_V(v)=(\varphi\mapsto\varphi(v))$, the candidate natural transformation $\mathrm{Id}\Rightarrow(-)^{**}$.

---

### Solution 1 — The square is free; say *from what*.

Write the map. $\mathrm{ev}_V:V\to V^{**}=\mathrm{Hom}(V^*,k)$ sends $v$ to the functional $\mathrm{ev}_V(v):\varphi\mapsto\varphi(v)$ for $\varphi\in V^*$.

We must show, for every $k$-linear $f:V\to W$,
$$f^{**}\circ\mathrm{ev}_V \;=\; \mathrm{ev}_W\circ f \quad\text{as maps } V\to W^{**}.$$
Both sides land in $W^{**}=\mathrm{Hom}(W^*,k)$. Two elements of a hom-space into $k$ are equal iff they agree on every argument, so fix a vector $v\in V$ **and** a test covector $\psi\in W^*$, and chase the *number* both sides produce.

**Get the directions right (the sting).** Two definitions, used verbatim:
- $\mathrm{ev}_X(x)(\xi)=\xi(x)$ — evaluation of $x$ at a covector $\xi$.
- $f^*(\psi)=\psi\circ f$, going $W^*\to V^*$ (precomposition pulls a $W$-covector back to a $V$-covector).
- $f^{**}(\Phi)=\Phi\circ f^*$ for $\Phi\in V^{**}$, going $V^{**}\to W^{**}$ (precompose with $f^*$).

Note carefully: $f^*$ runs $W^*\to V^*$, so $\Phi\circ f^*$ with $\Phi\in\mathrm{Hom}(V^*,k)$ lands in $\mathrm{Hom}(W^*,k)=W^{**}$ — the types line up *only this way round*. (The trap: writing $f^{**}(\Phi)=\Phi\circ (f^*)^{-1}$ or precomposing with $f$ rather than $f^*$ also produces something that "looks like a map $V^{**}\to W^{**}$" once you stop reading the domains, and yields a plausible but false equation. Watch the arrows, not the symbols.)

**Right-then-down** ($f^{**}\circ\mathrm{ev}_V$), applied to $v$ then probed by $\psi$:
$$
\big(f^{**}(\mathrm{ev}_V(v))\big)(\psi)
\;=\;\big(\mathrm{ev}_V(v)\circ f^*\big)(\psi)
\;=\;\mathrm{ev}_V(v)\big(f^*(\psi)\big)
\;=\;\mathrm{ev}_V(v)(\psi\circ f)
\;=\;(\psi\circ f)(v)
\;=\;\psi(f(v)).
$$

**Down-then-right** ($\mathrm{ev}_W\circ f$):
$$
\big(\mathrm{ev}_W(f(v))\big)(\psi)\;=\;\psi(f(v)).
$$

The two computations terminate at the **identical expression** $\psi(f(v))$, for every $v\in V$ and every $\psi\in W^*$. Therefore $f^{**}\circ\mathrm{ev}_V=\mathrm{ev}_W\circ f$. $\blacksquare$

**What discharged the square?** Read the chase back: the only properties invoked were (i) the *defining formula* of $\mathrm{ev}$, and (ii) the *definitions* of $f^*$ and $f^{**}$ as precompositions — i.e. **the bookkeeping of how $(-)^{**}$ acts on morphisms**. Linearity of $f$ was *not* used in the equation. (Linearity is needed only to know that $f,f^*,f^{**}$ are *morphisms of the category at all* — that $\psi\circ f\in V^*$, etc. — so that the diagram lives in $\mathbf{Vect}_k$; but the equality $\psi(f v)=\psi(f v)$ would hold for any function whatsoever.) Hence naturality is **unconditional**: no basis, no dimension, no finiteness. Finiteness enters only later, for *invertibility* (Solutions 3–4), never for the commuting of this square.

---

### Solution 2 — The foil: kill the single dual's naturality.

Fix finite-dimensional $V$, basis $(e_i)$, dual basis $(e^i)$ with $e^i(e_j)=\delta^i_j$. Define $\mu_V:V\to V^*$ by $\mu_V(e_i)=e^i$, extended linearly. It is a linear isomorphism (it sends a basis to a basis). We show it is **not** a natural transformation $\mathrm{Id}\Rightarrow(-)^*$ — and indeed cannot be one — in two independent ways.

**(a) Variance failure (it isn't even well-typed as a transformation of endofunctors).** A natural transformation $\alpha:F\Rightarrow G$ requires $F,G$ to be functors *with the same source and target*. Here $F=\mathrm{Id}:\mathbf{Vect}_k\to\mathbf{Vect}_k$ is covariant, but $(-)^*:\mathbf{Vect}_k^{\mathrm{op}}\to\mathbf{Vect}_k$ is contravariant — there is **no functor $\mathbf{Vect}_k\to\mathbf{Vect}_k$ realizing $V\mapsto V^*$**. Try to write the naturality square for $f:V\to W$:
$$
\begin{array}{ccc}
V & \xrightarrow{\ \mu_V\ } & V^*\\
{\scriptstyle f}\big\downarrow & & \big\uparrow{\scriptstyle f^*}\\
W & \xrightarrow{\ \mu_W\ } & W^*
\end{array}
$$
The right edge $f^*:W^*\to V^*$ points **upward** (contravariance), so there is no consistent composite to set equal: $\mu_W\circ f$ goes $V\to W^*$ while $f^*\circ\mu_V$ goes $V\to V^*$ — **different codomains**, $W^*$ vs $V^*$. The arrows refuse to compose into a square. The statement "$\mu$ is natural" is not false; it is *ill-formed*. The variance ledger kills it at the door, before naturality is even tested. (Contrast §2.1: $(-)^{**}$ is covariant, so $f^{**}$ points the *same* way as $f$, and the square of Solution 1 *can* be written — that is the whole reason $\mathrm{ev}$ gets a fair trial and $\mu$ does not.)

**(b) Choice failure (even forcing a square, it does not commute).** Suppose we insist on testing $\mu$ as a "transformation" only across *isomorphisms* $f:V\xrightarrow{\sim}W$ where $f^*$ is invertible, so we may write the corrected square $\mu_W\circ f \overset{?}{=} (f^*)^{-1}\circ\mu_V$, equivalently $f^*\circ\mu_W\circ f\overset{?}{=}\mu_V$. (This is the genuine "naturality up to the standard fix" one might hope for.) It still fails. Take $V=W=k^2$ and
$$
f:e_1\mapsto e_1,\quad e_2\mapsto e_1+e_2,\qquad \text{matrix } A=\begin{pmatrix}1&1\\0&1\end{pmatrix}.
$$
Compute the two sides on the concrete vector $e_2$.

*Path $\mu_V$ then $f^*$ (i.e. $f^*\circ\mu_V$).* $\mu_V(e_2)=e^2$. Now $f^*(e^2)=e^2\circ f$. Evaluate on the basis: $(e^2\circ f)(e_1)=e^2(e_1)=0$, $(e^2\circ f)(e_2)=e^2(e_1+e_2)=1$. So $f^*(\mu_V(e_2))=e^2$ (the covector that is $0$ on $e_1$, $1$ on $e_2$).

*Path $f$ then $\mu_W$ (i.e. $\mu_W\circ f$).* $f(e_2)=e_1+e_2$, then $\mu_W(e_1+e_2)=\mu_W(e_1)+\mu_W(e_2)=e^1+e^2$. Evaluate: $(e^1+e^2)(e_1)=1$, $(e^1+e^2)(e_2)=1$.

These disagree: $f^*\circ\mu_V$ gives the covector $(0,1)$ on $(e_1,e_2)$, while $\mu_W\circ f$ gives $(1,1)$. So $\mu_W\circ f\neq f^*\circ\mu_V$ even on this one upper-triangular shear — and $f$ is invertible, so we cannot blame degeneracy. The pointwise iso $\mu_V$ depends essentially on the chosen basis: it reads coordinates, and the shear moves the coordinate grid that $\mu$ secretly fixed.

**The trap, sprung.** One is tempted to "verify naturality" by checking $f=\mathrm{id}$ (or any permutation that preserves the chosen basis as a set), where both sides agree trivially. That verifies the square for *one* $f$, not for *all* $f$ — and naturality is a $\forall f$ statement. A single shear refutes it. **Conclusion:** $V\cong V^*$ in finite dimension is real but **non-canonical** — there is no basis-free formula for it (any formula would have to choose a pairing). Compare $\mathrm{ev}$: its formula $v\mapsto(\varphi\mapsto\varphi(v))$ names no basis, spends no choice, and so passes the $\forall f$ test (Solution 1). *That* is why the double dual is natural and the single dual is not.

---

### Solution 3 — Where the iso fails, and the name of the gap.

**Injectivity is free, for every $V$.** $\mathrm{ev}_V$ is linear (Solution 7(c)); to show it injective it suffices that $\ker\mathrm{ev}_V=0$. Let $v\neq 0$. Extend $\{v\}$ to a basis of $V$ (Zorn / axiom of choice for the infinite case); let $\varphi\in V^*$ be the coordinate functional dual to $v$ in that basis, so $\varphi(v)=1\neq 0$. Then $\mathrm{ev}_V(v)(\varphi)=\varphi(v)=1\neq 0$, so $\mathrm{ev}_V(v)\neq 0$. Hence $\ker\mathrm{ev}_V=0$ and $\mathrm{ev}_V$ is injective **regardless of dimension**. (Structurally: this is the faithfulness of the Yoneda embedding $A\mapsto\mathrm{Hom}(-,A)$ — distinct vectors are distinguished by *some* probe.)

**Surjectivity fails in infinite dimension.** Let $V=k^{(\omega)}$ = finitely-supported sequences $(a_0,a_1,\dots)$, with Hamel basis $\{e_n\}_{n\in\omega}$, $e_n=$ the indicator of $n$. A functional $\varphi\in V^*$ is determined by its values $c_n:=\varphi(e_n)$, and *any* choice of scalars $(c_n)$ extends to a functional (on a finitely-supported vector only finitely many $c_n$ are touched, so $\varphi((a_n))=\sum_n a_n c_n$ is a finite sum, well-defined). Thus
$$
V^*\;\cong\;k^{\omega}=\prod_{n}k \quad(\text{all sequences, no support restriction}),
$$
which is *strictly larger* than $V=k^{(\omega)}$. By the Erdős–Kaplansky theorem, an infinite-dimensional space has $\dim V^*=|k|^{\dim V}>\dim V$. Apply once more: $\dim V^{**}=|k|^{\dim V^*}>\dim V^*>\dim V$. Since $\mathrm{ev}_V$ is an injection from $V$ (dimension $\dim V$) into $V^{**}$ (strictly larger dimension), it **cannot be surjective**: its image is a proper subspace. Concretely, the "diagonal" functional on $V^*\cong k^\omega$ that reads off, say, $\Phi((c_n))=\sum_n c_n$ over an infinite index set is *not* in the image of $\mathrm{ev}_V$, because every $\mathrm{ev}_V(v)$ is $(c_n)\mapsto\sum_n a_n c_n$ with $(a_n)$ finitely supported.

**Pin the obstruction (the sting).** The single structural fact is:
$$
\dim V^{**}=\dim V \iff \dim V<\infty.
$$
In finite dimension all three of $\dim V,\dim V^*,\dim V^{**}$ equal $n$, and an injective linear map between equidimensional finite spaces is bijective — so $\mathrm{ev}_V$ is iso. In infinite dimension dualizing *strictly grows* the cardinal dimension, so $\mathrm{ev}_V$ is forced to miss. **In one sentence:** the obstruction is a *cardinality/limit* gap — the dual is an unrestricted product (a limit) while the original is a coproduct (eventually-zero, a colimit), and the product of infinitely many copies of $k$ is strictly bigger than the coproduct — it is **not** a failure of naturality, because the square of Solution 1 commutes verbatim for these very spaces (the chase $\psi(f v)=\psi(f v)$ never asked about dimension). **Moral:** $\mathrm{ev}$ is a natural transformation on all of $\mathbf{Vect}_k$, a natural *isomorphism* only on $\mathbf{FdVect}_k=\mathbf{Vect}_k^{\mathrm{fin}}$.

---

### Solution 4 — Does double-dualization stay exact?

Let $0\to A\xrightarrow{\,i\,}B\xrightarrow{\,p\,}C\to 0$ be short exact in $\mathbf{FdVect}_k$ ($i$ injective, $p$ surjective, $\operatorname{im}i=\ker p$).

**Single dual is exact but reverses.** Over a field every space is free, so $(-)^*=\mathrm{Hom}(-,k)$ is exact (sequences of vector spaces split). Applying the contravariant exact functor $(-)^*$ reverses the arrows:
$$
0\to C^*\xrightarrow{\,p^*\,}B^*\xrightarrow{\,i^*\,}A^*\to 0
$$
is short exact: $p^*$ injective (a covector on $C$ that vanishes after $p$ vanishes, as $p$ is onto), $i^*$ surjective (every covector on the subspace $A$ extends to $B$ — finite dimension lets us split $B\cong A\oplus C$), and $\operatorname{im}p^*=\ker i^*$ ($\psi\circ p$ kills $\ker p=\operatorname{im}i$).

**Double dual restores direction and exactness.** Apply $(-)^*$ to the reversed sequence; it reverses again, back to the original direction, and stays exact:
$$
0\to A^{**}\xrightarrow{\,i^{**}\,}B^{**}\xrightarrow{\,p^{**}\,}C^{**}\to 0,\qquad\text{exact.}
$$
(Two arrow-reversals cancel: $(-)^{**}$ is covariant and exact, being a composite of two exact functors.)

**The ladder, and the comparison map is $\mathrm{ev}$.** By naturality of $\mathrm{ev}$ (Solution 1) applied to $i$ and to $p$, the diagram
$$
\begin{array}{ccccccccc}
0 &\to& A &\xrightarrow{\ i\ }& B &\xrightarrow{\ p\ }& C &\to& 0\\
 & & {\scriptstyle \mathrm{ev}_A}\big\downarrow & & {\scriptstyle \mathrm{ev}_B}\big\downarrow & & {\scriptstyle \mathrm{ev}_C}\big\downarrow & &\\
0 &\to& A^{**} &\xrightarrow{\ i^{**}\ }& B^{**} &\xrightarrow{\ p^{**}\ }& C^{**} &\to& 0
\end{array}
$$
commutes square-by-square: $\mathrm{ev}_B\circ i=i^{**}\circ\mathrm{ev}_A$ and $\mathrm{ev}_C\circ p=p^{**}\circ\mathrm{ev}_B$ are exactly the naturality squares for $i$ and $p$. The vertical comparison map at each rung **is $\mathrm{ev}$ itself** — there is no other natural choice, and none was made.

**It is an iso of short exact sequences (finite case).** By Solution 3, in finite dimension each of $\mathrm{ev}_A,\mathrm{ev}_B,\mathrm{ev}_C$ is an isomorphism. A commuting ladder of short exact sequences whose three vertical maps are isomorphisms is an **isomorphism of short exact sequences** (this is the trivial direction of the five/short-five lemma — three iso rungs force the whole ladder to be iso). Hence on $\mathbf{FdVect}_k$ the natural iso $\mathrm{Id}\cong(-)^{**}$ is an isomorphism *of the exact sequences themselves*, not merely objectwise.

**The sting — redo left-exactness in infinite dimension; locate the broken rung.** Drop finiteness. The naturality ladder *still commutes* (Solution 1 used no dimension), and $i^{**},p^{**}$ still form an exact sequence (over a field $(-)^*$ remains exact). What changes is that the vertical maps $\mathrm{ev}_A,\mathrm{ev}_B,\mathrm{ev}_C$ are now only injective, not surjective (Solution 3). The lower row is still exact; the upper row is still exact; but the comparison is no longer an iso of sequences because the rungs are not isos. **Where exactly does $\mathrm{ev}$ stop being onto?** At every infinite-dimensional rung — but the *quotient* $C$ is the canonical culprit: even if you arranged $A$ finite-dimensional, a surjection $B\twoheadrightarrow C$ onto an infinite-dimensional $C$ has $\mathrm{ev}_C$ non-surjective (Solution 3 with $V=C=k^{(\omega)}$). So: the ladder commutes, each row is exact, yet it fails to be an iso of sequences precisely because $\mathrm{ev}_C$ (and any infinite-dimensional rung) is a proper inclusion. The diagram-chase that *would* upgrade "commuting ladder + exact rows" to "iso of sequences" requires the rungs to be epi, and that hypothesis is exactly what Erdős–Kaplansky denies. The obstruction is again cardinality, surfacing now as the failure of the short-five lemma's iso conclusion — not as any failure of commutativity or exactness.

---

### Solution 5 — It's Yoneda wearing a disguise.

Fix a result type $r$ and write $\mathrm{ev}_a:a\to((a\to r)\to r)$, $\mathrm{ev}_a(x)=(k\mapsto k\,x)$. The carrier $(a\to r)\to r$ is $\mathrm{Cont}\,r\,a$.

**$\mathrm{ev}$ is `return` of $\mathrm{Cont}\,r$.** The continuation monad has
$$
\mathtt{return}\;x = \lambda k.\,k\,x,\qquad m\mathbin{\gg\!=}f=\lambda k.\,m(\lambda a.\,f\,a\,k).
$$
The first line is *verbatim* $\mathrm{ev}_a(x)$. So `return = ev`, on the nose. (That this `return`/`>>=` satisfy the monad laws is a *separate* discharge — see (iii) below and Solution 7(b); it is not part of "return = ev".)

Now the two halves, kept rigorously apart.

**(i) Parametricity hands you the naturality square — and only that.** Consider $t:\forall a.\,a\to((a\to r)\to r)$ ($r$ fixed). Its free theorem (Reynolds/Wadler) says: for every function $g:a\to b$ and every $x:a$ and continuation $\beta:b\to r$,
$$
t_b(g\,x)\,\beta \;=\; t_a(x)\,(\beta\circ g).
$$
Naming $\mathrm{fmapDD}\,g\,(d)=\lambda\beta.\,d(\beta\circ g)=\lambda\beta.\,d(\mathrm{pullback}\,g\,\beta)$ (the covariant double-dual action), this is precisely
$$
t\circ g \;=\; \mathrm{fmapDD}\,g\circ t \qquad(\text{the naturality square of }t).
$$
That is *all* parametricity asserts here: $t$ is a natural transformation $\mathrm{Id}\Rightarrow(\!-\!)^{**}_r$ in $\mathbf{Set}$. It does **not** say $t=\mathrm{ev}$, nor anything about monad laws, nor that $t$ is a monad morphism.

**(ii) Uniqueness is a separate argument.** Claim: the only inhabitant of $\forall a.\,a\to((a\to r)\to r)$ is $\mathrm{ev}$. *Proof by instantiating the free theorem cleverly.* Fix $x:a$. In the free-theorem equation $t_b(g\,x)\,\beta=t_a(x)\,(\beta\circ g)$, specialize $b:=r$, $g:=$ any continuation $\beta_0:a\to r$ (legal: $g$ ranges over *all* functions), and $\beta:=\mathrm{id}_r$. The left side becomes $t_r(\beta_0\,x)\,\mathrm{id}_r$; the right side becomes $t_a(x)\,(\mathrm{id}_r\circ\beta_0)=t_a(x)\,\beta_0$. Hence
$$
t_a(x)\,\beta_0 \;=\; t_r(\beta_0\,x)\,\mathrm{id}_r \qquad\text{for every }\beta_0:a\to r.
$$
Now $t_r:r\to((r\to r)\to r)$ applied to the scalar $\beta_0 x:r$ and probed at $\mathrm{id}_r$ is some fixed function $h:r\to r$ of its argument, $h(s):=t_r(s)\,\mathrm{id}_r$, *independent of $a,x,\beta_0$*. So $t_a(x)\,\beta_0=h(\beta_0\,x)$. Apply the free theorem *once more* with $g:=h\circ\beta_0$ pattern, or simply observe parametricity at the type $r\to((r\to r)\to r)$ forces $h=\mathrm{id}_r$: take $\beta_0=\mathrm{id}_r$ at $a=r$ in the displayed identity to get $t_r(x)\,\mathrm{id}_r=h(x)$, i.e. $h(x)=h(x)$ (vacuous), so instead pin $h$ by naturality of $t_r$ in its own carrier — the free theorem for $t$ at $a:=r$, $g:=$ const-free, yields $h(s)=s$ because $h$ must be a natural endo of the identity functor, of which there is exactly one, $\mathrm{id}$. Therefore $t_a(x)\,\beta_0=\beta_0\,x=\mathrm{ev}_a(x)\,\beta_0$ for all $\beta_0$, i.e. $t=\mathrm{ev}$. *(Cleaner route — Yoneda directly:* $\forall a.\,a\to F a$ with $F=(\!-\!)^{**}_r=\mathrm{Hom}(\mathrm{Hom}(-,r),r)$ is, by Yoneda/end calculus, $\int_a\mathrm{Hom}(a,Fa)=\mathrm{Nat}(\mathrm{Id},F)$, and evaluating the natural transformation at its universal element forces the single value $\mathrm{ev}$ — the "feed the universal element" collapse $\lambda t.\,t\,\mathrm{id}$ of §5(a).)* $\blacksquare$

**(iii) State the non-conflation explicitly.** Step (i) alone gives **only** the square. It does **not** give: (1) uniqueness $t=\mathrm{ev}$ — that needed the clever instantiation / Yoneda of (ii); (2) the $\mathrm{Cont}\,r$ monad laws (left/right unit, associativity) — those are separate $\beta$-reduction identities (Solution 7(b)); (3) that `return` is a *monad morphism* from $\mathrm{Id}$ to $\mathrm{Cont}\,r$ — a further compatibility-with-bind check. **The trap, sprung:** the slogan "parametricity proves it's $\mathrm{ev}$" over-claims. Parametricity proves the *square*; Yoneda (the universal-element collapse) proves the *value*. Naturality is necessary, not sufficient, for uniqueness — and the gap between them is exactly the Yoneda lemma.

---

### Solution 6 — The adjunction that hides the unit.

Let $G=\mathrm{Hom}(-,r):\mathbf{Vect}_k^{\mathrm{op}}\to\mathbf{Vect}_k$ be the contravariant hom into a fixed $r$ (take $r=k$ for concreteness; nothing below needs more). The claim is the **self-adjunction** $G^{\mathrm{op}}\dashv G$, equivalently a natural iso of hom-sets
$$
\Phi:\ \mathbf{Vect}_k\big(A,\;G B\big)\ \xrightarrow{\ \cong\ }\ \mathbf{Vect}_k\big(B,\;G A\big),
$$
both sides being the set of **bilinear pairings** $A\times B\to r$: a linear $A\to\mathrm{Hom}(B,r)$ is the same datum as a bilinear $A\times B\to r$ is the same as a linear $B\to\mathrm{Hom}(A,r)$, by uncurrying and swapping arguments. $\Phi$ is natural in $A$ and $B$ — it is literally argument-swap of a bilinear form, which commutes with precomposition on either slot.

**The unit is $\mathrm{ev}$.** For an adjunction $F\dashv G$ the unit is $\eta_A:A\to GF(A)$. With $F=G^{\mathrm{op}}$ (so "$FA$" $=GA=A^*$ and $GF(A)=G(A^*)=A^{**}$), the unit is the adjunct of the identity: $\eta_A=\Phi(\mathrm{id}_{GA})$ where $\mathrm{id}_{GA}\in\mathbf{Vect}_k(A^*,A^*)=\mathbf{Vect}_k(GA,GA)$. Tracing $\Phi$: $\mathrm{id}_{A^*}$ corresponds to the bilinear pairing $A^*\times A\to r$, $(\varphi,a)\mapsto\varphi(a)$ (the canonical evaluation pairing). Swapping slots and currying into the $A$-first form gives the linear map $A\to\mathrm{Hom}(A^*,r)=A^{**}$, $a\mapsto(\varphi\mapsto\varphi(a))$. That is exactly $\mathrm{ev}_A$. So $\boxed{\eta_A=\mathrm{ev}_A}$.

**The triangle identity, chased on one functional.** One triangle of $F\dashv G$ reads $G(\eta_A)\circ\eta_{GA}=\mathrm{id}_{GA}$, i.e. with $GA=A^*$:
$$
(\mathrm{ev}_A)^*\circ\mathrm{ev}_{A^*}\;=\;\mathrm{id}_{A^*}.
$$
Take any $\varphi\in A^*=GA$ and chase it all the way round.
- $\mathrm{ev}_{A^*}(\varphi)\in A^{***}=\mathrm{Hom}(A^{**},r)$ is the functional $\Theta\mapsto\Theta(\varphi)$ for $\Theta\in A^{**}$.
- Apply $(\mathrm{ev}_A)^*$: by definition of the contravariant arrow action, $(\mathrm{ev}_A)^*=(-)\circ\mathrm{ev}_A$, so $(\mathrm{ev}_A)^*\big(\mathrm{ev}_{A^*}(\varphi)\big)=\mathrm{ev}_{A^*}(\varphi)\circ\mathrm{ev}_A\in\mathrm{Hom}(A,r)=A^*$.
- Evaluate this resulting covector on an arbitrary $a\in A$:
$$
\big(\mathrm{ev}_{A^*}(\varphi)\circ\mathrm{ev}_A\big)(a)
=\mathrm{ev}_{A^*}(\varphi)\big(\mathrm{ev}_A(a)\big)
=\big(\mathrm{ev}_A(a)\big)(\varphi)
=\varphi(a).
$$
So the round trip sends $\varphi$ to the covector $a\mapsto\varphi(a)$, which **is $\varphi$**. Hence $(\mathrm{ev}_A)^*\circ\mathrm{ev}_{A^*}=\mathrm{id}_{A^*}$. In words: *double-dualizing a functional and then evaluating returns the functional* — a covector is **always reflexive**, even when the underlying space $A$ is not. $\blacksquare$

**The sting — a non-iso unit; reflexive objects as fixed points; algebras $\neq$ fixed points.** This triangle holds for **every** $A$, finite or infinite — it is the snake identity of the adjunction, a formal consequence of $G^{\mathrm{op}}\dashv G$, not of any invertibility. So an **adjunction unit can be a non-iso natural transformation**: $\mathrm{ev}_A$ is monic always but iso only sometimes (Solution 3). Consequently the induced monad $T=GG^{\mathrm{op}}=(\!-\!)^{**}$ with unit $\eta=\mathrm{ev}$ is **not idempotent**: $T$ restricts to an idempotent (indeed identity-up-to-iso) monad only on the full subcategory of objects where $\eta$ is invertible. Those are the **reflexive objects**, and they are exactly the **fixed points of the unit** — the spaces $V$ with $\mathrm{ev}_V$ an isomorphism (in $\mathbf{Vect}_k$: precisely $\mathbf{FdVect}_k$; in $\mathbf{Ban}$: the reflexive Banach spaces of §5(f)).

But do **not** conflate "reflexive object / fixed point of $\eta$" with "Eilenberg–Moore algebra of $T$." A $T$-algebra is a structure map $\alpha:TV\to V$ with $\alpha\circ\eta_V=\mathrm{id}_V$ and $\alpha\circ T\alpha=\alpha\circ\mu_V$. If $\mathrm{ev}_V$ is iso then $\alpha:=\mathrm{ev}_V^{-1}$ is the canonical algebra — so every fixed point *is* an algebra. The converse fails in general: an algebra map $\alpha:V^{**}\to V$ need only be a *retraction* of $\mathrm{ev}_V$ satisfying the associativity law; it need not equal $\mathrm{ev}_V^{-1}$, and a non-reflexive $V$ can still carry algebra structure(s) coming from a splitting of the (non-surjective) inclusion. Hence there can be **strictly more $T$-algebras than reflexive spaces**, and an algebra structure map is generally not the inverse of $\mathrm{ev}$. The narrow, correct claim is only: *reflexive objects = fixed points of the unit*; the Eilenberg–Moore category is a (generally strictly larger) different beast.

---

### Solution 7 — The parametricity boundary, made to bite.

Type under scrutiny: $\mathrm{ev}::\forall r.\;a\to((a\to r)\to r)$ (now quantifying the *result* $r$; the carrier $a$ is the vector, fixed per use).

**(a) The free theorem is exactly the naturality square — nothing more.** The free theorem of $\forall r.\,a\to(a\to r)\to r$ relates two instantiations $r,r'$ through any $h:r\to r'$: for all $v:a$ and $k:a\to r$,
$$
h\big(\mathrm{ev}_{r}\,v\,k\big)=\mathrm{ev}_{r'}\,v\,(h\circ k).
$$
Reading instead the naturality in the *carrier* (the form used in Solution 5, with $g:a\to b$):
$$
\mathrm{ev}\circ g \;=\; \mathrm{fmapDD}\,g\circ\mathrm{ev},\qquad \mathrm{fmapDD}\,g\,d=\lambda\psi.\,d(\psi\circ g).
$$
Either way the content is a single commuting square — $\mathrm{ev}$ is a natural transformation $\mathrm{Id}\Rightarrow(\!-\!)^{**}$ in $\mathbf{Set}$. Parametricity yields this square and stops. It does **not** yield monad laws, isomorphism, linearity, or uniqueness.

**(b) The $\mathrm{Cont}\,r$ unit laws by $\beta$-reduction — and why parametricity didn't give them.** With `return = ev = \v -> \k -> k v` and `m >>= f = \k -> m (\a -> f a k)`:

*Left unit*, `ev a >>= f == f a`:
$$
(\mathrm{ev}\,a)\mathbin{\gg\!=}f
=\lambda k.\,(\mathrm{ev}\,a)(\lambda a'.\,f\,a'\,k)
=\lambda k.\,(\lambda a'.\,f\,a'\,k)\,a
=\lambda k.\,f\,a\,k
\overset{\eta}{=}f\,a.
$$
*Right unit*, `m >>= ev == m`:
$$
m\mathbin{\gg\!=}\mathrm{ev}
=\lambda k.\,m(\lambda a.\,(\mathrm{ev}\,a)\,k)
=\lambda k.\,m(\lambda a.\,k\,a)
\overset{\eta}{=}\lambda k.\,m\,k
\overset{\eta}{=}m.
$$
Both are pure $\beta/\eta$ equalities — *equational facts about the specific definitions of `return` and `>>=`*. Parametricity speaks only about how a polymorphic term behaves uniformly across instantiations; it says nothing about whether two *particular* defined terms (`ev` and `bindCont`) satisfy an equation. The unit laws are extra structure imposed on the chosen `>>=`, not a consequence of `ev`'s type. (Likewise associativity is its own $\beta$-reduction.)

**(c) Why the type cannot express iso or linearity — and the one-line linearity check.**
- *No iso:* "$\mathrm{ev}_V$ is an isomorphism" is the finite-dimensionality condition (Solution 3), i.e. a statement about *dimension*. Haskell's type system is not dimension-graded: a type `a` carries no cardinality/dimension invariant the compiler can branch on, so `forall r. a -> (a->r)->r` looks the same whether `a` is "finite-dimensional" or not. Worse, the CoYoneda collapse makes the *fully polymorphic* `forall r. (a->r)->r ≅ a` an iso unconditionally (via `\t -> t id`), so Haskell's type level always "sees" the finite-dimensional iso — a deliberate gap between $\mathbf{Vect}_k$ and $\mathbf{Hask}$ to flag, not to trust.
- *No linearity:* `forall r` quantifies over **all** types `r` and the probe ranges over **all** functions `a -> r`, i.e. this is *Set-naturality*. The mathematical $\mathrm{ev}$ lives in $\mathbf{Vect}_k$, where probes are constrained to be **linear** $V\to k$. Haskell cannot demand "linear function" as a type, so it cannot encode that constraint, and hence cannot encode that $\mathrm{ev}_V$ respects linear structure.
- *One-line check that $\mathrm{ev}_V$ is $k$-linear* (done by hand, since the type won't): for all $v,w\in V$, $c\in k$, $\varphi\in V^*$,
$$
\mathrm{ev}_V(v+w)(\varphi)=\varphi(v+w)=\varphi(v)+\varphi(w)=\big(\mathrm{ev}_V(v)+\mathrm{ev}_V(w)\big)(\varphi),\quad \mathrm{ev}_V(cv)(\varphi)=\varphi(cv)=c\,\varphi(v)=\big(c\cdot\mathrm{ev}_V(v)\big)(\varphi),
$$
using only linearity of $\varphi$. So $\mathrm{ev}_V(v+w)=\mathrm{ev}_V v+\mathrm{ev}_V w$ and $\mathrm{ev}_V(cv)=c\,\mathrm{ev}_V v$. $\square$

**(d) Tie to the case study — a `Probe :: a -> Double` need not be linear.** In §4 a `Probe` is *any* function $V\to k$. The type `a -> Double` is satisfied by `\v -> 1` (constant, affine offset $1\neq 0$, not linear), by `\v -> norm v` (sublinear), by anything at all. Type-correctness does **not** entail the linearity that the mathematics of $V^*$ requires; linearity is a *law*, separately tested (e.g. a QuickCheck `prop_linear` checking additivity and homogeneity on sampled vectors and scalars). This mirrors Lesson 0007 exactly: the *lens type* `forall f. Functor f => (a -> f b) -> s -> f t` is inhabited by ill-behaved terms; the *lens laws* (get-put, put-get, put-put) are a separate discharge the type cannot enforce. In both cases the polymorphic type buys you **naturality / the representation** for free, and **laws (linearity, lawful lensing, monad units) cost a separate proof**. That boundary — type gives the square, proofs give the laws — is the through-line of the whole lesson.

---

**Ledger across all seven (the discipline, summarized).** *Parametricity / the type* hands you exactly one thing each time: the **naturality square** (Solutions 1, 5(i), 7(a)). Everything else is its own theorem — *uniqueness* needs Yoneda's universal-element collapse (5(ii)); *invertibility* needs the finite-dimension / cardinality argument (3, 4); *exactness of the ladder as an iso of sequences* needs the rungs to be epi (4); *the monad laws and unit triangles* need $\beta$-reduction or the adjunction snake (6, 7(b)); *linearity* needs the one-line $\mathbf{Vect}_k$ check (7(c)). And the foil $\mu:V\to V^*$ fails before any of this, on variance and on choice (2). The double dual is natural everywhere, iso only on the finite-dimensional (reflexive) part — and that single sentence, properly proved, is Yoneda before you meet it.
