{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE EmptyDataDecls #-}   -- for the abstract `data Kbar` (GHC-default-on; listed for honesty)

-- | The fiber functor as a contravariant representable, and the Galois group as Aut(Fib).
--
--   Categories (House Rule 1):
--     Source  : finite étale k-algebras, k-algebra homs   (here: products of GF2, GF4)
--     Target  : FinSet  (later G-FinSet_cont)
--     Fib = Hom_{k-alg}(-, k̄) : FÉt_k^op -> FinSet        -- CONTRAVARIANT in the algebra
--     σ ∈ Gal acts by POST-composition in the k̄ slot      -- the SEPARATE covariant functoriality
--
--   η^σ : Fib ⇒ Fib,  η^σ_A(x) = σ ∘ x.  Naturality square ≡ associativity of (∘).
--
--   We model a single finite Galois situation concretely so the law is QuickCheck-runnable:
--     k = GF(2),  k̄-stand-in = GF(4) over GF(2),  Gal(GF4/GF2) = C2 = {id, Frobenius}.
--
--   Pragmas: RankNTypes is genuinely required (GalNT/fromNT/collapse). EmptyDataDecls is needed
--   for `data Kbar` but is GHC-default-on. ScopedTypeVariables is NOT used and is omitted.
module FiberFunctor where

import Test.QuickCheck

-- ---------------------------------------------------------------------------
-- k̄ stand-in:  GF(4) = GF(2)[t]/(t²+t+1), elements {0,1,w,w²} encoded as 0..3.
-- ---------------------------------------------------------------------------
newtype GF4 = GF4 Int deriving (Eq, Ord)

instance Show GF4 where show (GF4 n) = ["0","1","w","w2"] !! (n `mod` 4)
instance Arbitrary GF4 where arbitrary = GF4 <$> elements [0,1,2,3]

-- Frobenius φ(x) = x²  is THE nontrivial element of Gal(GF4/GF2).
-- On {0,1,w,w²}:  0↦0, 1↦1, w↦w², w²↦w.
frob :: GF4 -> GF4
frob (GF4 0) = GF4 0
frob (GF4 1) = GF4 1
frob (GF4 2) = GF4 3      -- w  ↦ w²
frob (GF4 3) = GF4 2      -- w² ↦ w
frob (GF4 _) = error "GF4 out of range"

-- The Galois group  G = Gal(GF4/GF2) = { Id, Frob },  C2.
data Gal = Id | Frob deriving (Eq, Show, Enum, Bounded)

runGal :: Gal -> (GF4 -> GF4)            -- σ as an actual field automorphism k̄ → k̄
runGal Id   = id
runGal Frob = frob

instance Arbitrary Gal where arbitrary = elements [Id, Frob]

-- Frobenius² = id on a degree-2 extension; this is the GROUP law on G (NOT free; an equation).
compose :: Gal -> Gal -> Gal
compose Id   t    = t
compose s    Id   = s
compose Frob Frob = Id

-- ---------------------------------------------------------------------------
-- Fib(A) = Hom_{k-alg}(A, k̄), modelled as the contravariant reader  a -> GF4.
-- ---------------------------------------------------------------------------
newtype Fib a = Fib { runFib :: a -> GF4 }

-- Contravariant functoriality in the algebra slot:  φ : A → B  ⇒  Fib(φ) : Fib B → Fib A.
-- This is PREcomposition (a pullback of points) — the naturality VERTICAL leg.
contramapFib :: (a -> b) -> Fib b -> Fib a
contramapFib phi (Fib y) = Fib (y . phi)

-- The natural transformation Fib ⇒ Fib induced by σ ∈ Gal:  η^σ_A(x) = σ ∘ x.
-- Polymorphic in the algebra `a` ⇒ a single natural family (RankNTypes).
type GalNT = forall a. Fib a -> Fib a        -- ∀a. (a -> GF4) -> (a -> GF4)

act :: Gal -> GalNT
act s (Fib x) = Fib (runGal s . x)           -- POST-composition in the k̄ slot

-- (Covariant) YONEDA collapse (Yukita §7.5): a natural family on a representable
-- IS its value at id.  ∀a. (a -> GF4) -> f a  ≅  f GF4  via  (\t -> t id).
-- NB: this is the *covariant* Yoneda lemma, NOT CoYoneda (CoYoneda is the coend form
--   ∃b. (b -> a, f b) ≅ f a).  The arithmetic (t id) is the same either way.
-- fromNT UNWRAPS the newtype Fib so the round-trip below type-checks:
--   act s :: forall a. Fib a -> Fib a, and we read off its value at id as a bare GF4->GF4.
fromNT :: (forall a. Fib a -> Fib a) -> (GF4 -> GF4)
fromNT t = runFib (t (Fib id))

-- Fully-polymorphic Yoneda collapse for any functor f (Yukita §7.5):
collapse :: (forall b. (a -> b) -> f b) -> f a
collapse t = t id

-- ===========================================================================
-- THE NATURALITY LAW.
--
-- As an EQUATION.  For all  φ : A → B  and  y : Fib B:
--      act s (contramapFib φ y)  ==  contramapFib φ (act s y)
--   LHS = Fib (σ . (y . φ))      RHS = Fib ((σ . y) . φ)
--   equal by ASSOCIATIVITY of (.)  — the naturality square IS associativity. (square ONLY)
--
-- As a QuickCheck PROPERTY, probed across a RANDOM migration edge φ (NOT one algebra
-- in isolation — naturality RELATES two algebras through φ).  The migration edge is
-- instantiated at A = B = Bool so only `Fun Bool Bool` / `Fun Bool GF4` need be generable:
-- GF4 has Arbitrary but NO Function/CoArbitrary instance, so `Fun GF4 _` is NOT generable.
-- ===========================================================================
prop_naturality :: Gal -> Fun Bool Bool -> Fun Bool GF4 -> Bool -> Bool
prop_naturality s (Fn phi) (Fn y) a =
  runFib (act s (contramapFib phi (Fib y))) a
    == runFib (contramapFib phi (act s (Fib y))) a
  -- both sides reduce to  runGal s (y (phi a)).

-- σ ↦ act σ is a GROUP HOMOMORPHISM (NOT free from the forall — proven by the equation).
prop_homomorphism :: Gal -> Gal -> GF4 -> Bool
prop_homomorphism s t v =
  runFib (act (compose s t) (Fib (\() -> v))) ()
    == runFib (act s (act t (Fib (\() -> v)))) ()
  -- (στ)_A(x) = σ_A(τ_A(x)) at A = (), x = const v.

-- INJECTIVITY G ↪ Aut(Fib): probe the natural family at A = GF4 with x = id : Fib(k̄).
-- Read σ off POINTWISE (compare GF4 values, never functions — there is no Eq (GF4 -> GF4)).
-- The recovered map equals runGal s at every v:
prop_faithful :: Gal -> GF4 -> Bool
prop_faithful s v =
  runFib (act s (Fib id)) v == runGal s v

-- Genuine faithfulness = distinct σ give distinct action, exhibited at a SEPARATING
-- generator w = GF4 2 (frob w = w² /= w): Id and Frob are distinguished there.
prop_faithful_separates :: Bool
prop_faithful_separates =
  runFib (act Id (Fib id)) (GF4 2) /= runFib (act Frob (Fib id)) (GF4 2)

-- YONEDA round-trip: act σ recovered from its image under fromNT. Recovery via the
-- naturality square is the parametricity-FREE half; that the recovered GF4->GF4 is a FIELD
-- AUTOMORPHISM (= runGal σ) is the separately-true fact.  fromNT unwraps the newtype, so
-- `fromNT (act s)` type-checks (act s :: forall a. Fib a -> Fib a).
prop_yoneda_roundtrip :: Gal -> GF4 -> Bool
prop_yoneda_roundtrip s v = fromNT (act s) v == runGal s v

-- WHAT IS NOT FREE, made undeniable: a type-correct, perfectly NATURAL endo that is NOT
-- Galois. fromNT of an arbitrary natural endo yields some GF4->GF4 that need be neither a
-- k-algebra hom nor invertible. Only {id, frob} are Galois. The forall does NOT carve out G.
notGalois :: GalNT
notGalois (Fib x) = Fib (const (GF4 0) . x)   -- collapses to 0; natural, but not a field map.

prop_notGalois_is_natural :: Fun Bool GF4 -> Fun Bool Bool -> Bool -> Bool
prop_notGalois_is_natural (Fn y) (Fn phi) a =
  runFib (notGalois (contramapFib phi (Fib y))) a
    == runFib (contramapFib phi (notGalois (Fib y))) a
  -- it STILL satisfies naturality, yet it is NOT in Gal.

-- ===========================================================================
-- ENGINEERING MIRROR (§iv): the SAME square as a deployment-router invariant.
-- A binding A -> k̄ wrapped so the ONLY operations are pre/post-composition.
-- (Distinct names to coexist with Fib above; Kbar kept abstract via EmptyDataDecls.)
-- ===========================================================================
data Kbar

newtype Bind a = Bind { runBind :: a -> Kbar }

pull :: (a -> b) -> Bind b -> Bind a              -- Fib(φ): PREcomposition (structural reindex)
pull phi (Bind x) = Bind (x . phi)

newtype Epoch = Epoch { runEpoch :: Kbar -> Kbar } -- σ : k̄ -> k̄ : ONE global endo

rotate :: Epoch -> Bind a -> Bind a               -- ρ(σ)_a: POSTcomposition
rotate (Epoch s) (Bind x) = Bind (s . x)          -- σ · x = σ ∘ x

-- Naturality square, FREE from parametricity in `a` (rotate s . pull phi = pull phi . rotate s):
--   rotate s (pull phi (Bind x)) = Bind (s . (x . phi))
--   pull phi (rotate s (Bind x)) = Bind ((s . x) . phi)   -- equal by associativity of (.)
-- HONESTY (House Rule 3): the free theorem gives ONLY this square. It does NOT give that
-- Epoch composition is respected as a law (separate assoc proof), NOR surjectivity/rigidity
-- (Aut(Fib) ≅ Gal) — that is the Galois theorem the type ASSUMES by storing a single Epoch.
-- The refactor's "one σ" rests on surjectivity (EXISTENCE of σ) + injectivity (UNIQUENESS).

main :: IO ()
main = do
  quickCheck prop_naturality
  quickCheck prop_homomorphism
  quickCheck prop_faithful
  quickCheck prop_faithful_separates
  quickCheck prop_yoneda_roundtrip
  quickCheck prop_notGalois_is_natural
