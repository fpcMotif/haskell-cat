# Parametricity is Naturality — and Strictly More

> *A slogan to be earned, never asserted.* The **type** `forall a. [a] -> [a]` already
> proves `map f . reverse = reverse . map f`. We will see exactly **why** (Reynolds),
> exactly **how to read it off a type mechanically** (Wadler), exactly **where it is a
> natural transformation versus a natural iso** and what obstructs the iso, exactly
> **where it lies** (the relational theorem is strictly more than any function-graph
> naturality), and exactly **where it stops** (`seq`/⊥ break it). Every claim below is
> discharged by an element-chase or a clean general proof. No slogan walks free.

---

## (i) The picture, and the room you are standing in

You have met natural transformations (Lesson 0005), the Yoneda lemma (0006), and seen
in the lens room (0007) that a `forall` can *hand you structure for free* — but also that
it scrupulously refuses to hand you the *laws*. This room is the engine underneath all of
that. The thesis, in one breath:

> **Relational parametricity ⟹ naturality ⟹ well-typedness**, with **both arrows strict**.

The picture to hold. A polymorphic function `r :: forall a. [a] -> [a]` is not "one
function." It is a **family** `r_A : [A] -> [A]`, one component per type `A`, and the
`forall` forces every component to behave *uniformly* — it cannot inspect, fabricate, or
branch on the elements it is handed, because it does not know what they are. Uniformity
across the choice of object is *precisely* the condition a natural transformation must
satisfy. So the type alone makes `reverse` a natural transformation `[] ⇒ []`. You get the
commuting square below for free, off the type, with `reverse`'s source code sealed in an
envelope:

```
        map f
   [A] ───────▶ [B]
    │            │
rev │            │ rev          map f . reverse  =  reverse . map f
    ▼            ▼
   [A] ───────▶ [B]
        map f
```

But — and this is the whole pedagogical spine — the *type* is generous in one direction and
stingy in another. It gives the **square** (naturality) and even more (a relational
statement the square cannot express, §ii.4). It does **not** give `reverse . reverse = id`
(involution), nor length-preservation as an equation you can skip proving, nor uniqueness
of `reverse` among inhabitants of its type. Those cost a separate induction. Keeping that
boundary honest is the entire job; the lens room burned us once for blurring it, and we
will not repeat the error.

---

## (ii) The precise mathematics

### ii.0 The categories, named, with variances

Fix **Hask**: objects are Haskell types, morphisms are *total* functions, composition is
`(.)`, identity is `id`. (Honesty clause, cashed out in §ii.7: the *real* semantic category
carries ⊥ and lifted/partial functions; we work in the total fragment until the very end,
where the difference bites.)

The list type constructor is an **endofunctor**

$$\mathsf{L} = [\,\cdot\,] : \mathbf{Hask} \longrightarrow \mathbf{Hask}, \qquad \mathsf{L}f = \mathtt{map}\,f,$$

and it is **covariant** — its action on morphisms is `map :: (a -> b) -> ([a] -> [b])`,
with *no* argument flip. It is a genuine functor: `map id = id` and
`map (g . f) = map g . map f`. Both the source and the target of our transformation are
this *same covariant* functor $\mathsf{L}$. There is no contravariance hiding here — contrast
§ii.5a, where the variance flips and ordinary naturality fails outright.

`reverse` is a family $\rho_A : \mathsf{L}A \to \mathsf{L}A$, a candidate natural
transformation $\rho : \mathsf{L} \Rightarrow \mathsf{L}$ in the functor category
$[\mathbf{Hask}, \mathbf{Hask}]$. The **naturality square** (CTFP §1.10; the square
$Gf \circ \alpha_a = \alpha_b \circ Ff$) instantiates, for $f : A \to B$, to

$$\mathtt{map}\,f \circ \rho_A = \rho_B \circ \mathtt{map}\,f \qquad\text{i.e.}\qquad \mathtt{map}\,f \circ \mathtt{reverse} = \mathtt{reverse} \circ \mathtt{map}\,f.$$

### ii.1 A clean general proof (so the square is not a slogan)

Parametricity will prove this *without looking at `reverse`'s code*. But to keep Arnold
happy and to show the square is *true*, here is the honest structural induction. Two lemmas;
`++` is append, `reverse [] = []`, `reverse (x:xs) = reverse xs ++ [x]`.

**(L1) `map` distributes over append:** `map f (xs ++ ys) = map f xs ++ map f ys`.
Induction on `xs`. *Base:* `map f ([] ++ ys) = map f ys = [] ++ map f ys`. *Step:*
`map f ((x:xs) ++ ys) = f x : map f (xs ++ ys) = f x : (map f xs ++ map f ys) = map f (x:xs) ++ map f ys`. ∎

**(L2) the naturality square.** Induction on `xs`. *Base:* both sides `[]`. *Step:*

```
map f (reverse (x:xs)) = map f (reverse xs ++ [x])
                       = map f (reverse xs) ++ [f x]      -- (L1)
                       = reverse (map f xs) ++ [f x]      -- IH
                       = reverse (f x : map f xs)         -- def reverse
                       = reverse (map f (x:xs)).          -- def map
```
∎

