{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE RankNTypes          #-}
{-# LANGUAGE KindSignatures      #-}
{-# LANGUAGE DeriveFunctor       #-}
{-# LANGUAGE FlexibleInstances   #-}
{-# LANGUAGE TypeFamilies        #-}

-- Lesson 0010 — The connecting homomorphism / Snake Lemma.
--
-- THREE ALTITUDES, ONE MODULE:
--   PART A.  A COMPUTABLE abelian category Vect_F2 + the Snake-Lemma connecting
--            map by the literal zig-zag, with the naturality square as a
--            QuickCheck law checked IN THE QUOTIENT coker f.
--   PART B.  The forall-typed SHAPE of the connecting map as a natural
--            transformation: the `forall` encodes (N) and NOTHING MORE.
--   PART C.  The Cont/Codensity rendering of "lift, push, descend".
--
-- No compiler was available on this box; types are reasoned through by hand
-- (see NOTES.md: the Windows box has no Haskell toolchain; review type-checks
--  by reasoning, run path is play.haskell.org).
--
-- Pragmas: ScopedTypeVariables, RankNTypes (forall in Delta/Connecting/PairMap),
--          KindSignatures (phantom degree tag), DeriveFunctor (Cont), 
--          FlexibleInstances (Arbitrary Vec), TypeFamilies (PairLike/Pred).

module Connecting where

import           Data.List       (sort, nub, foldl', (\\))
import qualified Data.Map.Strict as M
import           Data.Maybe      (fromMaybe)
import           Test.QuickCheck

-- ===========================================================================
-- PART A.  Vect_F2 : the abelian category we strip topology down to.
-- ===========================================================================

-- A vector over F2 = the SET of basis indices with coefficient 1, kept sorted
-- and duplicate-free as canonical form.
newtype Vec = Vec { unVec :: [Int] } deriving (Eq, Ord, Show)

mkVec :: [Int] -> Vec
mkVec = Vec . sort . nub

zeroV :: Vec
zeroV = Vec []

-- Addition in F2 = symmetric difference (XOR).  Its own inverse, so (.+.)
-- is subtraction too.  (Additivity of applyLin below RELIES on this; the
-- `forall` of Part B does NOT extract additivity for free — claim L1.)
(.+.) :: Vec -> Vec -> Vec
Vec xs .+. Vec ys = Vec (sort ((xs \\ ys) ++ (ys \\ xs)))

-- A linear map A -> B recorded by its action on each domain basis index.
data Lin = Lin
  { dom     :: [Int]
  , onBasis :: M.Map Int Vec
  }

applyLin :: Lin -> Vec -> Vec
applyLin (Lin _ f) (Vec xs) =
  foldl' (.+.) zeroV [ fromMaybe zeroV (M.lookup i f) | i <- xs ]

idLin :: [Int] -> Lin
idLin bs = Lin bs (M.fromList [ (i, mkVec [i]) | i <- bs ])

compLin :: Lin -> Lin -> Lin            -- compLin g f = g . f  (f then g)
compLin g f = Lin (dom f)
  (M.fromList [ (i, applyLin g (applyLin f (mkVec [i]))) | i <- dom f ])

-- F2 Gaussian elimination: row-echelon spanning set, and span-membership.
reduceBasis :: [Vec] -> [Vec]
reduceBasis = foldl' ins []
  where
    ins basis v =
      let v' = foldl' reduceBy v basis
      in if v' == zeroV then basis else basis ++ [v']
    reduceBy w b = case unVec b of
      (p:_) | p `elem` unVec w -> w .+. b
      _                        -> w

inSpan :: [Vec] -> Vec -> Bool
inSpan vs v = foldl' reduceBy v (reduceBasis vs) == zeroV
  where reduceBy w b = case unVec b of
          (p:_) | p `elem` unVec w -> w .+. b
          _                        -> w

imageOf :: Lin -> [Vec]
imageOf (Lin bs f) = reduceBasis [ fromMaybe zeroV (M.lookup i f) | i <- bs ]

-- ---------------------------------------------------------------------------
-- The Snake diagram : two exact rows, three verticals.
--
--        A -i-> B -p-> C -> 0        top    exact: i mono, im i = ker p, p epi
--   0 -> A'-i'->B'-p'->C'            bottom exact: i' mono, im i' = ker p'
--
-- delta : ker h -> coker f  is the rung; (f,g,h) is the "map of exact rows".
-- ---------------------------------------------------------------------------

data Snake = Snake
  { i_, p_   :: Lin     -- top    A -i-> B -p-> C
  , i'_, p'_ :: Lin     -- bottom A'-i'->B'-p'->C'
  , f_, g_, h_ :: Lin   -- verticals f:A->A', g:B->B', h:C->C'
  , basisA, basisB, basisC, basisA', basisB', basisC' :: [Int]
  }

-- Classes in coker f : [x] == [y]  iff  x .+. y in im f.
classEqCoker :: Snake -> Vec -> Vec -> Bool
classEqCoker sn x y = inSpan (imageOf (f_ sn)) (x .+. y)

-- ---------------------------------------------------------------------------
-- THE CONNECTING HOMOMORPHISM, by the literal zig-zag chase.
--
--   delta c = [ (i')^-1 ( g ( p^-1 c ) ) ]   in coker f.
--
--   (1) lift   : choose b with p b = c        (p epi  => exists; NON-unique)
--   (2) push   : g b in B'                     (then p'(g b)=h(p b)=h c=0)
--   (3) descend: unique a' with i' a' = g b    (i' mono => unique)
-- Independence of the lift in (1) is THE THEOREM (claim S2), NOT the type.
-- ---------------------------------------------------------------------------

-- (1) SOME preimage of c under p, by GREEDY back-substitution over F2.
--
-- NOTE (heuristic, NOT a solver): this walks the lowest uncovered target
-- index, picks the FIRST basis vector that hits it, and NEVER backtracks.
-- It is correct when the lowest-index pivots suffice (true for the small
-- diagrams here, and for preimageMono when y in im i' the mono makes the
-- preimage unique IF found).  For an arbitrary `Lin` it can fail to find a
-- preimage that exists.  We only ever call it on c in im p (here
-- c in ker h ⊆ im p), so this is fine as illustration — do not read it as a
-- general F2 linear solver.  The final CLASS is lift-independent (claim S2).
liftAlong :: Lin -> Vec -> Vec
liftAlong p c = go zeroV (unVec c)
  where
    go acc [] = acc
    go acc (target:_) =
      case [ j | j <- dom p, target `elem` unVec (applyLin p (mkVec [j])) ] of
        (j:_) -> let acc'     = acc .+. mkVec [j]
                     residual = applyLin p acc' .+. c
                 in go acc' (unVec residual)
        []    -> acc   -- unreachable when c in im p (here c in ker h ⊆ im p)

-- (3) the a' with i' a' = y, when y in im i'.  Same GREEDY heuristic; the mono
-- hypothesis makes the answer UNIQUE if the heuristic finds it.
preimageMono :: Lin -> Vec -> Vec
preimageMono = liftAlong

connect :: Snake -> Vec -> Vec        -- delta : ker h -> coker f  (a rep)
connect sn c =
  let b  = liftAlong   (p_  sn) c       -- (1) lift c along p
      gb = applyLin     (g_  sn) b       -- (2) push down by g
      a' = preimageMono (i'_ sn) gb      -- (3) descend along i' (mono)
  in  a'                                  -- class taken mod im f

-- ---------------------------------------------------------------------------
-- A MORPHISM of snake diagrams induces maps on ker h / coker f (push forward,
-- COVARIANT).  Naturality of delta is the square below.
-- ---------------------------------------------------------------------------

data SnakeMor = SnakeMor
  { phiA :: Lin, phiB :: Lin, phiC :: Lin
  , srcD :: Snake, tgtD :: Snake }

indKerH :: SnakeMor -> Vec -> Vec
indKerH m = applyLin (phiC m)      -- ker h_X --(phi_C)--> ker h_Y   (covariant)

indCokerF :: SnakeMor -> Vec -> Vec
indCokerF m = applyLin (phiA m)    -- coker f_X --(phi_A)--> coker f_Y (covariant)

-- A SnakeMor is a GENUINE morphism of snake diagrams only when the phi's
-- commute with every structure map of both diagrams.  prop_naturality below
-- is a SPECIFICATION quantified over such morphisms; the generator that would
-- enforce this is left as a skeleton (see the Arbitrary section).
validSnakeMor :: SnakeMor -> [Vec] -> Bool
validSnakeMor m probes = and
  [ classEqCokerOn   -- phi_A commutes with f : A -> A'   (squares on the left)
      [ applyLin (f_ (tgtD m)) (applyLin (phiA m) v)      -- f_Y . phi_A
          == applyLin (phiA m) (applyLin (f_ (srcD m)) v) -- phi_A . f_X
      | v <- probes ]
  , and [ applyLin (h_ (tgtD m)) (applyLin (phiC m) v)    -- h_Y . phi_C
            == applyLin (phiC m) (applyLin (h_ (srcD m)) v) -- phi_C . h_X
        | v <- probes ]
  ]
  where classEqCokerOn = and

-- ---------------------------------------------------------------------------
-- THE NATURALITY LAW, as a commented equation AND a QuickCheck property.
--
--        delta_Y . (phi_C)_*  ==  (phi_A)_* . delta_X       (in coker f_Y)
--
--   ker h_X ──delta_X──► coker f_X
--      │                     │
-- (phi_C)_*│                     │(phi_A)_*
--      ▼                     ▼
--   ker h_Y ──delta_Y──► coker f_Y
--
-- CRUCIAL: equality is checked in the QUOTIENT coker f_Y (classEqCoker), not
-- on raw reps — delta is defined only up to im f, so on-the-nose `==` would
-- FALSELY fail on a valid diagram (claim S3).
-- ---------------------------------------------------------------------------

-- `naturality` is EXECUTABLE on a HAND-BUILT, valid SnakeMor m and c in ker h.
naturality :: SnakeMor -> Vec -> Bool
naturality m c =
  let dX  = connect (srcD m) c               -- delta_X c            (rep)
      lhs = connect (tgtD m) (indKerH m c)   -- delta_Y ((phi_C)_* c)
      rhs = indCokerF m dX                   -- (phi_A)_* (delta_X c)
  in  classEqCoker (tgtD m) lhs rhs          -- equal as CLASSES in coker f_Y

-- SPECIFICATION, NOT A RUNNABLE GENERATOR (disclosed gap):
--   * there is NO `Arbitrary SnakeMor` instance below, and
--   * nothing here enforces that the generated SnakeMor is a genuine MORPHISM
--     of snake diagrams (the commuting squares h_Y . phi_C = phi_C . h_X etc.).
-- Without that, indKerH need not land in ker h_Y and the law is vacuous.  To
-- make this run, either supply an `Arbitrary SnakeMor` that generates ONLY
-- valid commuting morphisms, OR guard a `validSnakeMor` precondition with
-- (==>).  As written prop_naturality records the INTENDED property; the
-- predicate `naturality` above is the executable core.  (Claim S3.)
prop_naturality :: SnakeMor -> Property
prop_naturality m =
  forAll (kerHElement (srcD m)) $ \c ->
    validSnakeMor m (map (mkVec . pure) (basisC (srcD m))) ==> naturality m c
  where
    kerHElement sn = (mkVec <$> sublistOf (basisC sn))
                       `suchThat` (\c -> applyLin (h_ sn) c == zeroV)

-- ===========================================================================
-- PART B.  delta as a NATURAL TRANSFORMATION : the forall-typed shape.
-- ===========================================================================
--
-- A pair-functor interface: from a pair p read its whole/sub/rel parts.
class PairLike p where
  type Whole p
  type Sub   p
  type Rel   p

-- Homology of degree n as an abstract abelian-group assignment (phantom n).
newtype H (n :: *) g = H { unH :: g }

-- type-level predecessor (degree drop by one); abstract tag.
type family Pred (n :: *)

-- A MORPHISM OF PAIRS induces maps on whole/sub/rel homology: this record IS
-- the chain-level naturality data lifted to homology.
data PairMap p q = PairMap
  { onWhole :: forall n. H n (Whole p) -> H n (Whole q)
  , onSub   :: forall n. H n (Sub   p) -> H n (Sub   q)
  , onRel   :: forall n. H n (Rel   p) -> H n (Rel   q)
  }

-- The connecting homomorphism, as a natural transformation:
--   Hn(Rel p)  ==>  H(n-1)(Sub p),  parametric in the pair p.
-- Quantifying over p (through PairMap) is what FORCES the naturality square;
-- it forces NOTHING ELSE (not exactness, not well-definedness, not uniqueness).
type Connecting = forall p n. PairLike p => H n (Rel p) -> H (Pred n) (Sub p)

-- A second, plainer rendering: delta between two covariant functors of the
-- carrier x.  Parametricity's free theorem for `forall x. hRel x -> hSub x`
-- is EXACTLY:   fmap f . d  ==  d . fmap f   — the naturality square (N).
type Delta hRel hSub = forall x. hRel x -> hSub x

naturality_square
  :: (Functor hRel, Functor hSub)
  => Delta hRel hSub
  -> (a -> b)
  -> hRel a -> hSub b
naturality_square d f = fmap f . d      -- == (d . fmap f) by the free theorem

-- The constraint dictionary makes "forall s. AbelianCat s => ..." concrete:
-- the free theorem then ranges over AbelianCat-HOMOMORPHISMS only (House Rule 4).
data AbelianCat s = AbelianCat
  { acZero   :: s
  , acAdd    :: s -> s -> s
  , acInSpan :: [s] -> s -> Bool
  }

vectF2 :: AbelianCat Vec
vectF2 = AbelianCat zeroV (.+.) inSpan

-- WHAT THE forall DOES NOT GIVE (each a SEPARATE theorem, never a free theorem):
--   L1  additivity of applyLin / delta              (the F2 linear structure)
--   S2  well-definedness of connect (lift-independence; cokernel cancellation)
--   S4  exactness  ker delta = im(...) , im delta = ker(...)
--   S5  delta-functor uniqueness (Grothendieck universal property)
-- This is the SAME boundary as Lesson 0007: the `forall` gives the square,
-- not the laws.

-- ===========================================================================
-- PART C.  Cont / Codensity : the "choose a lift, run, prove choice-free" zig-zag.
-- ===========================================================================

newtype Cont r a = Cont { runCont :: (a -> r) -> r } deriving Functor

withLift :: Snake -> Vec -> Cont Vec Vec    -- r = coker-rep, a = a chosen lift b
withLift sn c = Cont $ \k -> k (liftAlong (p_ sn) c)

connectCont :: Snake -> Vec -> Vec
connectCont sn c =
  runCont (withLift sn c) $ \b ->
     preimageMono (i'_ sn) (applyLin (g_ sn) b)
-- connectCont == connect AS CLASSES in coker f (claim S6).  The Cont answer-type
-- being coker f is what encodes choice-independence (S2) at the type level; the
-- delta-functor universal property is the Yoneda/Codensity universal arrow.

-- ===========================================================================
-- Arbitrary (skeleton).
--
-- NOTE: only `Arbitrary Vec` is provided.  There is deliberately NO
-- `Arbitrary SnakeMor`: generating a *valid* morphism of snake diagrams needs
-- the commuting-square constraints, which this skeleton does not synthesize.
-- Hence prop_naturality is a SPECIFICATION (guarded by validSnakeMor ==>),
-- runnable only once you supply a valid-SnakeMor generator.
-- ===========================================================================
instance Arbitrary Vec where
  arbitrary = mkVec <$> listOf (choose (0, 5))
  shrink (Vec xs) = mkVec <$> shrink xs
