{-# LANGUAGE RankNTypes          #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE FlexibleInstances   #-}
-- NOTE on pragmas: RankNTypes is REQUIRED for the rank-2 field of 'NatΩ' at the
-- bottom (it carries its own 'forall m. Chart m => ...'). ScopedTypeVariables is
-- used by the explicit foralls in reasoning. FlexibleInstances is for the
-- Arbitrary/Show instances on the wrapper newtypes. DataKinds/KindSignatures/
-- GADTs/TypeOperators are NOT enabled here because the runnable core does not
-- need them; they would be required ONLY for the degree-indexed 'FormAt k'
-- variant sketched in a comment at the very end (and for the §IV 'Form (k::Nat) m'
-- engineering encoding, which also wants TypeOperators + GHC.TypeLits for 'k+1').

-- | The exterior derivative @d : Ω^k ⇒ Ω^{k+1}@ as a natural transformation
--   between the contravariant functors @Ω^k, Ω^{k+1} : Man^op → Vect@.
--
--   Source category:  Man^op  (smooth manifolds; morphisms are smooth maps;
--                              variance handled by ^op so squares draw forward).
--   Target category:  Vect_ℝ (real vector spaces; pullback & d are ℝ-linear).
--   Functor variance: Ω^k is CONTRAVARIANT on Man (pullback reverses arrows).
--
--   Naturality (the chain rule, as a square):  pullback f . d  ==  d . pullback f
--                                          ⇔    d (pullback f ω) = pullback f (d ω)
module ExteriorDerivative where

import           Data.List       (nub, foldl')
import qualified Data.Map.Strict as M
import           Test.QuickCheck

-- ---------------------------------------------------------------------------
-- A concrete model of forms on R^n. A k-form is a linear combination of basis
-- k-blades  dx_{i1} ∧ … ∧ dx_{ik}  (strictly increasing index list), each
-- carrying a coefficient that is itself a function of the point. Coefficients
-- are multivariate polynomials so that partial derivatives — and hence d, and
-- hence d²=0 — are *computable*, making every law below testable, not asserted.
-- ---------------------------------------------------------------------------

-- | A monomial over n variables: var-index ↦ exponent.
newtype Mono = Mono (M.Map Int Int) deriving (Eq, Ord, Show)

-- | A polynomial: coefficient per monomial.
newtype Poly = Poly (M.Map Mono Double) deriving (Eq, Show)

zeroP :: Poly
zeroP = Poly M.empty

constP :: Double -> Poly
constP 0 = zeroP
constP c = Poly (M.singleton (Mono M.empty) c)

-- | The coordinate function x_i as a polynomial.
varP :: Int -> Poly
varP i = Poly (M.singleton (Mono (M.singleton i 1)) 1)

addP :: Poly -> Poly -> Poly
addP (Poly a) (Poly b) = Poly (M.filter (/= 0) (M.unionWith (+) a b))

scaleP :: Double -> Poly -> Poly
scaleP 0 _        = zeroP
scaleP s (Poly a) = Poly (M.map (* s) a)

mulMono :: Mono -> Mono -> Mono
mulMono (Mono a) (Mono b) = Mono (M.unionWith (+) a b)

mulP :: Poly -> Poly -> Poly
mulP (Poly a) (Poly b) =
  Poly $ M.filter (/= 0) $ M.fromListWith (+)
    [ (mulMono m n, ca * cb) | (m, ca) <- M.toList a, (n, cb) <- M.toList b ]

-- | ∂/∂x_i of a polynomial — the engine of d.
diffP :: Int -> Poly -> Poly
diffP i (Poly a) = Poly $ M.filter (/= 0) $ M.fromListWith (+)
  [ (Mono m', fromIntegral e * c)
  | (Mono m, c) <- M.toList a
  , let e = M.findWithDefault 0 i m
  , e > 0
  , let m' = M.adjust (subtract 1) i m
  ]

-- ---------------------------------------------------------------------------
-- Forms. Stored as a map from a *sorted* index list (a basis blade) to its
-- polynomial coefficient. Sortedness encodes the wedge's antisymmetry: a
-- repeated index gives 0, and a swap flips sign (see 'blade'). THIS is the
-- structure that makes "d²=0 = Clairaut" a genuine check, not an assertion.
-- ---------------------------------------------------------------------------

newtype Form = Form (M.Map [Int] Poly) deriving (Eq, Show)

-- | Smart constructor for c · dx_{is}: antisymmetrize. Repeated index ⇒ 0;
--   otherwise sort with the parity sign folded into the coefficient.
blade :: Poly -> [Int] -> Form
blade c is
  | hasDup is = Form M.empty
  | otherwise = let (sgn, sorted) = sortSign is
                in Form (M.singleton sorted (scaleP sgn c))
  where hasDup xs = length (nub xs) /= length xs

-- | Selection-sort returning (parity sign, sorted list).
sortSign :: [Int] -> (Double, [Int])
sortSign = go 1
  where
    go s []  = (s, [])
    go s xs  = let m             = minimum xs
                   (pre, _:post) = break (== m) xs
                   swaps         = length pre            -- bubbles to front
                   s'            = s * ((-1) ^^ swaps)
                   (s'', rest)   = go s' (pre ++ post)
               in (s'', m : rest)

zeroForm :: Form
zeroForm = Form M.empty

addForm :: Form -> Form -> Form
addForm (Form a) (Form b) = Form (M.filter (/= zeroP) (M.unionWith addP a b))

scaleForm :: Double -> Form -> Form
scaleForm s (Form m) = Form (M.map (scaleP s) m)

-- | Degree of a homogeneous form (Nothing if the zero form or inhomogeneous).
degForm :: Form -> Maybe Int
degForm (Form m) = case nub (map length (M.keys m)) of
  [k] -> Just k
  _   -> Nothing

-- | Wedge product (graded; antisymmetry handled by 'blade').
wedge :: Form -> Form -> Form
wedge (Form a) (Form b) = foldl' addForm zeroForm
  [ blade (mulP ca cb) (is ++ js)
  | (is, ca) <- M.toList a
  , (js, cb) <- M.toList b ]

-- ===========================================================================
-- THE EXTERIOR DERIVATIVE  d : Ω^k ⇒ Ω^{k+1}
--
--   d ( Σ c_I dx_I ) = Σ_I Σ_i (∂c_I/∂x_i) dx_i ∧ dx_I
--
-- This is the unique natural graded derivation of degree +1 with d²=0 that
-- restricts to the ordinary differential on 0-forms (Kolář–Michor–Slovák).
-- Uniqueness is a theorem ABOUT this operator — NOT something the types prove.
-- ===========================================================================

-- | Ambient dimension is passed in: which coordinates exist to differentiate by.
d :: Int    -- ^ n: number of ambient coordinates on this chart
  -> Form   -- ^ a k-form
  -> Form   -- ^ the (k+1)-form dω
d n (Form m) = foldl' addForm zeroForm
  [ blade (diffP i c) (i : is)
  | (is, c) <- M.toList m
  , i       <- [0 .. n - 1] ]

-- ===========================================================================
-- The source category Man^op, concretely: a smooth map  f : R^n → R^p  given
-- by p polynomial components induces the CONTRAVARIANT pullback
--   f* : Ω^k(R^p) → Ω^k(R^n).
-- ===========================================================================

-- | A smooth map as its tuple of component polynomials in the *source* coords.
--   @SmoothMap n p comps@ :  R^n → R^p,  comps !! j  is  f_j(x_0..x_{n-1}).
data SmoothMap = SmoothMap { srcDim :: Int, tgtDim :: Int, comps :: [Poly] }

-- | Substitute source polynomials into a target polynomial:  g ∘ f.
composePoly :: SmoothMap -> Poly -> Poly
composePoly f (Poly a) = foldl' addP zeroP
  [ scaleP c (monoEval m) | (m, c) <- M.toList a ]
  where
    monoEval (Mono e) =
      M.foldrWithKey (\j p acc -> mulP acc (powP (comps f !! j) p)) (constP 1) e
    powP _ 0 = constP 1
    powP q k = mulP q (powP q (k - 1))

-- | PULLBACK  f* : Ω^k(R^p) → Ω^k(R^n)   — the contravariant functor action.
--
--   f*( c dx_{i1}∧…∧dx_{ik} ) = (c∘f) · d f_{i1} ∧ … ∧ d f_{ik}
--   where  d f_j = Σ_a (∂f_j/∂x_a) dx_a   (a 1-form in the SOURCE coords).
--
--   Functoriality (verify, do not assume):  (g∘f)* = f*∘g* ,  id* = id.
pullback :: SmoothMap -> Form -> Form
pullback f (Form m) = foldl' addForm zeroForm
  [ wedgeAll (composePoly f c) (map dComp is)
  | (is, c) <- M.toList m ]
  where
    n        = srcDim f
    dComp j  = foldl' addForm zeroForm        -- d f_j as a 1-form in source coords
                 [ blade (diffP a (comps f !! j)) [a] | a <- [0 .. n - 1] ]
    wedgeAll c0 ones = foldl' wedge (blade c0 []) ones  -- start from 0-form (c∘f)

-- ===========================================================================
-- NATURALITY — the chain rule — as a commented EQUATION and a QuickCheck PROP.
--
--   COMMUTING SQUARE:        f*
--                  Ω^k(N) ─────────▶ Ω^k(M)
--                    │ d_N              │ d_M
--                    ▼                  ▼
--                  Ω^{k+1}(N) ──────▶ Ω^{k+1}(M)
--                            f*
--
--   LAW (point-free):  pullback f . d (tgtDim f)  ==  d (srcDim f) . pullback f
--
-- In Hask, the rank-2 'forall' over the chart object (see 'NatΩ') WOULD hand us
-- this square for free (parametricity). It hands us NOTHING ELSE: not d²=0, not
-- graded Leibniz, not uniqueness. We therefore test those three SEPARATELY.
-- ===========================================================================

prop_naturality :: SmoothMapGen -> FormOn -> Bool
prop_naturality (SmoothMapGen f) (FormOn _ omega) =
      d (srcDim f) (pullback f omega)
  ==  pullback f (d (tgtDim f) omega)

-- d² = 0 — a LAW, earned by induction + Clairaut, NOT given by any forall.
-- (FormOn carries its own dimension; an early-draft 'n == k `seq` ...' guard
--  is deliberately dropped — it was non-idiomatic and redundant.)
prop_dd_zero :: FormOn -> Bool
prop_dd_zero (FormOn n omega) = d n (d n omega) == zeroForm

-- Graded Leibniz  d(α∧β) = dα∧β + (-1)^{|α|} α∧dβ — also a LAW, not free.
prop_leibniz :: FormOn -> FormOn -> Property
prop_leibniz (FormOn n a) (FormOn _ b) =
  degForm a /= Nothing ==>
    let Just da = degForm a
        lhs = d n (wedge a b)
        rhs = addForm (wedge (d n a) b)
                      (wedge (scaleForm ((-1) ^^ da) a) (d n b))
    in lhs == rhs

-- ---------------------------------------------------------------------------
-- Generators (small random polynomial forms / smooth maps on a fixed R^3, so
-- that grad/curl/div all appear and tests stay fast and exact).
-- ---------------------------------------------------------------------------

dimN :: Int
dimN = 3

-- NOTE: two fields ⇒ this MUST be 'data', NOT 'newtype' (newtype takes exactly
-- one field). This is one of the two deliberate fixes vs. a naïve first draft.
data FormOn = FormOn Int Form deriving (Show)

instance Arbitrary FormOn where
  arbitrary = do
    k <- choose (0, dimN)
    let blades = combs k [0 .. dimN - 1]
    cs <- mapM (const arbPoly) blades
    pure (FormOn dimN
            (foldl' addForm zeroForm (zipWith (flip blade) blades cs)))

newtype SmoothMapGen = SmoothMapGen SmoothMap
instance Show SmoothMapGen where show _ = "<SmoothMap>"
instance Arbitrary SmoothMapGen where
  arbitrary = do
    cs <- vectorOf dimN arbPoly                 -- R^3 → R^3 polynomial map
    pure (SmoothMapGen (SmoothMap dimN dimN cs))

arbPoly :: Gen Poly
arbPoly = do
  terms <- choose (0, 3)
  ts <- vectorOf terms $ do
          i <- choose (0, dimN - 1)
          e <- choose (1, 2)
          c <- fromIntegral <$> (choose (-3, 3) :: Gen Int)
          pure (scaleP c (powVar i e))
  pure (foldl' addP zeroP ts)
  where powVar i e = iterate (mulP (varP i)) (constP 1) !! e

combs :: Int -> [a] -> [[a]]
combs 0 _      = [[]]
combs _ []     = []
combs k (x:xs) = map (x:) (combs (k - 1) xs) ++ combs k xs

-- ===========================================================================
-- WHERE THE 'forall' WOULD LIVE — the parametricity boundary, made literal.
--
-- A natural transformation Ω^k ⇒ Ω^{k+1} is, by Yoneda, one polymorphic
-- visitor. Wrapping the chart action in a rank-2 type makes the "you cannot
-- inspect the chart" argument concrete: any inhabitant MUST commute with every
-- Chart-homomorphism (= smooth map). That is the FREE naturality square — but
-- quantified ONLY over Chart-homs (constrained polymorphism weakens the free
-- theorem to C-homomorphisms, C = Chart). It still gives NOTHING about d²=0,
-- graded Leibniz, or uniqueness — each of those is a separate proof.
-- ===========================================================================

class Chart m where
  ambientDim :: m -> Int
  pullbackC  :: SmoothMap -> m -> m          -- contravariant action on this chart

-- one field ⇒ 'newtype' is correct here. RankNTypes is REQUIRED for this field.
newtype NatΩ f g = NatΩ (forall m. Chart m => f m -> g m)
-- d :: NatΩ (FormAt k) (FormAt (k+1))  -- with a DataKinds-indexed 'FormAt'; that
-- degree-indexed variant is the only place DataKinds/KindSignatures/GADTs enter.
--
-- §IV ENGINEERING ENCODING (sketch; needs DataKinds,KindSignatures,TypeOperators
-- and GHC.TypeLits for the 'k + 1'):
--   newtype Form (k :: Nat) m = Form { runForm :: Grid m -> Tensor k }
--   d        :: Form k m -> Form (k + 1) m            -- the ONLY exterior derivative
--   pullback :: Smooth b a -> Form k a -> Form k b    -- the ONLY (contravariant) pullback
--   prop_d_commutes_with_pullback f w =               -- the metamorphic seam test
--     d (pullback f w) `approxEq` pullback f (d w)
-- Parametricity gives only the SHAPE of that square; that 'd' is THE exterior
-- derivative and that d²=0 hold remain separate runtime properties / theorems.
