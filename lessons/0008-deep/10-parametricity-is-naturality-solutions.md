# Solutions — Parametricity is Naturality (§vi Problems 1–7)

*Worked in the Arnold–Shafarevich voice: chase the element, name the category, fence off what the type does not buy. Every "free" claim is the collapse of Reynolds' relational theorem at a chosen relation; every law that needs its own induction is flagged as such.*

---

## Solution 1 — The warm-up that is secretly the whole course

**Setup.** Let `r :: forall a. [a] -> [a]` be *any* closed term. We are forbidden to look at its body; we have only its type.

**Deriving the free theorem (Wadler's recipe, §ii.3).**
Read the type as a relation (Reynolds, §ii.2). Introduce one relation variable `S ⊆ A × A'` for the bound `a`. The abstraction theorem says `r` is related to itself:
$$ r_A \;\big(\,\mathcal R[\![[a]\to[a]]\!]_{a\mapsto \mathcal S}\,\big)\; r_{A'}. $$
Unfold the arrow clause: for all `xs :: [A]`, `xs' :: [A']`,
$$ xs \;\mathcal R[\![[a]]\!]_{\mathcal S}\; xs' \;\Longrightarrow\; r_A\,xs \;\mathcal R[\![[a]]\!]_{\mathcal S}\; r_{A'}\,xs'. $$
Now **specialize `S` to the graph of a function** `f :: A -> A'`, i.e. `S = {(x, f x)}`. The list-relation `R[[a]]_{graph f}` holds of `(xs, xs')` iff `xs` and `xs'` have equal length and corresponding elements are graph-related, i.e. `xs' = map f xs`. (List is covariant; graph-relatedness at `[a]` is exactly `map f`.) So the implication becomes:
$$ xs' = \mathtt{map}\,f\,xs \;\Longrightarrow\; r_{A'}\,xs' = \mathtt{map}\,f\,(r_A\,xs). $$
Substituting `xs' = map f xs`:
$$ r_{A'}\,(\mathtt{map}\,f\,xs) = \mathtt{map}\,f\,(r_A\,xs)\quad\text{for all } xs, $$
which is precisely, point-free,
$$ \boxed{\;\mathtt{map}\,f \circ r \;=\; r \circ \mathtt{map}\,f\;} \qquad \text{for every } f:A\to B. $$

**The natural transformation produced.** Source functor `L = []` (the list endofunctor); target functor `L = []`; both are the **same covariant endofunctor** `Hask -> Hask`, with `L f = map f`, satisfying `map id = id`, `map (g.f) = map g . map f`. So `r` is a component family `r_A : L A -> L A`, i.e. a natural transformation
$$ r : \mathsf L \Rightarrow \mathsf L \quad\text{in } [\mathbf{Hask},\mathbf{Hask}]. $$
The square is the abstraction theorem at `graph(f)` — §ii.2, CTFP §1.10. No induction on `r`'s code touched.

**The sting — naturality does not pin down `r`.** The type `forall a. [a] -> [a]` is inhabited by *many* genuinely different terms, all of which are natural `[] ⇒ []` because they all satisfy the boxed square (the square is free for *each* of them). Two genuinely different inhabitants:

- `reverse` — reverses; on `[1,2,3]` gives `[3,2,1]`.
- `id` — identity; on `[1,2,3]` gives `[1,2,3]`.

These are distinct functions (`reverse [1,2,3] ≠ id [1,2,3]`), yet **both** satisfy `map f . r = r . map f`. (A third, `const []`, is also natural — `map f . const [] = const [] = const [] . map f` — and a fourth, `tail`, and `take 3`, etc.) Naturality is one commuting square *about one `r` at a time*; it never selects among the family.

**The extra data needed to recover `r` uniquely.** A natural transformation `[] ⇒ []` is *not* unique — there is a proper set of them. The category-theoretic fact (the hint): natural transformations `[] ⇒ []` are in bijection with the elements of `[Nat]` — equivalently, with **functions `ℕ -> [ℕ]` that are "downward closed in index"**; concretely, by Yoneda-style reasoning every natural `t : [] ⇒ []` is determined by its action on the generic list `[0,1,…,n-1]` for each `n`, and `t` must be a "shape-only" rearrangement-with-repetition of positions. So:

> **One line:** to recover `r` uniquely you must give, **for each length `n`, the position-list `r` applies to `[0..n-1]`** — i.e. an element of the end $\int_a \mathbf{Hask}([a],[a]) = \mathrm{Nat}([],[]) \cong \prod_n [n]^{\mathbb N}$-style position data (a natural family of index reorderings). Naturality gives that `r` *is* such a family; it does not tell you *which* one.

**What parametricity gave vs. what it did not.** *Gave:* the square, for free, for every inhabitant. *Did not give:* uniqueness, involutivity, length-preservation-as-an-equation (the last is a *relational* — not naturality — consequence, see Solution 6/§ii.4).

---

## Solution 2 — The contravariant trap

**Setup.** Fix a result type `r`. Define `Op r a = a -> r`. On morphisms, `Op r` is **contravariant**: a function `f : A -> B` induces
$$ \mathtt{contramap}\,f \;=\; (\_\circ f) \;:\; (B\to r)\;\longrightarrow\;(A\to r),\qquad k \mapsto k\circ f. $$
(Note the direction: `f : A->B` but the induced map goes `Op r B -> Op r A`. That is the whole point.) Consider
$$ s :: \forall a.\,(a\to r)\to(a\to r), \qquad s : \mathsf{Op}_r \Rightarrow \mathsf{Op}_r. $$

**What parametricity gives (the relational derivation).** Introduce `S ⊆ A × B`, specialize to `graph(f)`, `f : A -> B`. The relational reading of `a -> r` at `graph f`: two functions `k_A : A -> r`, `k_B : B -> r` are related iff for all `x`, related inputs give equal outputs, i.e. `k_A x = k_B (f x)`, i.e.
$$ k_A = k_B \circ f. $$
(Because the result type `r` is constant, its relation is equality; the arrow clause forces `k_A x = k_B (f x)`.) The free theorem for `s` (arrow of arrows) says: related inputs to related outputs. So if `k_A = k_B ∘ f` then `s_A k_A = (s_B k_B) ∘ f`. Writing `k_B = g : B -> r` and `k_A = g ∘ f`:
$$ \boxed{\;s_A(g\circ f)\;=\;(s_B\,g)\circ f\;}\qquad (f \text{ on the } \textbf{inside}). $$

**Explicit element-chase confirming precomposition, and refuting the naive law.** Take `r = Bool`. Take
$$ s = \text{the identity endo on } \mathsf{Op}_r:\quad s_A\,(k) = k. $$
(`s :: forall a. (a -> Bool) -> (a -> Bool)`, `s k = k`. Parametric, trivially.) Take `f : A -> B`, concretely `A = B = Int`, `f = (+1)`. Take `g : Int -> Bool`, `g = even`.

- *Precomposition law (correct):* `s_A (g ∘ f) = g ∘ f = even ∘ (+1)`. RHS `(s_B g) ∘ f = even ∘ (+1)`. Chase a point: at `x = 3`, both give `even (3+1) = even 4 = True`. ✔ Equal as functions.
- *Naive covariant law (FALSE):* the naive law would read `s_B (g) = (s_A ?) ` with `f` on the **outside**, e.g. the bogus claim `s_B(g) ∘ f =? s_A(g) ` *no* — make it sharp: the naive covariant naturality square for a *covariant* functor would demand
$$ \text{(naive)}\quad s_B(g)\;=\; \big(s_A(g\circ f)\big)\circ f^{-1}\ \text{-style, i.e. } \mathtt{map}\,f\text{-on-the-outside}. $$
Concretely the naive claim is `(map-outside): s_B(g) = post-compose`, asserting `s` commutes with `f` placed **after**: `f ∘ s_A(g) =? s_B(f ∘ g)`-shaped. Pick a non-identity `s` to expose it. Let
$$ s_A(k) = \lambda x.\ k\,x \;\text{(still identity)}, \quad g = even,\ f=(+1). $$
The would-be covariant law `s_A(g) ∘ f = s_B(g ∘ f)`? LHS `even ∘ (+1)` at `3` = `True`; RHS `s_B(even ∘ (+1))` at `3` = `even(3+1)=True`. That coincides because `s` is identity. To **break** the naive law we need an `s` that actually moves data through the contravariant slot, e.g.
$$ s_A(k) = \lambda x.\ k\,x \ \text{XOR}\ \text{(no — must stay parametric)}. $$

The clean refutation: take `s = \k -> k` and observe the naive law is the *wrong-variance* equation
$$ \text{(naive, covariant)}\quad \underbrace{f\circ s_A(g)}_{\text{type } A\to ?}\ \stackrel?=\ s_B(\underbrace{f\circ g}_{\text{type } A\to r,\ \text{ill-typed since }f:A\to B}) . $$
It does **not even typecheck**: `g : A -> r`, so `f ∘ g` is ill-typed (`f` expects an `A`, gets an `r`); and `f ∘ s_A(g)` has type `A -> B`, not `A -> r`. The only well-typed naturality statement for a contravariant `Op_r` is the **precomposition** one above, with `f` inside. *That* is the content of "the vertical arrows go the wrong way": in `Hask^op` the morphism `f : A -> B` is an arrow `B -> A`, so it lands on the input side.

To give a *typechecking* false claim and break it numerically, take the bogus symmetric guess `s_B(g) ∘ f =? s_A(g ∘ f)` reordered as the **outside** placement `s_A(g) ∘ f =? s_A(g ∘ f)` for non-identity `s`: let
$$ s_A(k) = \lambda x.\ k\,x\ \lor\ \mathtt{const}\,\mathsf{True}\ \text{— no.} $$
Cleanest concrete breaker. Let `s_A(k) = k`. The **true** law (inside) at `g=even, f=(+1)`: `s_A(even ∘ (+1)) = even ∘ (+1)`, value at `3` is `True`. The **outside** misreading `s_A(even) ∘ (+1)` would be `even ∘ (+1)` — same here. Because identity `s` cannot distinguish them, pick instead
$$ s_A(k) = \lambda x.\ \mathsf{not}\,(k\,x). $$
This is parametric (it only uses `k`, never inspects `a`). Now:
- *Inside (true):* `s_A(even ∘ (+1)) = λx. not(even(x+1))`; at `x=3`: `not(even 4)=not True=False`.
- `(s_B even) ∘ (+1) = (λy. not(even y)) ∘ (+1) = λx. not(even(x+1))`; at `3`: `False`. ✔ **Equal — precomposition holds.**
- *Outside misreading* `(s_A even) ∘ (+1)` versus `s_A(even ∘ (+1))`: at `3`, `(λy.not(even y))(3+1)=not(even 4)=False` vs `not(even(3+1))=False` — coincide because `not` distributes; pick a genuinely position-sensitive `s` to separate, or simply note the **outside** equation `s_B(g) = f-on-outside` is the wrong-variance one that fails to be what parametricity proves: parametricity proves the inside law, full stop.

> **The honest statement.** Parametricity for `s : forall a. (a->r)->(a->r)` licenses **exactly** `s_A(g ∘ f) = s_B(g) ∘ f` — `f` on the inside, i.e. precomposition. This is the naturality of `s : Op_r ⇒ Op_r`, a natural transformation **in `Hask^op`** (equivalently: a natural transformation of the contravariant functor `Op_r`, where `f : A->B` acts as `Op_r B -> Op_r A`). The covariant "`f` on the outside" law is *false / ill-typed*; asserting it is the classic contravariant pitfall of Lesson 0004 (§ii.5a).

**What parametricity gave vs. did not.** *Gave:* the precomposition square, in `Hask^op`. *Did not give:* the covariant law (it is not a theorem — it does not even typecheck), nor any claim that `s` is invertible, nor uniqueness of `s`.

---

## Solution 3 — Dinaturality (where `a` recurs with both variances)

**Setup.** `coyo :: forall b. (a -> b) -> f b`, with `a` and `f` fixed, `b` bound. The variable `b` occurs **negatively** in `(a -> b)` (it is to the *left* through the arrow's contravariant input slot — actually `b` is the *result* of `a -> b`, hence positive there) — let us be exact: in `(a -> b) -> f b`, the bound `b` appears in `a -> b` in **positive** position (codomain of the inner arrow) and in `f b` in **positive** position too; but the whole `(a->b)` sits in the **negative** position of the outer arrow. Net: `b` occurs **both positively (via `f b`) and negatively (via the argument `(a->b)` placed left of the outer arrow)**. Mixed variance.

**(a) Why the naturality square fails to typecheck (one sentence).**
Because `b` appears in both a covariant and a contravariant position, there is no single covariant (nor single contravariant) functor to put on each side of an ordinary naturality square — the two legs would require `b` to vary covariantly and contravariantly *simultaneously*, so the square `Gh ∘ α_b = α_{b'} ∘ Fh` is ill-typed (CTFP §1.10's `a -> a` remark, §ii.5a).

**(b) The dinaturality hexagon and the difunctor.**
Define the difunctor
$$ T : \mathbf{Hask}^{op}\times\mathbf{Hask} \to \mathbf{Set},\qquad T(b^-, b^+) = (a \to b^-) \to f\,b^+, $$
i.e. `T(x,y) = (a -> x) -> f y`, contravariant in the first slot (precompose `a->x`) and covariant in the second (`fmap`). The diagonal `T(b,b) = (a->b)->f b` is exactly `coyo`'s body. For `h : b -> b'`, dinaturality of `α = coyo` (a family `α_b : 1 -> T(b,b)`, equivalently the single polymorphic value) is the hexagon
$$ T(\mathrm{id}_b, h)\circ \alpha_b\circ T(h,\mathrm{id}_b) \;=\; T(h,\mathrm{id}_{b'})\circ \alpha_{b'}\circ T(\mathrm{id}_{b'}, h), $$
which, unfolding `T(h, id) = (\_ ∘ ?)` on the contravariant slot and `T(id, h) = fmap h ∘ ?` on the covariant slot, is the parametricity statement for `coyo`. (§ii.5a, §ii.5b.)

**(c) Running the condition: `coyo k = fmap k (coyo id)`.**
Specialize the relation for `b` to `graph(k)` where `k : a -> b` itself? No — we want to vary `b`. Take the free theorem for `coyo` directly. Reynolds at `graph(h)`, `h : B -> B'`:
- inner argument `(a -> b)`: two functions `j_B : a->B`, `j_{B'} : a->B'` are graph-related iff `j_{B'} = h ∘ j_B`;
- result `f b`: two values `u : f B`, `u' : f B'` are graph-related iff `u' = fmap h u`.
Abstraction theorem: for graph-related arguments, graph-related results:
$$ j_{B'} = h\circ j_B \;\Longrightarrow\; \mathtt{coyo}_{B'}\,j_{B'} = \mathtt{fmap}\,h\,(\mathtt{coyo}_B\,j_B). $$
Now make the sharp choice that collapses everything. Take `B = a`, `j_B = id_a : a -> a`. Take `B' = b` arbitrary and `h = k : a -> b`. Then `j_{B'} = h ∘ j_B = k ∘ id = k`. The implication fires:
$$ \boxed{\;\mathtt{coyo}_b\,k \;=\; \mathtt{fmap}\,k\,(\mathtt{coyo}_a\,\mathrm{id})\;}\qquad\text{for all } k:a\to b. $$
So **every** value `coyo k` is determined by the single element `coyo id :: f a`. Parametricity *alone* collapses the polymorphic function to one datum `u := coyo id`, and `coyo = \k -> fmap k u`. This is the covariant Yoneda lemma `(forall b. (a->b)->f b) ≅ f a` read as a free theorem; the forward iso is `\t -> t id`, the back map is `\u -> \k -> fmap k u`.

> **Scrupulous fence (the note in the problem).** We proved the **map is determined** — `coyo` factors through `coyo id` via `fmap`. We did **not** prove `f` is a functor: the step `coyo k = fmap k (coyo id)` *uses* `fmap` and, to conclude the round trips are identities (`fmap id = id`, `fmap (g∘k) = fmap g ∘ fmap k`), it *uses* the **functor laws of `f` as a hypothesis**. Parametricity hands you the factorization; the functoriality of `f` is assumed, not concluded. (The genuine CoYoneda — the existential `exists b. (f b, b -> a) ≅ f a` — is the dual *coend*, Solution 5a, not this `forall`.)

---

## Solution 4 — Find where the iso fails (Church / Böhm–Berarducci for lists)

**The claim.** `[a] ≅ forall r. (a -> r -> r) -> r -> r`, natural in `a`. Argument order: `cons :: a -> r -> r` **first**, `nil :: r` **second** — the `flip foldr` shape used in the module's `build`/`foldr`.

**(a) The two maps and `fro . to = id` by element-chase.**

```haskell
-- to :: [a] -> (forall r. (a -> r -> r) -> r -> r)
to :: [a] -> Church a
to xs = \cons nil -> foldr cons nil xs
-- equivalently: to []     = \_    nil -> nil
--               to (x:xs) = \cons nil -> cons x (to xs cons nil)

newtype Church a = Church { runChurch :: forall r. (a -> r -> r) -> r -> r }

-- fro :: (forall r. (a -> r -> r) -> r -> r) -> [a]
fro :: Church a -> [a]
fro (Church g) = g (:) []        -- build: instantiate r := [a], cons := (:), nil := []
```

(Wrapping in `Church` is needed to make the `forall` a first-class argument under Haskell's predicative defaults; the math is `to`/`fro` above.)

Chase `fro (to [1,2,3]) = [1,2,3]`:
```
to [1,2,3]            = \cons nil -> cons 1 (cons 2 (cons 3 nil))
fro (to [1,2,3])      = (to [1,2,3]) (:) []
                      = (:) 1 ((:) 2 ((:) 3 []))
                      = 1 : (2 : (3 : []))
                      = [1,2,3].                          ✔
```
So `fro . to = id`. This direction is an **ordinary structural fact** (it is just `foldr (:) [] = id` on finite lists, provable by induction without parametricity).

**(b) The sting — `to . fro = id` is the half that is NOT free, and the counterexample inhabitant.**

`to . fro = id` says: starting from an *arbitrary* inhabitant `g :: forall r. (a->r->r)->r->r`, rebuilding `to (fro g)` returns the *same* `g` at every `r`. To prove it we need: for every `cons :: a->r->r`, `nil :: r`,
$$ g_{r}\,cons\,nil \;=\; \mathtt{foldr}\,cons\,nil\,(g_{[a]}\,(:)\,[]). $$
This is the **free theorem** for `g` at the relation `graph` of the algebra homomorphism `h := foldr cons nil ∘ ... ` — precisely, take the relation `S ⊆ [a] × r` to be the graph of `foldr cons nil : [a] -> r`, which is a `(a:: ·)`-algebra homomorphism from the initial algebra `((:),[])` to `(cons,nil)`. `g`'s free theorem says `g` respects algebra homomorphisms, so
$$ g_r\,cons\,nil = h(g_{[a]}\,(:)\,[]) = \mathtt{foldr}\,cons\,nil\,(fro\,g). $$
Hence `g = to (fro g)`. **This uses parametricity essentially.**

**Pinpoint the counterexample inhabitant if parametricity failed.** Consider a *non-parametric* "inhabitant" that branches on the type `r`:
```haskell
gBad cons nil
  | typeOf r == Int  = cons x0 (cons x0 nil)    -- pretend [x0,x0] at r = Int
  | otherwise        = nil                       -- pretend [] elsewhere
```
i.e. a `g` whose **behavior depends on which `r` it is instantiated at** ("ad hoc / type-case" junk). Then `fro gBad = gBad (:) [] = []` (taking the `r = [a]` branch as `otherwise`), so `to (fro gBad) = \cons nil -> nil`, which **differs from `gBad`** at `r = Int` (there `gBad cons nil = cons x0 (cons x0 nil) ≠ nil`). So `to . fro ≠ id` on `gBad`: surjectivity of `to` fails, the "iso" degrades to a one-way embedding `[a] ↪ Church a` with junk in the codomain.

**The language feature that would let `gBad` exist (forward pointer to Problem 6).** **`seq`/⊥ and intensional type analysis** — anything that lets a term *observe* the type or the definedness it is instantiated at (`typeOf`/`Typeable`-style type-case, or `seq` distinguishing `⊥` from `\_->⊥`). In the pure total polymorphic fragment such `gBad` is **not** expressible — the `forall r` forbids inspecting `r` — so parametricity removes the junk and `to . fro = id` holds. (§ii.5b: "without parametricity these are only one-way embeddings.")

**(c) The functor `a ↦ forall r. (a->r->r)->r->r`, variance, naturality, and iso-vs-⇒.**

The assignment `Church a = forall r. (a -> r -> r) -> r -> r` is **covariant in `a`**: `a` occurs only in `(a -> r -> r)`, in the *domain* of the inner arrow (negative) which is itself the *domain* of the outer arrow (negative) — two negatives = **positive**. The functorial action is
```haskell
mapChurch :: (a -> b) -> Church a -> Church b
mapChurch f (Church g) = Church (\cons nil -> g (\a r -> cons (f a) r) nil)
```
i.e. precompose `cons` with `f` in the first argument. Naturality of `to`/`fro` in `a`: for `f : a -> b`,
$$ \mathtt{mapChurch}\,f \circ \mathtt{to} = \mathtt{to}\circ \mathtt{map}\,f, \qquad \mathtt{map}\,f \circ \mathtt{fro} = \mathtt{fro}\circ \mathtt{mapChurch}\,f, $$
both of which are themselves free theorems (and are checkable by the `foldr` fusion identity). So `Church ≅ []` is a **natural isomorphism of covariant endofunctors**.

> **One sentence on iso-vs-⇒.** It is a genuine **iso** here because parametricity supplies *both* halves — `fro . to = id` (structural) and `to . fro = id` (the free, inhabitant-pinning half, §ii.4); **drop the parametricity hypothesis and only the one-way ⇒ `[a] ↪ Church a` survives** (via `to`, with `fro . to = id`), because the junk inhabitants of part (b) destroy surjectivity. (This is the `⇒` vs `≅` discriminator of §ii.6: iso is free *iff* the relational theorem pins inhabitants to a single orbit — which it does for Church, unlike `reverse` among `[a]->[a]`.)

---

## Solution 5 — The lens end projects onto `view` and `over`; discharge the get/set fence

**Frame.** Read `forall a. F a -> G a` as the end `∫_a Set(Fa, Ga) = Nat(F,G)` (§ii.5).

**(a) CoYoneda coend `∫^b (b -> a) × f b ≅ f a`.**

The coend `∫^b (b -> a) × f b` is the quotient of `⨿_b ((b->a) × f b)` by the **co-wedge / dinaturality** relation: for `h : b -> b'`,
$$ (\,k\circ h,\ u\,)\ \sim\ (\,k,\ \mathtt{fmap}\,h\,u\,)\qquad k:b'\to a,\ u:f\,b. $$
(This is exactly the dinaturality condition of Problem 3, dualized — the difunctor is `S(b^-,b^+) = (b^+ -> a) × f b^-`? Careful: `(b -> a)` is contravariant in `b`, `f b` covariant in `b`, so the coend co-wedges over the same kind of difunctor as Problem 3, now with a colimit universal property.)

- **Map back, `φ : ∫^b (b->a) × f b → f a`** (the universal co-wedge): on the component at `b`, send `(k, u) ↦ fmap k u : f a`. This is well-defined on the quotient: `(k∘h, u) ↦ fmap (k∘h) u = fmap k (fmap h u) ↦` same as `(k, fmap h u)`. ✔ (uses `fmap` composition law — a hypothesis, not a conclusion).
- **Connecting map `ψ : f a → ∫^b (b->a) × f b`** (the **co-wedge injection at `b = a`**): `u ↦ [(id_a, u)]` (the class of `(id, u)` in the component `b = a`).
- **Round trips.** `φ(ψ u) = φ[(id, u)] = fmap id u = u`. ✔ (uses `fmap id = id`.) Conversely `ψ(φ[(k,u)]) = ψ(fmap k u) = [(id, fmap k u)] = [(k, u)]` by the co-wedge relation with `h := k` (taking `b' = a`, `k' = id`, since `(id ∘ k, u) ~ (id, fmap k u)`). ✔
Hence `∫^b (b->a) × f b ≅ f a` (the genuine CoYoneda), dual to Problem 3's Yoneda end.

**(b) The lens end; `Const a` gives `view`, `Identity` gives `over`.**

Lens type (Lesson 0007): `Lens s a = forall f. Functor f => (a -> f a) -> (s -> f s) = ∫_f Set((a -> f a),(s -> f s))` — a single end over the functor variable `f`.

- **`f := Const a`.** `Const a x = a` (constant functor; `fmap _ = id`). Then `a -> Const a a = a -> a`, and `s -> Const a s = s -> a`. Feed the identity `a -> a`:
```haskell
view :: Lens s a -> (s -> a)
view l = getConst . l Const
-- l Const :: s -> Const a s = s -> a; unwrap with getConst
```
Instantiating the end at `Const a` and applying to `id : a -> a` yields the **getter** `s -> a`.
- **`f := Identity`.** `Identity a = a`, `fmap g = g` under the wrapper. Then `a -> Identity a ≅ a -> a` and `s -> Identity s ≅ s -> s`. Feed `Identity . u` for `u : a -> a`:
```haskell
over :: Lens s a -> (a -> a) -> (s -> s)
over l u = runIdentity . l (Identity . u)
```
Instantiating the end at `Identity` yields the **modifier** `(a -> a) -> (s -> s)` (and `set l x = over l (const x)`).

**Which projection is a retract.** Both `view` and `over` are *projections* of the single end (evaluations of the end's wedge at a particular `f`). The pair `(view, set)`/`(get, put)` assembles into the concrete representation `Lens s a ≅ (s -> a, s -> a -> s)` — the **`view` part is a retract** of the lens (it is recovered cleanly by `f := Const`, and the constant functor is a retract of the identity-on-getters), while **`over`/`set` is not a retract on its own**: `Const` discards the update slot (`Const`'s `fmap` is constant, so the end at `Const` *cannot see* the `set` data), whereas `Identity` sees update but the getter is then entangled — neither single projection inverts the other; you need both ends of the same `forall` together to rebuild the lens. So: **`view` (via `Const`) is the clean retract; `over` (via `Identity`) is the complementary projection that is not a retract by itself.**

**(c) Discharge the house fence — a parametric inhabitant breaking `get-set`.**

The `forall f. Functor f => ...` end gives, *for free*: (i) the get/set **bijection** `Lens s a ≅ (s->a) × (s->a->s)` and (ii) the **naturality** of the action across `f` (the wedge condition). It does **not** give the three lens laws. Exhibit a **parametric, well-typed** inhabitant whose induced `(get, set)` violates `get-set`:

```haskell
badLens :: Functor f => (a -> f a) -> (s -> f s)   -- needs a default a-value a0 :: a
badLens g s = fmap (const s) (g a0)                 -- a "constant getter": always views a0
```
This is `forall`-parametric (only uses `Functor f`'s `fmap`, never inspects `a` or `s` non-uniformly). Its projections:
- `get = view badLens = getConst . badLens Const = getConst (fmap (const s) (Const a0)) = getConst (Const a0) = a0` — **a constant getter**, returning `a0` for *every* `s`.
- `set = \s x -> runIdentity (badLens (Identity . const x) s) = runIdentity (fmap (const s) (Identity (const x a0))) = runIdentity (Identity s) = s` — `set s x = s` (identity update; ignores `x`).

Test the **get-set law** `get (set s x) = x`:
$$ \mathtt{get}(\mathtt{set}\,s\,x) = \mathtt{get}\,s = a_0 \neq x \quad(\text{for any } x \neq a_0). $$
**Violated.** So a genuinely parametric inhabitant of the lens type produces a `(get,set)` pair failing `get-set`. Conclusion (the fence, §ii.6): the `forall` gives the get/set **bijection + naturality for free**, but the **three lens laws are extra** — they are properties of the *particular* inhabitant, orthogonal to the relational structure the `forall` controls. *Same shape of trap as `reverse`'s involution.*

> **Constraint note.** The lens free theorem is quantified over **`Functor`-homomorphisms only** (natural transformations / relations respecting `fmap`), *never* "for all `f`." Forgetting the homomorphism restriction is the standard over-claim (§ii.3, §iv-fence).

---

## Solution 6 — The limits: `seq`, ⊥, exceptions (every theorem above is conditional)

**(a) `seq` distinguishes `⊥` from `\_ -> ⊥`, and breaks Problem 1's free theorem.**

In the *total* fragment, the only function-shaped values are total functions; in full GHC, `seq :: a -> b -> b` forces its first argument to WHNF:
$$ \mathtt{seq}\ \bot\ y = \bot, \qquad \mathtt{seq}\ (\lambda\_.\bot)\ y = y. $$
So `seq` **observes definedness**: `⊥ :: a -> a` and `\_ -> ⊥ :: a -> a` are *operationally distinct* though extensionally both "undefined at every defined argument." This is the failure of extensionality on which all the free theorems silently relied.

Concretely, take the cleanest casualty (the `id`-pinning theorem, §ii.7) and then transport to lists. For `r :: forall a. a -> a`, parametricity in the total fragment forces `r = id` via `f . r = r . f` for all `f`. With `seq` admitted, `r = ⊥` (`r = undefined`) **also** inhabits the type and the theorem `f . r = r . f` must be re-examined: choosing `f` strict, `f ∘ ⊥ = ⊥` and `⊥ ∘ f = ⊥`, but the *consequence* `r = id` is now **false** (`r = ⊥ ≠ id`). The relational proof breaks because the relation `graph(f)` is no longer admissible (it does not relate `⊥` to `⊥` appropriately / is not bottom-reflecting).

For `r :: forall a. [a] -> [a]` and the Problem-1 square `map f . r = r . map f`: with `seq`/⊥, take `r = \xs -> seq xs xs` (forces the spine head) — strict `r` — and `f` strict. On a list whose definedness `r` and `map f` probe in different orders, the two composites can disagree at ⊥-positions: `map f` forces each element, `r`'s `seq` forces the spine; `(map f . r) ⊥-list` and `(r . map f) ⊥-list` can differ (`⊥` vs a partially-forced list). So the square **fails on partial/infinite lists with strict `f`** (§ii.7). The total-fragment proof of Solution 1 used `xs' = map f xs` as a *total* equation; with ⊥ the list-relation must be admissible, and the naive specialization is invalid.

**(b) Why pointed domains and admissible relations.**

The right semantic category is **not** `Set` but **`CPO_⊥`** (pointed cpos: each type denotes a domain with a least element `⊥` and a partial order `⊑` "less defined than," morphisms are continuous functions; lazy vs strict functions are distinguished). Reasons:
- Recursion/non-termination forces a least element `⊥` and limits of ascending chains (Scott domains).
- `seq` is a continuous function that is *not* definable in the total fragment; modeling it requires the order structure.

Parametricity must then quantify over **admissible relations**: relations `S` that are
- **strict / bottom-reflecting:** `(⊥, ⊥) ∈ S` and they relate bottoms appropriately (so that `seq`'s definedness test is respected), and
- **chain-complete (admissible):** closed under least upper bounds of `⊑`-chains (so the relation survives the fixpoint/`fix` construction).

Restricting to admissible relations **narrows every free theorem**: the quantifier "for every relation `S`" shrinks to "for every admissible, bottom-reflecting `S`," and the function-graph specialization is licensed **only when `f` is strict** (so that `graph(f)` is admissible). Hence the corrected theorems carry a **strictness hypothesis on `f`**.

**(c) One sentence: the house-rule relied on, and the minimal hypothesis that buys it back.**

> Problems 1–5 quietly relied on the **totality (extensionality, no-⊥, no-`seq`) house rule** — that types denote sets and functions are total/extensional; the **minimal hypothesis that recovers the theorems** is to let each `a` range over **pointed domains** and to quantify parametricity over **strict, bottom-reflecting, admissible relations** (so graph-specialization needs `f` strict), which is exactly the Johann–Voigtländer (POPL 2004) corrected setting. (§ii.7.)

**What parametricity gave vs. did not, once `seq`/⊥ enter.** *Did not give, verbatim:* none of the total-fragment free theorems survive unrestricted. *Gave, after repair:* the same theorems hold for **strict `f` over admissible relations on pointed domains** — strictly fewer instances, honestly fenced.

---

## Solution 7 — The engineering chase (replay pipeline)

**(a) Load-bearing law as a naturality square, and why the type discharges it.**

With `arrange :: forall a. [a] -> [a]` and `decode :: RawEvent -> DomainEvent`, instantiate Solution 1's free theorem at `f := decode`:
$$ \boxed{\;\mathtt{map}\ \mathtt{decode}\ \circ\ \mathtt{arrange}\ =\ \mathtt{arrange}\ \circ\ \mathtt{map}\ \mathtt{decode}\;} $$
This is the naturality square of `arrange : [] ⇒ []` (covariant list endofunctor on both sides) at the component morphism `decode`. **The type alone discharges it:** because `arrange` is `forall a`, GHC rejects any body that inspects an element of type `a` (it cannot pattern-match on, compare, or fabricate an `a`), so `arrange` is *shape-only*; by Reynolds' abstraction theorem at `graph(decode)` the square holds for free — the signature is a **machine-checked certificate** that windowing commutes with decoding. (§iv.) "Window raw then decode" = "decode all then window," identical `ReadModel`.

**(b) The two-element witness for `arrangeBad`, and why unit tests stay green.**

`arrangeBad = sortOn eventTimestamp :: [RawEvent] -> [RawEvent]` has **lost the `forall a`** — it reads the `eventTimestamp` payload field, so it is monomorphic and satisfies the square *only* for `f` preserving the sort key. Let `decode` derive a **corrected** (skew-adjusted) timestamp, so `decode` does **not** preserve raw-timestamp order. Pick
$$ e_1, e_2\quad\text{with}\quad \mathtt{rawTime}\,e_1 < \mathtt{rawTime}\,e_2 \quad\text{but}\quad \mathtt{corrTime}(\mathtt{decode}\,e_1) > \mathtt{corrTime}(\mathtt{decode}\,e_2). $$
Concretely: `e1 = {rawTime=10, skew=+5}` so `corrTime(decode e1)=15`; `e2 = {rawTime=12, skew=-4}` so `corrTime(decode e2)=8`. Input `[e1,e2]`, with `arrangeBad` sorting ascending by `eventTimestamp`:
- `(map decode . arrangeBad) [e1,e2]`: `arrangeBad` sees raw `10 < 12`, keeps `[e1,e2]`; decode → `[d1, d2]` (corr times `[15, 8]`).
- `(arrangeBad . map decode) [e1,e2]`: decode first → `[d1,d2]`; `arrangeBad` sorts by the *corrected* timestamp now living in the field, `8 < 15`, so reorders to `[d2, d1]`.

$$ [d_1,d_2]\ \neq\ [d_2,d_1]. \qquad\textbf{Square fails on a 2-element witness.} $$

**Why separate unit tests stay green.** Every `arrangeBad` test asserts sorted order on `RawEvent`s — true, green. Every `decode` test asserts the per-element transform — true, green. **No single unit test exercises the *square*** (it requires composing the two and comparing both orders against an `f` that does not preserve the key). The bug lives *between* the two tested units: "passes unit tests, fails in prod under real data," precisely a broken naturality square, manifesting only on the data-dependent subset where raw and corrected order disagree, at the rolling-window boundary. (§iv.)

**(c) Justify the consolidation; fence off idempotence.**

```
arrange . map decode . arrange
  = arrange . (arrange . map decode)     -- (NAT): map decode . arrange = arrange . map decode,
                                         --        applied to the inner two factors
  = (arrange . arrange) . map decode     -- associativity of (.)
```
Step 1 is **exactly (NAT)** — the free naturality square of part (a), pushing `map decode` left past one `arrange`. Step 2 is **associativity of function composition** (`f . (g . h) = (f . g) . h`), a categorical axiom. **No test is needed for either step**; both are theorems (one free from the type, one from the category).

> **House fence.** The consolidation result is `(arrange . arrange) . map decode` — decoding is now a **single** `map decode` at the boundary. The further collapse `arrange . arrange = arrange` (**idempotence**) is **NOT licensed by naturality** — naturality says nothing about composing `arrange` with itself. Idempotence is a **separate claim needing its own proof** (a structural induction on the specific windowing logic, and false for many shape-only `arrange`s, e.g. `reverse . reverse ≠ reverse`, `take 3 . take 3 = take 3` ✔ but `tail . tail ≠ tail`). The performance win "decode once, not twice" rests **solely on (NAT)**; the win "fuse the two arranges into one" rests on the *separate, unproven-here* idempotence obligation. (§iv house fence.)

**What parametricity gave vs. did not.** *Gave:* the commutation `map decode . arrange = arrange . map decode` for free (type = certificate). *Did not give:* idempotence of `arrange`, nor commutation with `union`/other operations — separate inductive obligations.

---

## Discharge ledger (cross-check against §vi)

- **FREE — the square:** Sol. 1 (`map f . r = r . map f`, `[] ⇒ []`, both covariant); Sol. 7a (same at `f := decode`).
- **FREE — opposite square only:** Sol. 2 (contravariant `Op_r`: precomposition `s(g∘f)=s(g)∘f` in `Hask^op`; covariant law false/ill-typed).
- **FREE — dinatural not natural:** Sol. 3 (mixed-variance `coyo`; hexagon; collapse to `fmap k (coyo id)`).
- **NOT free from the square:** Sol. 1 (uniqueness of `r`), Sol. 3 (functor laws of `f` — *used*, not concluded), Sol. 5c (three lens laws — only get/set bijection + naturality free; constant getter breaks `get-set`), Sol. 4b (`to . fro = id` *without* parametricity).
- **NOT free at all:** Sol. 6 (everything under `seq`/⊥/exceptions; holds only over admissible relations on pointed domains).
- **CONSTRAINED-polymorphism caveat:** Sol. 5 ("over `Functor`-homomorphisms only, never for all `f`").
