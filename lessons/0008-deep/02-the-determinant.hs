{-# LANGUAGE DataKinds            #-}
{-# LANGUAGE KindSignatures       #-}
{-# LANGUAGE ScopedTypeVariables  #-}
{-# LANGUAGE DerivingStrategies   #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}

-- |
-- Module      : Determinant
-- Description : det : GL_n ==> Gm, a natural transformation of group-valued
--               functors on CRing, the category of commutative rings.
--
-- Required pragmas (all genuinely used by the code below):
--   DataKinds, KindSignatures   -- the type-level Nat side-length witness on Matrix
--   ScopedTypeVariables         -- the explicit `forall n r.` on det scopes r into `go`
--   DerivingStrategies, GeneralizedNewtypeDeriving  -- newtype-derived Eq/Show/CRing
-- NOTE: RankNTypes and FlexibleContexts are NOT needed here. RingHom is an ordinary
--   newtype; the foralls on det/naturalitySquare are rank-1 (plain polymorphism), and
--   every constraint is on a bare type variable. They would be belt-and-suspenders only.
--
-- ============================================================================
-- THE TWO CATEGORIES AND THE VARIANCE OF EVERY FUNCTOR
-- ============================================================================
--
--   Source category   C = CRing      objects: commutative rings R
--                                     morphisms: ring homs phi : R -> S
--                                                (preserve +, *, 0, 1)
--   Target category   D = Grp        objects: groups; morphisms: group homs
--
--   Functor    GL_n : CRing -> Grp                 COVARIANT
--                R |-> GL_n(R) = invertible n x n matrices over R
--                phi |-> "apply phi to every entry" = BASE CHANGE.
--              Covariant: phi : R -> S gives GL_n(R) -> GL_n(S). No pullback.
--              Functoriality GL_n(id)=id, GL_n(psi.phi)=GL_n(psi).GL_n(phi)
--              is `map id = id`, `map g . map f = map (g.f)` -- an INDUCTION,
--              NOT a free theorem.
--
--   Functor    Gm   : CRing -> Grp                 COVARIANT  (unit group)
--                R |-> R^x = group of units
--                phi |-> phi restricted to units (phi(1)=1, multiplicative).
--              Gm = GL_1 = functor of points of Spec Z[t, t^-1]. Representable;
--              the Yoneda angle. The only CONTRAVARIANT dual lives on the
--              REPRESENTING rings, never in the det square itself.
--
--   Nat. transf.   det : GL_n ==> Gm      component   det_R : GL_n(R) -> R^x
--
-- A natural transformation (ONE-WAY ==>), NOT a natural iso:
--   * SPLIT EPI in every R: diag(u,1,..,1) |-> u, natural section.
--   * NOT MONO for n >= 2: ker(det_R) = SL_n(R) is large ([[1,1],[0,1]]).
--   * Over a FIELD k, det realises abelianization GL_n(k)^ab ~= k^x WHEN
--       n >= 3, OR n = 2 with |k| > 3
--     i.e. for ALL fields EXCEPT the two small cases (n,k) = (2,F_2) and (2,F_3).
--     CAVEAT: keep two equalities apart. SL_n(k)=E_n(k) holds for EVERY field
--     (Gaussian elimination). What fails at (2,F_2),(2,F_3) is the SECOND
--     equality E_n(k)=[GL_n(k),GL_n(k)]. Concretely at (2,F_3):
--       |GL_2(F_3)|=48, |SL_2(F_3)|=24, [GL_2(F_3),GL_2(F_3)]=Q_8 (order 8),
--       so GL_2(F_3)^ab = C_6 (order 6), NOT F_3^x = C_2 -- the extra C_3 is
--       SL_2(F_3)/[GL_2,GL_2], which det kills but abelianization does not.
--   * Over a GENERAL ring: K_1(R) ~= R^x (+) SK_1(R); SK_1(R)=SL(R)/E(R) is
--     the EXACT obstruction (=0 for fields, local rings, Euclidean dom., PIDs,
--     Z; can be nonzero for some coordinate rings / group rings Z[G]).
--
-- POLYNOMIAL-LAW view: det is one fixed integer polynomial (Leibniz) evaluated
-- in every R. A single formula working in every ring IS what naturality means
-- concretely -- the source of the constrained free theorem below.
-- ============================================================================

module Determinant
  ( CRing(..), sub
  , RingHom(..)
  , Unit(..), mkUnit, gmMap, unitMul
  , Nat(..), Matrix(..), glMap, matMul
  , det, detUnit
  , ZZ(..), Z7(..), ringZ, ringZmod, homZmod
  , naturalitySquare
  ) where

import Data.List (foldl', transpose)

-- 1. CRing : OBJECTS of the source category, as a Haskell constraint. ---------
--    A `CRing r` dictionary is a commutative-ring structure on carrier r.
--    The LAWS (assoc/distrib/commutativity/unit) are a SEPARATE per-instance
--    proof obligation; a lawless instance type-checks fine.
class CRing r where
  zero :: r
  one  :: r
  add  :: r -> r -> r
  neg  :: r -> r
  mul  :: r -> r -> r

sub :: CRing r => r -> r -> r
sub x y = add x (neg y)

-- | A morphism of the source category. The hom LAWS (+,*,0,1 preserved) are an
--   obligation, NOT a type guarantee: RingHom wraps a plain function and trusts
--   the caller. A clamp / rounding cast cannot be a lawful RingHom -- which is
--   exactly what excludes the case-study bug at the type seam.
newtype RingHom r s = RingHom { appHom :: r -> s }

-- 2. Gm : the unit-group functor.   Gm(R) = R^x. -----------------------------
data Unit r = Unit { unitVal :: r, unitInv :: r }
  -- INVARIANT: mul unitVal unitInv == one == mul unitInv unitVal.

mkUnit :: r -> r -> Unit r
mkUnit = Unit

-- | Gm on arrows: Gm(phi) : R^x -> S^x. A ring hom sends units to units. COVARIANT.
gmMap :: RingHom r s -> Unit r -> Unit s
gmMap (RingHom phi) (Unit u v) = Unit (phi u) (phi v)

-- | Group law on Gm(R). Inverse of (ab) is b^-1 a^-1; commutativity makes the
--   order moot but we keep it correct for noncommutative carriers too.
unitMul :: CRing r => Unit r -> Unit r -> Unit r
unitMul (Unit a a') (Unit b b') = Unit (mul a b) (mul b' a')

-- 3. GL_n : square matrices and the base-change functor. ---------------------
data Nat = Z | S Nat

-- | Row-major square matrix; `n` is a TYPE-LEVEL witness of the side length,
--   phantom (no runtime content), only forbidding size mismatches.
newtype Matrix (n :: Nat) r = Matrix { rows :: [[r]] }
  deriving stock (Eq, Show)

-- | GL_n on arrows: apply phi to every entry = BASE CHANGE (e.g. reduction
--   mod p when phi = Z -> Z/p). COVARIANT, and a functor on the nose by
--   `map id = id`, `map g . map f = map (g.f)` -- a genuine INDUCTION on the
--   list-of-lists, NOT a free theorem.
glMap :: RingHom r s -> Matrix n r -> Matrix n s
glMap (RingHom phi) (Matrix xss) = Matrix (map (map phi) xss)

-- | Matrix product, used ONLY to STATE multiplicativity (a separate proof from
--   naturality -- Cauchy-Binet / Lambda^n induction). Standard row-by-column.
matMul :: CRing r => Matrix n r -> Matrix n r -> Matrix n r
matMul (Matrix a) (Matrix b) =
  Matrix [ [ foldl' add zero (zipWith mul row col) | col <- transpose b ]
         | row <- a ]

-- 4. det : component det_R : GL_n(R) -> R^x. ---------------------------------
--    Cofactor (Laplace) expansion along the first row = the integer Leibniz
--    polynomial reorganised. Uses ONLY CRing ops -- no division, no Eq, no Ord.
--    THAT restriction is what makes det a polynomial law: one formula, every
--    ring, hence the constrained free theorem (naturality) below.
det :: forall n r. CRing r => Matrix n r -> r
det (Matrix xss) = go xss
  where
    go :: [[r]] -> r
    go []       = one                      -- det of the 0x0 matrix is 1
    go [[x]]    = x                         -- 1x1
    go m@(r0:_) = foldl' add zero
                    [ signed j (mul (r0 !! j) (go (minorAt j m)))
                    | j <- [0 .. length r0 - 1] ]
      where signed j t = if even j then t else neg t   -- (-1)^j cofactor sign
    go _        = one                      -- degenerate fallback ([[]]); total

minorAt :: Int -> [[r]] -> [[r]]
minorAt j m = [ dropCol j row | row <- drop 1 m ]      -- delete row 0 and col j
  where dropCol k row = [ x | (i, x) <- zip [0 ..] row, i /= k ]

-- | det as the NT component proper, landing in Gm(R). Supplying the inverse
--   witness w (det A * w = 1) is exactly what "A is in GL_n(R)" means -- a
--   SEPARATE fact the type does not prove.
detUnit :: CRing r => r -> Matrix n r -> Unit r
detUnit w a = mkUnit (det a) w

-- 5. Two concrete objects + one concrete arrow, to run naturality. -----------
newtype ZZ = ZZ Integer deriving newtype (Eq, Show)
instance CRing ZZ where
  zero = ZZ 0; one = ZZ 1
  add (ZZ a) (ZZ b) = ZZ (a + b)
  neg (ZZ a)        = ZZ (negate a)
  mul (ZZ a) (ZZ b) = ZZ (a * b)

ringZ :: Integer -> ZZ
ringZ = ZZ

newtype Z7 = Z7 Integer deriving newtype (Eq, Show)
modulus7 :: Integer
modulus7 = 7
instance CRing Z7 where
  zero = Z7 0; one = Z7 (1 `mod` modulus7)
  add (Z7 a) (Z7 b) = Z7 ((a + b) `mod` modulus7)
  neg (Z7 a)        = Z7 (negate a `mod` modulus7)
  mul (Z7 a) (Z7 b) = Z7 ((a * b) `mod` modulus7)

ringZmod :: Integer -> Z7
ringZmod a = Z7 (a `mod` modulus7)

-- | Reduction mod 7: a NONtrivial CRing arrow Z -> Z/7. Naturality here says
--   "det commutes with reduction mod 7". (A clamp/round cannot inhabit RingHom.)
homZmod :: RingHom ZZ Z7
homZmod = RingHom (\(ZZ a) -> Z7 (a `mod` modulus7))

-- 6. NATURALITY, as commented equation AND executable predicate. -------------
--
--                 GL_n(phi)
--        GL_n(R) ----------> GL_n(S)
--          |                    |
--      det_R|                   |det_S
--          v                    v
--         R^x  -------------->  S^x
--                 Gm(phi)
--
--   COMMUTES:   det_S . GL_n(phi)  ==  Gm(phi) . det_R
--   In ring values (what det produces):
--               det (glMap phi a)  ==  appHom phi (det a)
--   = BASE-CHANGE INVARIANCE. The SAME integer polynomial computes both sides;
--     a ring hom (respecting +,*) cannot tell them apart. THIS square is the
--     CONSTRAINED free theorem -- quantified over ring HOMOMORPHISMS only, not
--     arbitrary functions. Multiplicativity / group-hom / functoriality of
--     GL_n / uniqueness are EACH a separate proof.
naturalitySquare
  :: (CRing r, CRing s, Eq s)
  => RingHom r s -> Matrix n r -> Bool
naturalitySquare phi a =
  det (glMap phi a) == appHom phi (det a)

-- 7. ELEMENT-CHASE (a worked instance of the square; values by reasoning). ----
--   A = [[2,1],[5,3]] over Z:        det_Z A = 2*3 - 1*5 = 1   (so A in SL_2 Z)
--   reduce mod 3 -> [[2,1],[2,0]]:   det_{F3} = 2*0 - 1*2 = -2 = 1
--   both legs give 1: phi (det_Z A) == det_{F3} (glMap phi A).   (here phi = mod 3)

-- ============================================================================
-- QUICKCHECK HARNESS (separate test module in practice; needs Test.QuickCheck)
-- ============================================================================
-- import Test.QuickCheck
--
-- -- 3x3 integer matrices.
-- genMatrix3 :: Gen (Matrix ('S ('S ('S 'Z))) ZZ)
-- genMatrix3 = Matrix <$> vectorOf 3 (vectorOf 3 (ZZ <$> choose (-9, 9)))
--
-- -- FREE THEOREM made executable (expected True for EVERY a -- a regression
-- -- guard, not a discovery): naturality of det at the arrow "reduce mod 7".
-- prop_det_natural :: Property
-- prop_det_natural = forAll genMatrix3 (naturalitySquare homZmod)
--
-- -- NOT a free theorem -- holds by Cauchy-Binet, NOT by the forall. THIS is the
-- -- property a referee should actually stress; nothing in the type guarantees it.
-- prop_det_multiplicative :: Property
-- prop_det_multiplicative = forAll genMatrix3 $ \a -> forAll genMatrix3 $ \b ->
--   det (matMul a b) == mul (det a) (det b)
--
-- -- THE LICENSED REFACTOR: hoist det out of a CRT-style fan-out.
-- --   BEFORE: map (\phi -> det (glMap phi m)) phis     -- k full determinants
-- --   AFTER : let d = det m in map (`appHom` d) phis    -- 1 det + k casts
-- --   Equal by naturalitySquare on each phi. NOT an inverse: you may not recover
-- --   m from d (det is not iso; over non-field rings SK_1 obstructs even the
-- --   abelianized inverse).
-- hoistedShards :: (CRing r, CRing s) => [RingHom r s] -> Matrix n r -> [s]
-- hoistedShards phis m = let d = det m in map (`appHom` d) phis
