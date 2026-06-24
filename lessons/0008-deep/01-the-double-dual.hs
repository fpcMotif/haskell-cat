{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE ScopedTypeVariables #-}

-- | ev : Id => (-)**  — the double dual, a.k.a. the unit (return) of Cont r.
--
-- Categories & variance (House Rule 1):
--   Dual r        = Hom(-, r) : C^op -> C   is CONTRAVARIANT in its argument.
--   DoubleDual r  = Hom(Hom(-,r), r)        is COVARIANT (two flips cancel).
--   ev :: Id => DoubleDual r  is a natural transformation (one-way =>),
--   between two COVARIANT endofunctors C -> C.  Source cat = target cat = C.
--
-- One arrow, four hats: (1) the double-dual embedding V -> V**;
-- (2) the unit of the self-adjunction Hom(-,r)^op -| Hom(-,r);
-- (3) return/pure of the continuation monad Cont r;
-- (4) double-negation introduction  a |- not (not a).
module DoubleDual where

import Test.QuickCheck

----------------------------------------------------------------------
-- The dual and its contravariant arrow action (the variance witness).
----------------------------------------------------------------------

-- | The dual:  Hom(-, r).  CONTRAVARIANT in 'a'.
type Dual r a = a -> r

-- | f : a -> b  pulls back  Dual r b -> Dual r a.  (contramap; REVERSES.)
--   f*(phi) = phi . f.
pullback :: (a -> b) -> Dual r b -> Dual r a
pullback f phi = phi . f

-- | The double dual:  Hom(Hom(-,r), r) = (a -> r) -> r = Cont r a (carrier).
type DoubleDual r a = (a -> r) -> r

-- | Covariant action of (-)** on arrows: f** = (f*)* = pullback twice.
--   No net arrow flip => (-)** is COVARIANT.
--   Functor laws are a SEPARATE eta/beta check, NOT a free theorem:
--     fmapDD id = id ;  fmapDD (g . f) = fmapDD g . fmapDD f.
fmapDD :: (a -> b) -> DoubleDual r a -> DoubleDual r b
fmapDD f dd = \psi -> dd (pullback f psi)   -- \psi -> dd (psi . f)

----------------------------------------------------------------------
-- The natural transformation itself:  ev_V(v) = (phi |-> phi(v)).
-- Identical term to  return/pure  of  Cont r.
----------------------------------------------------------------------

ev :: a -> DoubleDual r a
ev v = \k -> k v                            -- "answer every probe k at v"

-- Fully polymorphic version. CoYoneda collapse (Yukita 7.5, f = Identity):
--   forall r. (a -> r) -> r  ~=  a   via  \t -> t id.
-- This is the TYPE-LEVEL shadow of "finite dimension". In Vect_k the iso
-- holds only on FinVec; Haskell types are not dimension-graded, so the
-- collapse always 'sees' the iso (a deliberate gap to flag for the learner).
evPoly :: a -> (forall r. (a -> r) -> r)
evPoly v = \k -> k v

-- Inverse of the collapse: take r := a, k := id.  lower . evPoly = id.
-- DNE  not (not a) -> a  holds HERE because we may set r := a; it is NOT
-- available uniformly in r (the constructive caveat).
lower :: (forall r. (a -> r) -> r) -> a
lower t = t id

----------------------------------------------------------------------
-- NATURALITY LAW.
--
--     ev_W . f  =  f** . ev_V          for all linear f : V -> W
--   in Haskell, for g :: a -> b:
--     ev . g    =  fmapDD g . ev       :: a -> DoubleDual r b
--
-- Element chase (the discharge), both sides applied to a probe psi:
--   (fmapDD g (ev v)) psi = (ev v)(pullback g psi) = (ev v)(psi . g)
--                         = (psi . g) v = psi (g v)
--   (ev (g v))        psi = psi (g v)
-- Both reduce to  psi (g v).  QED — matches the general proof in the prose.
--
-- HOUSE RULE: parametricity of  forall r. a -> (a -> r) -> r  hands you
-- THIS SQUARE and nothing else.  It does NOT give:
--   * the Cont monad laws (separate beta-reduction; see prop_left/rightUnit);
--   * iso-ness of ev_V (needs FINITE DIMENSION, inexpressible in Haskell types);
--   * uniqueness  t = ev  (a separate Yoneda argument);
--   * that ev_V is k-LINEAR. Haskell's 'forall r' is SET-naturality (all types,
--     all functions a->r); the math ev lives in Vect_k where probes are LINEAR.
--     ev_V linear is a one-line extra check: ev(v+w)=ev v+ev w, ev(c v)=c.ev v.
----------------------------------------------------------------------

