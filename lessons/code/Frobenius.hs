{-# LANGUAGE ScopedTypeVariables   #-}
{-# LANGUAGE RankNTypes            #-}
{-# LANGUAGE AllowAmbiguousTypes   #-}
{-# LANGUAGE TypeApplications      #-}
{-# LANGUAGE FlexibleInstances     #-}
{-# LANGUAGE FlexibleContexts      #-}
{-# LANGUAGE GeneralisedNewtypeDeriving #-}
{-# LANGUAGE DerivingStrategies    #-}
{-# LANGUAGE InstanceSigs          #-}
{-# LANGUAGE DeriveFunctor         #-}

-- |
-- Module      : Frobenius
-- Description : The Frobenius endomorphism as a NATURAL TRANSFORMATION Id => Id
--               on the category CRing_p of commutative F_p-algebras.
--
-- The headline arrow is  frob : x |-> x^p,  a /natural endomorphism of the
-- identity functor/ on commutative rings of characteristic p. Its naturality
-- square IS the ring-homomorphism law, read sideways. It is a natural
-- transformation (one-way =>), NOT a natural isomorphism: on F_p[t] the element
-- t has no p-th root, so frob is not surjective.
--
-- WHY THIS MODULE IS NOT THE  forall a. f a -> g a  STORY.
-- Frobenius lives one level DOWN from optics/traverse: both source and target
-- functors are Id, so there is no payload-polymorphism to quantify. The only
-- polymorphism available is over the *carrier ring*, expressed as a CONSTRAINT
--     frob :: forall r. CharP r => r -> r.
-- The "free theorem" you get is therefore /constrained/ parametricity: it is
-- quantified over CharP-respecting maps only -- and even that needs the caveat
-- below, because a Haskell type class cannot enforce the algebraic laws.
--
-- No compiler was available; every type below is reasoned by hand.
module Frobenius
  ( -- * The category CRing_p as a class
    CharP (..)
  , freshmansDream
    -- * The natural transformation Frob : Id => Id
  , frob
  , powMod
    -- * Naturality (the ring-hom law, read sideways)
  , Hom (..)
  , naturalitySquare
  , prop_frob_natural
    -- * Where it IS iso, and where it is not
  , prop_frob_endo_not_surjective_witness
  , prop_perfect_field_frob_bijective
    -- * Carriers to test against
  , Fp (..)
  , F4 (..)
  , PolyF2 (..)
    -- * Adjacent ideas, honestly typed
  , artinSchreier          -- additive cousin  x |-> x^p - x
  , Perfection (..)        -- the perfection (limit along Frob)
  , AdamsLike (..)         -- the lambda-ring rhyme  psi^p
  , center                 -- End(Id) = natural endomorphisms of Id = the "centre"
  ) where

import Data.List (nub, sort)

-- ---------------------------------------------------------------------------
-- I.  THE CATEGORY  CRing_p  AS A CONSTRAINT
-- ---------------------------------------------------------------------------
--
-- SOURCE CATEGORY  = TARGET CATEGORY = CRing_p
--   objects   : commutative rings R in which p . 1 = 0 (characteristic p)
--   morphisms : ring homomorphisms (preserve 0,1,(+),(*))
--   VARIANCE  : the functors below are BOTH the identity functor Id : CRing_p
--               -> CRing_p, which is COVARIANT. There are no contravariant
--               turns here (contrast the double-dual room, where two
--               contravariant turns of (-)* cancelled). Frobenius is
--               Frob : Id => Id, an endo-natural-transformation.
--
-- We model an object of CRing_p as an instance of CharP. The class CANNOT, by
-- itself, certify that an instance is a lawful commutative ring of char p --
-- that is a proof obligation on each instance (see the laws block). This is the
-- same honesty as every "underlying-set model" in the essay: the type carries
-- the operations; the algebra lives in the discharged laws, not in the kernel.

class CharP r where
  -- | The characteristic p (a positive prime). Carried as a value-level proxy
  --   so 'frob' can read it; an argument is used rather than 'Proxy' to keep
  --   the teaching module pragma-light. The argument is ignored.
  charP :: r -> Integer
  zero  :: r
  one   :: r
  add   :: r -> r -> r
  mul   :: r -> r -> r
  neg   :: r -> r

-- LAWS each CharP instance must satisfy (NOT enforced by the type; proved per
-- instance). These are the object axioms of CRing_p:
--   (R1) (r, add, zero, neg)        is an abelian group
--   (R2) (r, mul, one)              is a commutative monoid
--   (R3) mul distributes over add
--   (R4) charP-many copies of one sum to zero:  p . one = zero,  p = charP _
-- It is (R4) that makes the freshman's dream true and Frobenius additive.

-- | The freshman's dream as a *checkable* statement, parameterised by the
--   carrier. Returns True iff  (x+y)^p == x^p + y^p  for the given pair.
--   This is the additive half of "frob is a ring hom"; it holds in CRing_p
--   because every middle binomial C(p,k), 0<k<p, is divisible by p, hence
--   killed by (R4). (Verified by hand for p in {2,3,5,7}.)
freshmansDream :: (CharP r, Eq r) => r -> r -> Bool
freshmansDream x y = frob (x `add` y) == (frob x `add` frob y)

-- ---------------------------------------------------------------------------
-- II.  THE NATURAL TRANSFORMATION  Frob : Id => Id
-- ---------------------------------------------------------------------------
--
-- The component at the object R is  frob_R : R -> R,  x |-> x^p.
-- Because both functors are Id, there is exactly ONE component per object and
-- the "family" is just this single polymorphic function. The  forall r. CharP r
-- =>  is the categorical  "for every object R of CRing_p".

-- | x |-> x^p, built from ring operations ALONE (no Int peeking, no special
--   cases) -- exactly as Frobenius is defined purely in ring ops. That
--   discipline is what will make naturality automatic for honest homs.
frob :: forall r. CharP r => r -> r
frob x = powMod (charP x) x

-- | n-fold product  x^n  via the ring's own 'mul'. Total for n >= 0; for the
--   Frobenius use site n = p >= 2.
powMod :: CharP r => Integer -> r -> r
powMod n x = go n one
  where
    go 0 acc = acc
    go k acc = go (k - 1) (acc `mul` x)

-- ---------------------------------------------------------------------------
-- III.  NATURALITY  =  THE RING-HOM LAW, READ SIDEWAYS
-- ---------------------------------------------------------------------------
--
-- The naturality square, for a ring homomorphism  f : R -> S :
--
--            f
--      R ---------> S
--      |            |
--  frob|            |frob        frob_S . f  ==  f . frob_R
--      v            v
--      R ---------> S
--            f
--
-- THE EQUATION (commented), then the QuickCheck property.
--
--   frob (f x)  ==  f (frob x)         for every ring hom f and every x
--
-- PROOF (the discharge Arnold demands; one line):
--   f (frob x) = f (x * x * ... * x)            -- p factors, by def of frob
--              = f x * f x * ... * f x          -- f preserves (*), p-1 times
--              = (f x)^p
--              = frob (f x).                     -- def of frob
-- Naturality is LITERALLY  f(x^p) = f(x)^p, i.e. the multiplicative hom law
-- applied to a p-fold product. It is NOT a separate theorem layered on the
-- category; it is the morphism axiom of CRing_p, read sideways. The additive
-- hom law plays no role here -- which is why this proof is by induction on p,
-- not by parametricity.

-- | A bundled ring homomorphism R -> S between two CharP carriers. We bundle it
--   so the QuickCheck property can range over homs explicitly. The field 'runHom'
--   is REQUIRED to satisfy the hom laws (preserve 0,1,(+),(*)); that obligation
--   is on whoever constructs the Hom, exactly mirroring "constrained
--   parametricity quantifies over C-homomorphisms only".
data Hom r s = Hom { runHom :: r -> s }

-- | The naturality square as a pair of equal endpoints. Both sides have type s.
naturalitySquare :: (CharP r, CharP s) => Hom r s -> r -> (s, s)
naturalitySquare (Hom f) x = ( frob (f x)      -- down-then-across: frob_S . f
                             , f (frob x) )     -- across-then-down: f . frob_R

-- | QuickCheck property: the square commutes for the supplied hom and element.
--   (Signature is QuickCheck-shaped; import Test.QuickCheck to run. The 'Eq s'
--   is unavoidable -- you cannot assert '==' without it.)
prop_frob_natural :: (CharP r, CharP s, Eq s) => Hom r s -> r -> Bool
prop_frob_natural h x = uncurry (==) (naturalitySquare h x)

-- USAGE (commented; needs QuickCheck + Arbitrary instances for the carriers):
--   quickCheck (\x y -> prop_frob_natural (Hom fromFp2 :: Hom Fp F4dummy) ... )
-- In practice you fix a finite carrier, enumerate it exhaustively (finite
-- fields are small), and assert the square on every element + every hom.

-- ---------------------------------------------------------------------------
-- IV.  ONE-WAY =>, NOT A NATURAL ISO: WHERE IT IS ISO, WHAT OBSTRUCTS IT
-- ---------------------------------------------------------------------------
--
-- Frob is a natural ENDO-transformation Id => Id. It is a natural ISO exactly
-- on the full subcategory of PERFECT rings (every element has a unique p-th
-- root); on a perfect FIELD frob is a field automorphism. It FAILS to be iso in
-- general: on F_p[t], t has no p-th root, so frob is not surjective -- the
-- obstruction is the missing root, witnessed below.
--
-- This is the analogue of "ev is a natural iso only on finite-dimensional
-- spaces": same natural transformation everywhere, natural iso only on a
-- subcategory.

-- | Witness that frob is NOT surjective on F_2[t]: there is no q with q^2 == t.
--   Returns True meaning "no square root of t was found among low-degree
--   polynomials" (a finite, conclusive search because deg(q^2) = 2 deg q, so
--   any root would have degree at most 1, and we enumerate all of those).
prop_frob_endo_not_surjective_witness :: Bool
prop_frob_endo_not_surjective_witness =
    null [ q | q <- candidates, frob q == t ]
  where
    -- All polynomials of degree <= 1 over F_2: a + b t, a,b in {0,1}.
    candidates = [ PolyF2 cs | cs <- [[], [1], [0,1], [1,1]] ]
    t = PolyF2 [0,1]    -- the polynomial t

-- | On a PERFECT field (here F_4, a finite field) frob is a bijection: it is
--   injective (a field hom has trivial kernel) and, the domain being finite,
--   therefore surjective. We check bijectivity by enumeration.
prop_perfect_field_frob_bijective :: Bool
prop_perfect_field_frob_bijective =
    sort (map frob universeF4) == sort universeF4
    && length (nub (map frob universeF4)) == length universeF4

-- ---------------------------------------------------------------------------
-- V.  THREE CONCRETE CARRIERS (objects of CRing_p) TO CHASE ELEMENTS THROUGH
-- ---------------------------------------------------------------------------

-- | The prime field F_p, modelled at p = 2 for the runnable examples.
--   (Generalise by carrying p; kept concrete for clarity.)
newtype Fp = Fp Int deriving stock (Eq, Show)

instance CharP Fp where
  charP _              = 2
  zero                 = Fp 0
  one                  = Fp 1
  add  (Fp a) (Fp b)   = Fp ((a + b) `mod` 2)
  mul  (Fp a) (Fp b)   = Fp ((a * b) `mod` 2)
  neg  (Fp a)          = Fp ((negate a) `mod` 2)

-- | The field F_4 = F_2[w]/(w^2 + w + 1), elements  c0 + c1 w  as (c0,c1).
--   w^2 = w + 1. This is a PERFECT field; frob is its nontrivial automorphism
--   (the "complex conjugation" of F_4), swapping the two roots of w^2+w+1.
data F4 = F4 Int Int deriving stock (Eq, Show)

universeF4 :: [F4]
universeF4 = [ F4 a b | a <- [0,1], b <- [0,1] ]

instance CharP F4 where
  charP _                 = 2
  zero                    = F4 0 0
  one                     = F4 1 0
  add (F4 a b) (F4 c d)   = F4 ((a + c) `mod` 2) ((b + d) `mod` 2)
  neg (F4 a b)            = F4 (a `mod` 2) (b `mod` 2)   -- char 2: -x = x
  -- (a0 + a1 w)(b0 + b1 w) = a0 b0 + (a0 b1 + a1 b0) w + a1 b1 w^2,  w^2 = w+1
  mul (F4 a0 a1) (F4 b0 b1) =
    let c0 = a0 * b0
        c1 = a0 * b1 + a1 * b0
        hi = a1 * b1                      -- coefficient of w^2 = w + 1
    in  F4 ((c0 + hi) `mod` 2) ((c1 + hi) `mod` 2)

-- | The polynomial ring F_2[t], coefficients low-to-high; trailing zeros
--   trimmed by 'norm'. This is the standard witness that Frobenius is NOT
--   surjective (t is not a square).
newtype PolyF2 = PolyF2 { coeffs :: [Int] } deriving stock (Show)

instance Eq PolyF2 where
  PolyF2 a == PolyF2 b = norm a == norm b

norm :: [Int] -> [Int]
norm = reverse . dropWhile (== 0) . reverse . map (`mod` 2)

instance CharP PolyF2 where
  charP _ = 2
  zero    = PolyF2 []
  one     = PolyF2 [1]
  neg p   = p                                   -- char 2
  add (PolyF2 a) (PolyF2 b) = PolyF2 (norm (zipLong (+) a b))
  mul (PolyF2 a) (PolyF2 b) = PolyF2 (norm (convolve a b))

zipLong :: (Int -> Int -> Int) -> [Int] -> [Int] -> [Int]
zipLong f = go
  where
    go []       ys       = ys
    go xs       []       = xs
    go (x : xs) (y : ys) = f x y : go xs ys

convolve :: [Int] -> [Int] -> [Int]
convolve [] _  = []
convolve _  [] = []
convolve a  b  =
  [ sum [ a !! i * b !! (k - i)
        | i <- [0 .. k], i < length a, k - i < length b ]
  | k <- [0 .. length a + length b - 2] ]

-- ---------------------------------------------------------------------------
-- VI.  ADJACENT IDEAS, HONESTLY TYPED
-- ---------------------------------------------------------------------------

-- (a) ARTIN-SCHREIER: the ADDITIVE cousin of Frobenius.
--   Whereas frob is multiplicative-looking but secretly additive, the
--   Artin-Schreier map  AS(x) = x^p - x  is an ADDITIVE group endomorphism
--   (a hom of (R,+)), NOT a ring hom. Its kernel is exactly F_p (the frob
--   fixed points, x^p = x), and over a field its surjectivity / failure governs
--   degree-p Artin-Schreier extensions -- the char-p analogue of Kummer theory.
--   It is NOT a natural transformation Id => Id of /rings/, only of the
--   underlying ADDITIVE-GROUP functor; do not over-claim. Naturality of AS
--   holds for ADDITIVE-group homs, again by the hom law, not by parametricity.
artinSchreier :: CharP r => r -> r
artinSchreier x = frob x `add` neg x        -- x^p - x

-- (b) PERFECTION: where frob BECOMES a natural iso.
--   The perfection of R is the inverse limit  lim( ... -> R -> R -> R )  along
--   frob, i.e. compatible sequences (x0, x1, x2, ...) with x_{i}^p = x_{i-1}.
--   On the perfection, frob is invertible by construction -- you can always
--   take a p-th root by shifting the index. This is the colimit/limit "free
--   construction" rhyme: perfection is the universal perfect ring receiving R.
--   Typed as an infinite stream of consistent roots:
newtype Perfection r = Perfection { roots :: [r] }   -- roots !! i is a p^i-th root layer
  -- INVARIANT (proof obligation):  frob (roots !! (i+1)) == roots !! i  for all i.
  -- frobP is then a bijection with explicit inverse 'unfrobP':
  --   frobP   (Perfection xs) = Perfection (map frob xs)          -- shifts values up
  --   unfrobP (Perfection xs) = Perfection (drop 1 xs)            -- shifts index: take a root
  -- The two are mutually inverse BY THE INVARIANT, which is exactly the
  -- statement "on the perfection, Frob is a natural ISO".

-- (c) LAMBDA-RING / ADAMS-OPERATION rhyme.
--   In a lambda-ring the Adams operations  psi^n  are ring endomorphisms with
--   psi^m . psi^n = psi^{mn}, and for a prime p,  psi^p(x) === x^p  (mod p).
--   So Frobenius is the "mod p shadow" of psi^p: the lambda-ring axioms make
--   psi^p a NATURAL ring endomorphism (natural transformation Id => Id of
--   lambda-rings), and reducing mod p collapses it onto Frobenius. The class
--   below isolates JUST the structural fact we use -- psi^p is a natural
--   endomorphism of Id -- WITHOUT claiming the full lambda-ring axioms (those
--   are extra laws, not free theorems).
class CharP r => AdamsLike r where
  psiP :: r -> r
  -- LAW (obligation):  psiP === frob  on the F_p-reduction; and psiP is a ring
  --   endomorphism. Naturality of psiP is, again, the hom law read sideways.

-- (d) THE CENTRE  End(Id).
--   Natural endomorphisms of the identity functor form a commutative monoid
--   under composition -- the categorical "centre" End(Id) of the category. Frob
--   is one distinguished element of End(Id) for CRing_p; the identity nat-trans
--   is its unit; psi^p (mod p) lands on the same element. 'center' packages a
--   natural endomorphism of Id as exactly a constrained polymorphic function,
--   which is the Haskell spelling of an element of End(Id):
type Center = forall r. CharP r => r -> r   -- an element of End(Id) on CRing_p

center :: Center -> Center
center = id     -- identity on End(Id); present to NAME the type Center.
                -- 'frob' and 'id' are both inhabitants:  center frob, center id.

-- WHAT PARAMETRICITY GIVES vs WHAT NEEDS A SEPARATE PROOF (the load-bearing
-- distinction; see the structured claims):
--
--   * 'frob :: forall r. CharP r => r -> r' is CONSTRAINED polymorphism. Its
--     free theorem is quantified over CharP-respecting relations only -- morally
--     over ring homomorphisms. BUT a Haskell class cannot enforce the ring laws,
--     so the honest statement is: IF f is a genuine ring hom THEN the naturality
--     square commutes -- and that implication is proved by the one-line
--     induction in section III, NOT delivered by 'forall' alone.
--
--   * Parametricity here does NOT give: the additive hom law (freshman's dream;
--     that needs (R4) + binomial divisibility), idempotence-or-not, surjectivity
--     (it is FALSE in general), or the lambda-ring identities. Each is a separate
--     discharge.
--
--   * Crucially, the unconstrained 'forall a. f a -> g a' free-theorem machinery
--     -- the one that powers reverse/traverse/lenses elsewhere in the course --
--     does NOT apply, because Frob's source and target functors are both Id:
--     there is no payload type to quantify over. The polymorphism that buys us
--     anything is the CARRIER polymorphism 'forall r. CharP r', a different and
--     weaker lever.