This proof is honest — and **redundant**. Parametricity says we never needed `reverse`'s
*definition*: every total inhabitant of `forall a. [a] -> [a]` satisfies (L2). That is the
content of the next two sections.

### ii.2 Reynolds' abstraction theorem — why naturality is *free*

Reynolds' move (Wadler, *Theorems for Free!*) is to read each closed type not as a set but
as a **relation between two interpretations**. Each closed type $T$ induces a relation
$\mathcal{R}\llbracket T\rrbracket$; the **abstraction theorem** states: *every closed term
is related to itself*, $t\,\mathcal{R}\llbracket T\rrbracket\,t$. The relational action is
defined by recursion on the type:

- **Base / constant** $C$: $\mathcal{R}\llbracket C\rrbracket$ is the identity (equality) relation.
- **Arrow** $S\to T$: $f\,(\mathcal{R}\llbracket S\to T\rrbracket)\,g$ iff for all $x,y$,
  $x\,\mathcal{R}\llbracket S\rrbracket\,y \Rightarrow f\,x\,\mathcal{R}\llbracket T\rrbracket\,g\,y$.
  (*Related inputs go to related outputs* — the logical relation for functions.)
- **List** $[S]$: $\mathcal{R}\llbracket[S]\rrbracket$ holds of two equal-length lists whose
  elements are pointwise $\mathcal{R}\llbracket S\rrbracket$-related.