-- Naturality as QuickCheck. Fix r = Int; sample the probe psi as a function
-- input (so "equal on every psi" is tested by sampling psi).
prop_naturality
  :: Fun Int Char            -- g   :: Int  -> Char  (an arbitrary arrow)
  -> Fun Char Int            -- psi :: Char -> Int   (an arbitrary probe in W*)
  -> Int                     -- v   :: Int           (the vector)
  -> Bool
prop_naturality (Fn g) (Fn psi) v =
      (ev (g v)        :: DoubleDual Int Char) psi
   == (fmapDD g (ev v) :: DoubleDual Int Char) psi
   -- both reduce to  psi (g v)

-- The collapse / "DNE at r := a": lower . evPoly = id.
prop_collapse :: Int -> Bool
prop_collapse v = lower (evPoly v) == v

----------------------------------------------------------------------
-- Cont r MONAD LAWS — a SEPARATE discharge (NOT a free theorem).
-- ev = return; the unit laws hold by beta-reduction, sampled here.
--
-- Discipline forced by QuickCheck: 'Fn' is a UNIDIRECTIONAL pattern (you may
-- match a Fun with it, never CONSTRUCT one), and there is no Function/
-- CoArbitrary instance for the Fun wrapper, so a Fun whose DOMAIN is itself a
-- function is not Arbitrary. Hence every function-typed value below is built
-- from BASE-TYPED generators only, and the unit laws are checked on
-- representable / return-like continuations. This is genuine evidence on the
-- sampled shapes; FULL coverage of all Cont values is the separate beta proof.
----------------------------------------------------------------------

bindCont :: DoubleDual r a -> (a -> DoubleDual r b) -> DoubleDual r b
bindCont m f = \k -> m (\a -> f a k)

-- left unit:  ev a >>= f  ==  f a      (r = Int, b = Int).
-- f :: Int -> ((Int->Int)->Int) is total, built from a base-typed Fun on a
-- PAIR; 'Fn' appears only as a PATTERN, never as a constructor.
prop_leftUnit :: Int -> Fun (Int, Int) Int -> Fun Int Int -> Bool
prop_leftUnit a (Fn f2) (Fn k) =
  let f x = \kk -> f2 (x, kk 0)   -- any total a -> ((Int->Int)->Int)
  in bindCont (ev a) f k == f a k

-- right unit: m >>= ev   ==  m
-- Checked on a REPRESENTABLE / return-like m (m = \kk -> kk (h 0)), since
-- QuickCheck cannot sample an arbitrary higher-order m :: (Int->Int)->Int.
-- The general law is the separate beta-reduction proof; this does NOT claim
-- coverage of all Cont values.
prop_rightUnit :: Fun Int Int -> Fun Int Int -> Bool
prop_rightUnit (Fn h) (Fn k) =
  let m = \kk -> kk (h 0)
  in bindCont m ev k == m k

----------------------------------------------------------------------
-- Self-adjunction triangle identity (Problem 6), value-level monomorphic.
-- triangleLHS phi v = (ev v) phi = phi v  ==>  triangleLHS phi == phi.
-- ALWAYS true (snake of the adjunction), even where ev is NOT iso; hence
-- (-)** is not an idempotent monad except on the reflexive objects — which
-- are exactly the FIXED POINTS of the unit (objects on which ev is iso).
-- (NB: those fixed points are NOT in general the same as the Eilenberg-Moore
-- ALGEBRAS of the (-)** monad; we claim only the fixed-point identification.)
----------------------------------------------------------------------

triangleLHS :: forall a r. (a -> r) -> (a -> r)
triangleLHS phi = \v -> (ev v) phi

prop_triangle :: Fun Int Int -> Int -> Bool
prop_triangle (Fn phi) v = triangleLHS phi v == phi v

----------------------------------------------------------------------
-- Engineering incarnation: a record IS the answers it gives every probe.
-- Probe r = a linear functional r -> Double (linearity is a SEPARATE law).
-- pullback = model translation; ddual = double-dual transport f**.
-- Naturality = "migrate-then-serve = serve-then-migrate".
----------------------------------------------------------------------

type Probe r = r -> Double

-- The buggy non-natural foil: positional coeff x feature dot product.
-- = choosing the basis iso beta; agrees with ev in ONE schema (unit tests
-- green) but breaks across a column-reordering migration (training/serving
-- skew, no exception thrown).
scoreBuggy :: [Double] -> [Double] -> Double
scoreBuggy coeff feature = sum (zipWith (*) coeff feature)

main :: IO ()
main = do
  quickCheck prop_naturality
  quickCheck prop_collapse
  quickCheck prop_leftUnit
  quickCheck prop_rightUnit
  quickCheck prop_triangle
