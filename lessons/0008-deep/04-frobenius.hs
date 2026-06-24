{-# LANGUAGE ScopedTypeVariables   #-}
{-# LANGUAGE RankNTypes            #-}
{-# LANGUAGE FlexibleInstances     #-}
{-# LANGUAGE FlexibleContexts      #-}
{-# LANGUAGE DerivingStrategies    #-}

-- | Frobenius as a NATURAL TRANSFORMATION  Frob : Id => Id  on CRing_p
--   (commutative F_p-algebras). x |-> x^p. Naturality IS the ring-hom law read
--   sideways; it is a one-way => (not a natural iso): on F_p[t], t has no p-th
--   root. No compiler was available on this box; every type is reasoned by hand.
--
--   THE CENTRAL DISCIPLINE (house rules): keep apart
--     * Half A  -- each component frob_R is a ring HOM (needs the freshman's
--                  dream: char p + p | C(p,k); a per-object algebra fact), and
--     * Half B  -- the family is NATURAL (one induction on the hom law of f).
--   Constrained parametricity over 'forall r. CharP r =>' gives Half B ONLY
--   along CharP-homomorphisms, and NOT Half A, injectivity, surjectivity, or
--   the lambda-ring identities. Both functors are Id, so there is NO payload
--   type to quantify -- the unconstrained 'forall a. f a -> g a' lever of
--   Lesson 0005 does not apply here. The audit trail is the MATH, not the type.
module Frobenius where

import Data.List (nub, sort)

-- I. The category CRing_p as a CONSTRAINT (Id : CRing_p -> CRing_p, COVARIANT;
--    both source and target functors of Frob are this Id). The class cannot
--    enforce the ring laws; they are per-instance obligations.
class CharP r where
  charP     :: r -> Integer    -- the prime p (value-level proxy; arg ignored)
  zero, one :: r
  add, mul  :: r -> r -> r
  neg       :: r -> r
-- LAWS (proved per instance, NOT by the type):
--   (R1) (r,add,zero,neg) abelian group; (R2) (r,mul,one) commutative monoid;
--   (R3) mul distributes over add; (R4) p . one = zero  (p = charP _).
-- (R4) + "C(p,k) divisible by p for 0<k<p" => the freshman's dream.

-- II. The natural transformation Frob : Id => Id. One component per object;
--     'forall r. CharP r =>' is "for every object R of CRing_p".
frob :: forall r. CharP r => r -> r
frob x = powMod (charP x) x          -- x^p, ring ops ONLY (no Int peeking)

powMod :: CharP r => Integer -> r -> r
powMod n x = go n one where go 0 a = a; go k a = go (k - 1) (a `mul` x)

-- Half A, as a runnable witness (NOT a proof): the freshman's dream.
freshmansDream :: (CharP r, Eq r) => r -> r -> Bool      -- (x+y)^p == x^p + y^p
freshmansDream x y = frob (x `add` y) == (frob x `add` frob y)

-- III. NATURALITY = the ring-hom law, read sideways.
--            f
--      R ---------> S
--      |            |
--  frob|            |frob     frob_S . f  ==  f . frob_R    (the EQUATION)
--      v            v
--      R ---------> S
--            f
-- PROOF (one induction on p): f(x^p) = (f x)^p because f preserves (*).
-- NOT a free theorem here: the additive law is unused; this is the
-- *multiplicative* hom axiom applied to a p-fold product.
data Hom r s = Hom { runHom :: r -> s }    -- caller OWES the hom laws

naturalitySquare :: (CharP r, CharP s) => Hom r s -> r -> (s, s)
naturalitySquare (Hom f) x = (frob (f x), f (frob x))   -- (down-across, across-down)

prop_frob_natural :: (CharP r, CharP s, Eq s) => Hom r s -> r -> Bool   -- QuickCheck
prop_frob_natural h x = uncurry (==) (naturalitySquare h x)

-- IV. One-way =>, NOT a natural iso. Iso exactly on PERFECT rings.
-- Obstruction: frob not surjective on F_2[t] (t has no square root). deg(q^2)
-- = 2 deg q can never equal 1, so searching deg <= 1 is conclusive.
prop_frob_endo_not_surjective_witness :: Bool
prop_frob_endo_not_surjective_witness =
    null [ q | q <- [PolyF2 cs | cs <- [[],[1],[0,1],[1,1]]]   -- {0,1,t,1+t}
             , frob q == PolyF2 [0,1] ]                         -- == t ?

-- Where it IS iso: a finite (hence perfect) field. frob permutes F_4.
prop_perfect_field_frob_bijective :: Bool
prop_perfect_field_frob_bijective =
       sort (map frob universeF4) == sort universeF4
    && length (nub (map frob universeF4)) == length universeF4

-- V. Three carriers to chase elements through.
newtype Fp = Fp Int deriving stock (Eq, Ord, Show)        -- prime field F_2
instance CharP Fp where
  charP _           = 2
  zero              = Fp 0;  one = Fp 1
  add (Fp a) (Fp b) = Fp ((a + b) `mod` 2)
  mul (Fp a) (Fp b) = Fp ((a * b) `mod` 2)
  neg (Fp a)        = Fp (negate a `mod` 2)

data F4 = F4 Int Int deriving stock (Eq, Ord, Show)       -- F_2[w]/(w^2+w+1)
universeF4 :: [F4]
universeF4 = [F4 a b | a <- [0,1], b <- [0,1]]
instance CharP F4 where
  charP _               = 2
  zero                  = F4 0 0;  one = F4 1 0
  add (F4 a b) (F4 c d) = F4 ((a + c) `mod` 2) ((b + d) `mod` 2)
  neg p                 = p                                -- char 2: -x = x
  mul (F4 a0 a1) (F4 b0 b1) =
    let c0 = a0*b0; c1 = a0*b1 + a1*b0; hi = a1*b1         -- w^2 = w + 1
    in  F4 ((c0 + hi) `mod` 2) ((c1 + hi) `mod` 2)

newtype PolyF2 = PolyF2 { coeffs :: [Int] } deriving stock (Show)  -- F_2[t]
instance Eq PolyF2 where PolyF2 a == PolyF2 b = norm a == norm b
norm :: [Int] -> [Int]
norm = reverse . dropWhile (== 0) . reverse . map (`mod` 2)
instance CharP PolyF2 where
  charP _ = 2
  zero = PolyF2 [];  one = PolyF2 [1];  neg p = p          -- char 2
  add (PolyF2 a) (PolyF2 b) = PolyF2 (norm (zipLong (+) a b))
  mul (PolyF2 a) (PolyF2 b) = PolyF2 (norm (convolve a b))
zipLong :: (Int -> Int -> Int) -> [Int] -> [Int] -> [Int]
zipLong f = go where
  go []     ys     = ys
  go xs     []     = xs
  go (x:xs) (y:ys) = f x y : go xs ys
convolve :: [Int] -> [Int] -> [Int]
convolve [] _ = []
convolve _ [] = []
convolve a b =
  [ sum [ a !! i * b !! (k - i) | i <- [0..k], i < length a, k - i < length b ]
  | k <- [0 .. length a + length b - 2] ]

-- VI. Four adjacents, honestly typed (no phantom claims).
-- (a) Artin-Schreier: ADDITIVE cousin x^p - x; an additive-group endo, NOT a
--     ring hom; kernel = F_p = frob fixed points. Natural for additive homs only.
artinSchreier :: CharP r => r -> r
artinSchreier x = frob x `add` neg x
-- (b) Perfection: inverse limit along frob; where frob becomes a natural ISO.
--     INVARIANT: frob (roots !! (i+1)) == roots !! i. Then frob has explicit
--     inverse "drop 1" (the universal/free perfect ring receiving R).
newtype Perfection r = Perfection { roots :: [r] }
perfShiftInv :: Perfection r -> Perfection r     -- the explicit Frob^{-1}
perfShiftInv (Perfection xs) = Perfection (drop 1 xs)
-- (c) lambda-ring / Adams rhyme: psi^p(x) === x^p (mod p); psi^p is a natural
--     ring endomorphism whose mod-p shadow is frob. Axioms are OBLIGATIONS.
class CharP r => AdamsLike r where psiP :: r -> r
-- (d) The centre End(Id): natural endomorphisms of Id. frob and id inhabit it.
type Center = forall r. CharP r => r -> r
center :: Center -> Center
center = id        -- names the type; 'center frob' and 'center id' both inhabit

-- PARAMETRICITY vs SEPARATE PROOF (the honesty audit):
--  * frob's free theorem is CONSTRAINED -- quantified over CharP-respecting maps
--    only -- but the class can't enforce ring laws, so the honest statement is
--    "IF f is a ring hom THEN the square commutes", proved by the III induction.
--  * NOT given by parametricity: the additive law (needs (R4)+binomials),
--    injectivity (<=> reduced), surjectivity (FALSE in general), psi axioms.
--  * The unconstrained 'forall a. f a -> g a' machinery does NOT apply: both
--    functors are Id, so there is no payload to quantify -- only the carrier.