- **`forall a. T`**: $u\,\mathcal{R}\llbracket\forall a.T\rrbracket\,v$ iff **for every choice
  of a relation** $\mathcal{S} \subseteq A \times A'$ between *any* two types, the instances
  are related: $u_A\,\mathcal{R}\llbracket T\rrbracket[a\mapsto\mathcal{S}]\,v_{A'}$.
  **This quantifier over arbitrary relations is the heart of the matter.**

Now **specialize to functions.** Take $\mathcal{S}$ to be the *graph* of $f : A \to A'$,
$\mathcal{S} = \{(x, f\,x)\}$. For a covariant functor, "two structures related by the graph
of $f$" is exactly "related by `fmap f`." Feeding the graph of $f$ into the `forall` clause
for `r :: forall a. [a] -> [a]` yields precisely

$$\mathtt{map}\,f \circ r = r \circ \mathtt{map}\,f.$$

So: **the naturality square is the abstraction theorem specialized to functional relations.**
This is CTFP §1.10's "naturality follows from parametricity." No induction on `reverse`
required — only its *type*.

### ii.3 Wadler's calculus: reading the free theorem off the type mechanically

The recipe, the load-bearing technique to internalize:

1. For each universally quantified type variable `a`, introduce a relation variable; **specialize it to the graph of a function** $f : a \to a'$.
2. Walk the type. Each `forall a.` contributes "$\forall f_a$". Each constructor `F a` in a **covariant** (positive) position contributes `fmap_F f`; each in a **contravariant** (negative) position pushes $f$ to the *other* side (variance decides direction).
3. Read off the equation by demanding the term commute with all those maps.

Worked mechanically, three times:

| type | free theorem |
|---|---|
| `r :: forall a. [a] -> [a]` | `map f . r = r . map f` |
| `r :: forall a. a -> a` | `f . r = r . f`, hence `r = id` (Wadler's classic) |
| `flt :: forall a. (a -> Bool) -> [a] -> [a]` | `map f . flt (p . f) = flt p . map f` |

The **middle row** is the sharpest demonstration that parametricity gives *more than typing*.
`f . r = r . f` for *all* `f` forces `r = id`: take `f = const c` at a fresh point — `r`
cannot inspect or fabricate an `a`, so it must return its input unchanged. Typing alone
permits many functions of type `[a] -> [a]`; parametricity prunes `forall a. a -> a` to the
**single** inhabitant `id`.

The **third row** is the genuinely non-obvious one: filtering with `p . f` *before* mapping
equals filtering with `p` *after*. You did not prove this about any particular `filter`; you
read it off the type of *every* function of that shape.

> **HOUSE-RULE FENCE — what the free theorem does NOT give.** For `r = reverse`, the type
> proves *only* the naturality square. It does **not** prove `reverse . reverse = id` (an
> involution — needs induction), nor any `++`-antihomomorphism law, nor uniqueness of
> `reverse` (its type is *also* inhabited by `id`, `tail`, `init`, `take 5`, `const []`,
> `cycle`-prefixes — all equally natural). Those are extra theorems.
>
> **Constrained polymorphism narrows the quantifier.** A free theorem for
> `forall r. Monoid r => ...` quantifies the relation **only over monoid homomorphisms** $f$
> (relations respecting `mempty`, `mappend`), not arbitrary functions. So `foldMap`'s free
> theorem reads `f . foldMap g = foldMap (f . g)` **only for `f` a monoid homomorphism**.
> Forgetting the "homomorphism only" clause is the standard over-claim; always check that a
> constrained free theorem restricts its $f$. (This is the same shape of fence as 0008's
> `Applicative` constraint on traversals.)

### ii.4 Strictly stronger than naturality: relations are more than graphs

Naturality is the *graph* instance (§ii.2). But Reynolds quantifies over **all** relations —
including non-functional and partial ones. Two payoffs the naturality square cannot reach:

**One-sided / partial-identity relations.** Take $\mathcal{S} = \{(x,x) \mid P\,x\}$, the
**restriction relation** of a predicate $P$ (a partial identity, *not* a function graph).
The abstraction theorem applied to `r :: forall a. [a] -> [a]` with this $\mathcal{S}$ yields:
*if every element of `xs` satisfies $P$, then every element of `r xs` satisfies $P$.*
Concretely, `reverse` can only **permute or copy** elements drawn from its input; it can never
synthesize a new element, and it preserves length (take $\mathcal{S}$ the total relation). No
naturality square states this — it is a consequence of *relational* parametricity that strictly
exceeds the functional fragment.

**Inhabitant pinning (counting).** `forall a. a -> a` $\cong \mathbf{1}$ (one inhabitant) and
`forall a. a -> a -> a` $\cong \mathbf{2}$ ($\cong$ `Bool`) are *counting* theorems (in the
total fragment — see §ii.7 for the admissibility caveat once `seq`/⊥ enter). A single
commuting square never counts inhabitants; the full relational theorem does. This is why the
Church / Böhm–Berarducci encodings of §ii.5b are *tight* isomorphisms and not mere retractions.

So the correct logical picture is a strict implication chain:

$$\text{relational parametricity} \;\Longrightarrow\; \text{naturality} \;\Longrightarrow\; \text{well-typedness},$$

**both arrows strict.** CTFP states the first link; Reynolds' theorem is the strictly larger
source.

### ii.5 Ends / coends — the categorical semantics of `forall` / `exists`

CTFP §3.10 makes the bridge exact. A type with a free variable appearing **both** co- and
contravariantly is a **profunctor** $p : \mathbf{Hask}^{op} \times \mathbf{Hask} \to \mathbf{Set}$.
For such $p$:

- **`forall a. p a a` is the end** $\int_a p\,a\,a$. The **wedge condition** defining the end
  is automatically satisfied "due to parametricity." So **"this polymorphic type satisfies its
  naturality/wedge law for free" is literally the statement "the `forall` type *is* an end."**
- **`exists a. p a a` is the coend** $\int^a p\,a\,a$ (an existential / universally-quantified
  data constructor).
- **Natural transformations are an end:**
  $\mathrm{Nat}(F,G) = \int_c \mathbf{Hask}(Fc, Gc) =$ `forall c. F c -> G c`. The wedge
  condition spelled out *is* the naturality square $Gf \circ \tau_a = \tau_b \circ Ff$. Hence
  `reverse :: forall a. [a] -> [a]` inhabits
  $\int_a \mathbf{Hask}(\mathsf{L}a, \mathsf{L}a) = \mathrm{Nat}(\mathsf{L}, \mathsf{L})$ —
  being a well-typed inhabitant of that `forall` *is* being a natural transformation.

#### ii.5a Dinaturality — where ordinary naturality *fails*

When `a` occurs in **mixed variance** — e.g. `forall a. (a -> a) -> X`, or the Yoneda witness
`forall b. (a -> b) -> f b` — the family is **not** a natural transformation in the ordinary
sense: there is no single covariant (nor single contravariant) functor on each side to hang the
square on. CTFP §1.10 flags exactly this with `type a -> a` ("the same type `a` is used both in
the negative and positive position … cannot be a natural transformation"). The naturality square
fails even to *typecheck*.

The correct generalization (CTFP §3.10) is a **dinatural transformation**: a family
$\alpha_a : p\,a\,a \to q\,a\,a$ on **diagonals only**, satisfying the hexagonal condition

$$q\,\mathrm{id}\,f \circ \alpha_a \circ p\,f\,\mathrm{id} \;=\; q\,f\,\mathrm{id} \circ \alpha_b \circ p\,\mathrm{id}\,f,$$

which is **strictly weaker** than naturality (an ordinary natural transformation is indexed by a
*pair* $\alpha_{ab}$; a dinatural one by a *single* $a$). The wedge condition of an end is the
dinaturality hexagon collapsed by a constant profunctor.

> **Referee check.** Any free theorem for a *mixed-variance* polymorphic type is a **dinaturality**
> square, not a naturality square. Calling it "naturality" is an error.

**The contravariant dual deserves its own line** (watch the variance flip). For two **contravariant**
functors — e.g. `Op r a = a -> r` — a polymorphic function `s :: forall a. (a -> r) -> (a -> r)` is
still a natural transformation, but **in $\mathbf{Hask}^{op}$**: the square flips, and parametricity
licenses *precomposition*

$$s_A(g \circ f) = s_B(g) \circ f \qquad (f \text{ on the } \textbf{inside}),$$

**not** the naive covariant law with `f` on the outside (that one is *false* in general). The variance
of the *enclosing* functor decides the direction of `f`; getting it backwards is the classic
contravariant pitfall first met in 0004.

#### ii.5b Yoneda and Church encodings as free theorems

- **Yoneda collapse** (the `\t -> t id` pattern):
  $\;\forall b.\,(a \to b) \to f\,b \;\cong\; f\,a.$
  The forward map is application at `id`: `\t -> t id`. The witness that this is an *iso* is exactly
  the free theorem (dinaturality in `b`), which forces any inhabitant to factor as `\g -> fmap g u`
  for a unique `u = t id :: f a`. This is the covariant Yoneda lemma (0006) read as a parametricity
  theorem. End form: $\int_b \mathbf{Set}(\mathbf{Hask}(a,b), f\,b) \cong f\,a$ — the Ninja Yoneda lemma.
  Note carefully: the free theorem determines the *map*; it **uses** `Functor f`'s laws (it does not
  *prove* them — those are a separate hypothesis).
  - *(The genuine CoYoneda is the dual coend.)* If you want the **co**variant Yoneda's existential
    sibling, it is the **coend** $\int^b \mathbf{Hask}(b,a) \times f\,b \;\cong\; f\,a$, i.e.
    `exists b. (f b, b -> a) ~= f a` — the co-wedge of the dinaturality of the same difunctor. That
    existential form, not the `forall b. (a -> b) -> f b` above, is what "CoYoneda" properly names.

- **Church / Böhm–Berarducci.** Parametricity pins the encodings to *isomorphisms*, not mere retractions:
  - `forall r. (r -> r) -> r -> r` $\cong$ `Nat` (Church numerals);
  - `forall r. (a -> r -> r) -> r -> r` $\cong$ `[a]` (lists as their own right fold, in the
    `flip foldr` argument order — `cons` then `nil`; the iso is `build`/`foldr`, and its round
    trip is exactly the `foldr/build` *fusion* law GHC uses);
  - `forall r. (a -> r) -> r` $\cong$ `a` (CPS / double negation; **Yoneda at `f = Identity`**).

  Without parametricity these are only *one-way* embeddings — "junk" inhabitants could break
  surjectivity. Parametricity removes the junk; this is where §ii.4's inhabitant-pinning cashes out.

### ii.6 The sharpest correct statement: ⇒ vs. ≅, and the obstruction

Now the boundary the lens room taught us to police.

- **As a natural transformation** $\rho : \mathsf{L} \Rightarrow \mathsf{L}$: `reverse` *is* one,
  **free**, by §ii.2. Its components are the maps $\rho_A$.
- **As a natural *iso*** $\mathsf{L} \cong \mathsf{L}$: `reverse` *is* invertible, with inverse
  itself (`reverse . reverse = id`). **But this is NOT a free theorem.** Involutivity needs the
  induction of §ii.1-style; the type `forall a. [a] -> [a]` does not entail it. A different
  inhabitant — `const []`, `take 3`, `tail` — has the *same type*, is *equally natural*, and is
  **not** invertible.
  - **Free from the type:** $\rho$ is a natural transformation (one-way ⇒). ✔
  - **Needs a separate proof:** $\rho$ is a natural *iso* (components bijective, inverse = itself). ✔ only after induction.
  - **Obstruction to "iso for free":** the type is an **end** — a *limit*-shaped object (§ii.5). Being
    a point of a limit guarantees the commuting (naturality) condition but says **nothing** about
    invertibility of that point. Invertibility is a property of the *particular* inhabitant, orthogonal
    to the relational structure the `forall` controls.

> **The analogy to keep (and the trap we already fell into).** In the lens room (0007),
> `forall f. Functor f => (a -> f a) -> (s -> f s)` gives the get/set **bijection + naturality** for
> free but **not** the three lens laws (a constant getter inhabits the type and breaks `get-set`).
> Here, `forall a. [a] -> [a]` gives the **naturality square** for free but **not** involutivity.
> *Same shape of fence, same trap.* The constrained version (`Functor f =>`) is moreover quantified
> over **`Functor`-homomorphisms only**, never "for all `f`."

- **Where it *is* a clean iso, for free:** Yoneda and the Church encodings (§ii.5b). There the
  `forall` ranges so that the *only* inhabitants are images of the iso — parametricity makes the
  candidate map both injective (naturality) and surjective (inhabitant pinning), so ⇒ upgrades to ≅.
  **The discriminator:** an iso is free **iff** the relational theorem pins inhabitants to a single
  orbit (Yoneda/Church); it is **not** free when the type merely *contains* the inhabitant among many
  equally-typed siblings (`reverse` among `[a] -> [a]`).

### ii.7 The honest limit: `seq`, ⊥, exceptions

All of the above lives in the **total** fragment. In real GHC, `seq :: a -> b -> b` can observe
*definedness*, which **breaks parametricity**:

- The free theorem `f . r = r . f` for `r :: forall a. a -> a` (forcing `r = id`) **fails** once `seq`
  and ⊥ are admitted: `seq` distinguishes `⊥` from `\_ -> ⊥`, so the theorem now also permits `r = ⊥`.
  Wadler's relations must be restricted to **strict, bottom-reflecting** (admissible) relations over
  *pointed* domains; then `f` must be **strict** for the theorem to hold. (The inhabitant-counting of
  §ii.4 inherits exactly this caveat: `forall a. a -> a` $\cong \mathbf{1}$ holds only in the total /
  admissible reading.)
- For `reverse`, `map f . reverse = reverse . map f` survives for **total, finite** lists and **strict `f`**;
  it can fail on partial / infinite lists where `reverse` diverges. Exceptions and `undefined` are ⊥ in
  disguise and carry the same caveat.

> **Summary fence.** The naturality square is free; the involution is not; the iso is free *only* in the
> inhabitant-pinning cases (Yoneda/Church); and *all* of it is conditional on the strict/total reading once
> `seq` and ⊥ are admitted. The corrected free theorems over admissible relations are Johann & Voigtländer's
> (POPL 2004).

### ii.8 Two element-chases (to keep Arnold happy)

**Functional chase (the naturality square).** `f = (+1) :: Int -> Int`, `xs = [1,2,3]`.
- Left (*map then reverse*): `map (+1) [1,2,3] = [2,3,4]`; `reverse [2,3,4] = [4,3,2]`.
- Right (*reverse then map*): `reverse [1,2,3] = [3,2,1]`; `map (+1) [3,2,1] = [4,3,2]`. ✔ equal.

**Relational chase (what naturality cannot do).** $P = \mathtt{even}$, `xs = [2,4,6]` (all even). The
partial-identity relation $\{(x,x) \mid \text{even } x\}$ predicts every element of `reverse xs` is even:
`reverse [2,4,6] = [6,4,2]` — all even. ✔ And it predicts `reverse` can **never** output an odd number
from an all-even input *whatever `reverse`'s code* — a guarantee the single naturality square does not
express, discharged here by one relational instance.

---

## (iii) The Haskell module

The consolidated module is in the `haskellModule` field. It is type-correct by reasoning (this machine has
**no** Haskell toolchain — see NOTES "Environment"; the review path is rigorous reasoning, and the run path
offered to the learner is play.haskell.org). The QuickCheck properties are the *executable witnesses* of the
laws proven by hand: `prop_naturality` (free), `prop_length_preserved` (the relational, non-naturality
consequence), `prop_involution` (the SEPARATE, non-free law), and the two Yoneda round-trips (both
exercising the *definitional* direction `fromCoyo . toCoyo = id`; the genuinely-free direction
`toCoyo . fromCoyo = id` is **not** QuickCheckable, as it needs a polymorphic input). `Fun`/`Fn` generate a
*heterogeneous* random `f :: Int -> Char` — the target type differs from the source, which is exactly what
distinguishes a true natural transformation from a payload-peeking impostor (§iv).

---

## (iv) Software-engineering case study: naturality as a load-bearing invariant

### The system

A deterministic **event-replay pipeline** (think CQRS read-model rebuild, or a feature-store backfill):

- `fetch :: StreamId -> IO [RawEvent]` — events in canonical order.
- `arrange :: forall a. [a] -> [a]` — a **shape-only** windowing/reordering step (dedup-by-position,
  newest-first, rolling `take k`, drop a warmup prefix). It is `forall a` **precisely to forbid it from
  reading payloads.**
- `decode :: RawEvent -> DomainEvent` — the per-element transform, our `f`.
- `project :: [DomainEvent] -> ReadModel` — a fold.

The load-bearing law is the naturality square with `f := decode`:

> **Arrange–decode commutation:** `map decode . arrange = arrange . map decode`.
> *"It does not matter whether we window the raw events then decode, or decode everything then window —
> the read model is identical."*

This is load-bearing because two services depend on it: **ingest** does *arrange-then-decode* (cheap: it
windows before paying decode cost), while **replay/debug** does *decode-then-arrange* (it wants typed
`DomainEvent`s in hand to log). The system is coherent only if both yield the same `ReadModel`. The type
`arrange :: forall a. [a] -> [a]` discharges the square *for free* — GHC rejects any body that inspects `a`,
so the signature is itself a machine-checked certificate.

### The integration bug a naturality violation produces

Someone "optimizes" `arrange` to break ties by payload:

```haskell
-- WRONG: monomorphic, peeks at the element
arrangeBad :: [RawEvent] -> [RawEvent]
arrangeBad = sortOn eventTimestamp     -- stable sort on a payload field
```

`arrangeBad :: [RawEvent] -> [RawEvent]` has **lost the `forall a`**. It now satisfies the square only for
`f` that preserve the `eventTimestamp` key — not for arbitrary `f`.

*Why unit tests pass.* Every test of `arrangeBad` asserts sorted order on `RawEvent`s — green. Every test of
`decode` — green. **No single test exercises the square.**

*How it manifests in integration.* Suppose `decode` derives a **corrected** timestamp (clock-skew adjustment),
so `decode` does *not* preserve the raw `eventTimestamp` ordering. Then the ingest path windows by *raw* time,
the replay path windows by *corrected* time, and the two read models **diverge for exactly the events whose
raw and corrected order differ** — a small, data-dependent subset, right at the rolling-window boundary. The
canonical "passes unit tests, fails in prod under real data" bug — and it is *precisely a broken naturality
square*.

*The two-element element-chase that exposes it.* Pick `f = decode` and `e1, e2` with
`rawTime e1 < rawTime e2` but `corrTime (decode e1) > corrTime (decode e2)`. Then
`(map decode . arrangeBad) [e1,e2] = [d1,d2]` while `(arrangeBad . map decode) [e1,e2] = [d2,d1]`. Square
fails on a two-element witness.

*The fix is to restore the type.* Keep `arrange :: forall a. [a] -> [a]` genuinely shape-only, and lift any
payload-dependent ordering into an explicit, *named, shared* `sortOn key` applied on exactly one side. Once
`arrange` is `forall a`, the square is back for free and the divergence is **impossible by typing.**

### The refactor naturality *licenses*

Two stages duplicate work: ingest does `arrange . map decode . arrange`; a downstream batch does
`map decode . arrange`. Naturality lets you push every `decode` to one side and fuse the arranges:

```
arrange . map decode . arrange
  = arrange . (arrange . map decode)   -- (NAT): push map decode left past one arrange
  = (arrange . arrange) . map decode   -- associativity
```

So all decoding consolidates into a **single** `map decode` at the boundary, and the two `arrange`s collapse
adjacent. The *commutation* step is (NAT) + associativity — **no test needed for that step.**

> **House fence.** `arrange . arrange = arrange` (idempotence) is a **separate** claim needing its own proof;
> naturality does *not* give it. The performance win "decode once, not twice" is sound, but its *correctness*
> rests solely on (NAT).

*Audit trail.* The type signature is the audit trail. Belt-and-suspenders, encode the square as a property test
over QuickCheck's `Fun Int Char` — a heterogeneous random `f` that a monomorphic `[Int]->[Int]` rearranger
could not even be typed into, and whose failing shrink reproduces the two-element witness above.

### A second domain, in brief: keyed dedup over a `Map`

`Data.Map.map :: (a -> b) -> Map k a -> Map k b` makes `Map k` an endofunctor **covariant in the value** (the
key parameter is *not* a functor argument here). A rearranger `compact :: forall a. Map k a -> Map k a` that
prunes keys *without reading values* forces

```
Data.Map.map g . compact = compact . Data.Map.map g   -- prune-then-migrate = migrate-then-prune
```

— exactly what a cache-eviction layer and a schema-migration layer must agree on. Same bug class: if `compact`
secretly evicts by **value** (LRU on the payload), it loses the `forall a`, and a value-migration `g` that
changes the eviction key makes eviction-then-migrate diverge from migrate-then-evict.

> **Two honesty notes.** (a) A `forall k. Ord k => ...` variant is **constrained** polymorphism: its free
> theorem quantifies only over **order-preserving (monotone) key maps / `Ord`-homomorphisms**, *not* arbitrary
> key functions. (b) Naturality gives the square; it does **not** give that `compact` is idempotent or that it
> commutes with `union` — separate inductive obligations.

---

## (v) The cross-field web — the same arrow, by genuine structural rhyme

Each line is the *same shape*: **a thing parametric over an unspecified object, forced by that parametricity to
commute with every change of object** — a (di)natural transformation, an end $\int_x \mathbf{C}(Fx, Gx)$.

- **Representation theory — Schur's lemma.** A `forall a`-polymorphic map between two functors is an element of
  $\mathrm{Nat}(F,G)$; a $G$-equivariant map between two *irreducible* representations is an element of
  $\mathrm{Hom}_G(V,W)$, and Schur says that hom is $0$- or $1$-dimensional. The *exact* analogue of "how many
  natural transformations $[] \Rightarrow []$ are there?" — both are *intertwiners*, both counted by an end.
- **Algebraic topology — naturality of the connecting homomorphism.** The snake-lemma map
  $\delta : H_n(C) \to H_{n-1}(A)$ is defined by a diagram chase and is **natural in the short exact sequence** —
  a map forced to exist and to commute with every morphism of the indexing data, i.e. a wedge of an end/coend.
- **Differential geometry — naturality of `d`, and tensors as `forall`.** The exterior derivative commutes with
  every pullback (`d ∘ φ* = φ* ∘ d`): a natural transformation $\Omega^k \Rightarrow \Omega^{k+1}$ between
  *contravariant* functors on **Man** — the *same* variance flip you debugged in §ii.5a. "A tensor is multilinear
  and natural in the choice of basis" is literally a `forall`-parametricity statement; physicists call it
  *covariance*, and Reynolds motivated abstraction with exactly this relational invariance.
- **Linear algebra — canonical vs. non-canonical iso.** $V \cong V^{**}$ is **natural** (a transformation that
  *is* an iso); $V \cong V^{*}$ is iso-only-*non*-naturally because $V^{*}$ is **contravariant** — the precise
  "find where the iso fails" of §ii.5a and §ii.6, with the dual space playing `Op`.
- **Logic / proof theory — Curry–Howard.** `forall a. a -> a` has a *unique* inhabitant because parametricity
  (the relational interpretation of second-order ∀) forces it; free theorems are the *operational* face of
  System F's logical relation (Reynolds / Girard).
- **Database theory — generic queries.** A "generic" query must commute with every permutation/embedding of the
  data domain (the genericity criterion): a `forall a` map respecting all data isomorphisms — Reynolds in
  disguise, and the reason `reverse`-like queries cannot invent atoms.
- **Cryptography / security — non-interference.** Relational parametricity *is* the proof technique behind
  information-flow non-interference: "related inputs give related outputs" is "a low observer cannot distinguish
  high inputs," and `seq`/exceptions (§ii.7) are precisely the *covert channels* that break the free theorem.
- **Physics — gauge / coordinate invariance.** A law `forall frame` that "looks the same in every frame" is a
  natural transformation over the groupoid of frame changes; the quantities that are *not* invariant (Christoffel
  symbols, $V^{*}$-like objects) are the contravariant escapees of §ii.5a.

---

## (vi) Problems (Arnold-style)

1. PROBLEM 1 (the warm-up that is secretly the whole course). Let r : forall a. [a] -> [a] be ANY closed term of that type (reverse, tail, take 3, const [], cycle-then-take, ...). Working only from the type, derive the free theorem and read off map f . r = r . map f for every f : a -> b. Name the source and target functors of the natural transformation you produced and their variance. Then the sting: this type has MANY inhabitants, all satisfying the SAME square — so naturality does NOT pin down r. Exhibit two genuinely different inhabitants that are both natural [] ⇒ [], and state in one line the extra data a category theorist needs to recover r uniquely. (Hint: how many natural transformations [] ⇒ [] are there, and what are they in bijection with?)

2. PROBLEM 2 (the contravariant trap). Consider s : forall a. (a -> r) -> (a -> r) for a FIXED result type r — an endo on the CONTRAVARIANT functor Op r (Op r a = a -> r). Write down what parametricity gives. You get a square, but the vertical arrows go the WRONG way because Op r is contravariant. Show by an explicit element-chase that for f : a -> b the only law parametricity licenses is s_A(g . f) = (s_B g) . f (precomposition, f on the INSIDE), and that the naive covariant law (f on the outside) is FALSE in general — give a concrete r, a concrete s, and an f that breaks it. State precisely which functor's naturality you proved and in which category (Hask^op) it lives.

3. PROBLEM 3 (where a recurs with both variances — dinaturality). The Yoneda witness coyo : forall b. (a -> b) -> f b has b occurring both positively and negatively. (a) Explain in one sentence why the naturality square fails to typecheck. (b) State the dinaturality hexagon parametricity gives instead, naming the difunctor T : Hask^op × Hask -> Set whose diagonal is your type. (c) Run the dinaturality condition and show it forces coyo k = fmap k (coyo id) — parametricity ALONE collapses the polymorphic function to a single f a value coyo id (this is the covariant Yoneda lemma as a free theorem; the genuine CoYoneda is the dual coend exists b. (f b, b -> a)). Note carefully: you proved the MAP is determined; you did NOT thereby prove f is a functor — fmap's laws are a separate hypothesis you USED, not concluded.

4. PROBLEM 4 (find where the iso fails — Church / Böhm–Berarducci). The encoding claims [a] ≅ forall r. (a -> r -> r) -> r -> r, naturally in a (note the FIXED argument order: cons :: a -> r -> r first, then nil :: r — the flip foldr shape used in the module). (a) Write the two maps to and fro and verify fro . to = id on [1,2,3] by an explicit element-chase. (b) The sting: the other direction to . fro = id is the half that is NOT free — parametricity delivers it, but only because every inhabitant is parametric. Pinpoint exactly which inhabitant of the encoding type would be a COUNTEREXAMPLE to the iso if parametricity failed, and name the language feature (Problem 6) whose presence would let that counterexample exist. (c) State, with variance, the functor a ↦ forall r. (a -> r -> r) -> r -> r and confirm to/fro are natural in a; say one sentence on why this is an ISO here but only a one-way ⇒ would survive if you dropped the parametricity hypothesis.

5. PROBLEM 5 (the lens end projects onto view and over — discharge the get/set fence). Read forall a. F a -> G a as the end ∫_a Set(Fa, Ga) = Nat(F,G). (a) For the CoYoneda coend ∫^b (b -> a) × f b (the genuine CoYoneda, dual to Problem 3's Yoneda), use the coend's universal property (its co-wedge condition is exactly the dinaturality of Problem 3) to show it is ≅ f a; identify the connecting map f a -> ∫^b (b->a) × f b (the co-wedge injection at b = a) and the map back. (b) Escalation: the lens type forall f. Functor f => (a -> f a) -> (s -> f s) (Lesson 0007) is a single end ∫_f; show that instantiating f := Const a gives view and f := Identity gives over — the two ends of the same forall. State which projection is a retract and which is not. Then DISCHARGE the house fence: exhibit a PARAMETRIC inhabitant of the lens type whose induced get/set pair violates the get-set law (e.g. a constant getter), proving the forall gives the get/set bijection + naturality FOR FREE but NOT the three lens laws — and note the free theorem is quantified over Functor-homomorphisms only, never 'for all f'.

6. PROBLEM 6 (the limits — where every free theorem above is conditional). Each earlier problem assumed the ⊥-free, seq-free fragment. Break it. (a) seq: show seq distinguishes ⊥ from \_ -> ⊥, and use this to argue that the Problem-1 free theorem map f . r = r . map f can FAIL in full Hask with seq for a strict r and strict f. (b) bottom / exceptions: explain why the correct setting is not Set but a category of pointed domains with strict-vs-lazy maps, and why parametricity must then be stated over STRICT, bottom-reflecting (admissible) relations, narrowing every free theorem. (c) One sentence: which house-rule did the naive Problems 1–5 quietly rely on, and what is the minimal hypothesis (a ranges over pointed domains, relations admissible) that buys the theorems back? (Johann & Voigtländer, POPL 2004.)

7. PROBLEM 7 (the engineering chase). A replay pipeline has arrange :: forall a. [a] -> [a] (shape-only windowing) and decode :: RawEvent -> DomainEvent. (a) State the load-bearing law as a naturality square with f := decode, and explain why the type alone discharges it. (b) Someone replaces arrange with arrangeBad = sortOn eventTimestamp, and decode derives a corrected (skew-adjusted) timestamp. Produce the explicit two-element witness e1, e2 on which map decode . arrangeBad /= arrangeBad . map decode, and explain why separate unit tests of arrange and decode stay green. (c) Justify the consolidation arrange . map decode . arrange = (arrange . arrange) . map decode citing exactly (NAT) + associativity — then state precisely which further step (idempotence arrange.arrange = arrange) is NOT licensed by naturality and needs its own proof.

### The discharge ledger (the referee will check this)

- **FREE (parametricity ⇒ the square):** for `r : forall a. [a] -> [a]`, the naturality square
  `map f . r = r . map f` of `[] ⇒ []` (both covariant endofunctors **Hask → Hask**). One-way, about *one* `r`;
  the collapse of Reynolds' relational theorem at `graph(f)`.
- **FREE, but only the OPPOSITE square:** for contravariant `Op r`, precomposition `s(g∘f) = s(g)∘f`, naturality
  in $\mathbf{Hask}^{op}$. The naive covariant law is *false*.
- **FREE, but DINATURAL not natural:** mixed-variance `a` (Yoneda) gives the dinaturality hexagon; ordinary
  naturality is ill-typed. Parametricity *collapses* `coyo` to `fmap (·) (coyo id)`.
- **NOT free from the square alone:** *uniqueness* of `r`; the **functor laws** of `f` (Yoneda *uses* them);
  the **three lens laws** (0007 — only the get/set bijection + naturality are free, witnessed by a parametric
  inhabitant breaking `get-set`); the `to . fro = id` half of an encoding iso *without* the parametricity
  hypothesis.
- **NOT free at all:** anything under `seq`/⊥/exceptions — the free theorems hold only in the admissible-relations
  fragment over pointed domains, and fail verbatim in full `Hask`.
- **CONSTRAINED-polymorphism caveat:** `forall f. Functor f => …` gives a free theorem over **`Functor`-respecting
  relations only**; say "over `Functor`-homomorphisms," never "for all `f`."

---

## (vii) Read next (specific homes)

- **Wadler, *Theorems for Free!* (FPCA 1989), §2–§4** — the mechanical recipe of §ii.3; his `r : ∀a.[a]→[a]`
  example *is* Problem 1.
- **Reynolds, *Types, Abstraction and Parametric Polymorphism* (IFIP 1983)** — the abstraction theorem itself,
  the source of "parametricity is relational, strictly stronger than function-graph naturality."
- **Bainbridge, Freyd, Scedrov, Scott, *Functorial Polymorphism* (TCS 1990)** — dinaturality and why mixed
  variance forces the hexagon, not the square.
- **Mac Lane, *CWM*, §IX.4–§IX.6 (ends & coends), §V.3 (Yoneda)** — the $\int_a$ / $\int^a$ calculus behind §ii.5.
- **Loregian, *(Co)end Calculus* (CUP 2021), Ch. 1–2** — the cleanest modern derivation of
  $\mathrm{Nat}(F,G) = \int_a \mathbf{Set}(Fa, Ga)$ and the Yoneda/CoYoneda coends.
- **Böhm & Berarducci (1985); CTFP §2.5–§2.6 (Yoneda) + §10 (F-algebras / Church encodings)** — §ii.5b's encoding
  isos and exactly which half is free. (CTFP is the local `.tex`, quotable directly per NOTES.)
- **Johann & Voigtländer, *Free theorems in the presence of `seq`* (POPL 2004)** — §ii.7's corrected theorems over
  admissible relations and pointed domains.
- **In this curriculum:** 0004 (contravariance — the variance flip of §ii.5a), 0005 (natural transformations — the
  one-way ⇒), 0006 (Yoneda — the factory/unbox bijection and CPS, which §ii.5b reads as a free theorem), 0007
  (lenses = NTs — the `Const`/`Identity` projection of Problem 5, and the get/set-bijection-vs-laws fence we are
  scrupulously reusing here). **Yukita does not reach parametricity or ends/coends — this room is CTFP-and-papers
  territory.**
