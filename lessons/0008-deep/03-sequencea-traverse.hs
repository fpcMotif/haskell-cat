{-# LANGUAGE GADTs #-}
{-# LANGUAGE DeriveFunctor #-}
{-# LANGUAGE DeriveFoldable #-}

-- | sequenceA / traverse as the categorical Fubini: a layer-swap natural
--   transformation  t . f  ==>  f . t,  carrying TWO distinct naturalities
--   (payload via `forall a`, effect via applicative morphisms).
--
--   NO COMPILER ON THIS BOX (Windows; see NOTES.md). Type-correct by
--   reasoning; paste into play.haskell.org to run the QuickCheck props.
module Fubini where

import Data.Functor.Identity (Identity(..))
import Data.Functor.Const    (Const(..))
import Data.Functor.Compose  (Compose(..))
import Data.Monoid           (Sum(..))
import Data.Set              (Set)
import qualified Data.Set as Set
import Control.Monad.Writer  (Writer, writer, runWriter)
import Test.QuickCheck

------------------------------------------------------------------------
-- 0. The room's arrow, both forms; each definable from the other.
--    sequenceA :: (Traversable t, Applicative f) => t (f a) -> f (t a)
--    traverse  :: (Traversable t, Applicative f) => (a -> f b) -> t a -> f (t b)
------------------------------------------------------------------------

seqA :: (Traversable t, Applicative f) => t (f a) -> f (t a)
seqA = traverse id

trav :: (Traversable t, Applicative f) => (a -> f b) -> t a -> f (t b)
trav g = seqA . fmap g

------------------------------------------------------------------------
-- 1. A hand-rolled Traversable so every law is IN VIEW (no GHC magic).
--    Tree is a covariant endofunctor Hask -> Hask. The spine (shape) is
--    fixed BEFORE payload effects run -- that is exactly why the forward
--    swap is total and the backward swap is not (shape can't be read out
--    of f). We derive Functor+Foldable but write traverse by hand.
------------------------------------------------------------------------

data Tree a = Leaf a | Branch (Tree a) (Tree a)
  deriving (Show, Eq, Functor, Foldable)

traverseTree :: Applicative f => (a -> f b) -> Tree a -> f (Tree b)
traverseTree k (Leaf a)     = Leaf <$> k a
traverseTree k (Branch l r) = Branch <$> traverseTree k l <*> traverseTree k r

sequenceTree :: Applicative f => Tree (f a) -> f (Tree a)
sequenceTree = traverseTree id      -- the nat transf  t.f ==> f.t

instance Arbitrary a => Arbitrary (Tree a) where
  arbitrary = sized go
    where go 0 = Leaf <$> arbitrary
          go n = oneof [ Leaf <$> arbitrary
                       , Branch <$> go (n `div` 2) <*> go (n `div` 2) ]

------------------------------------------------------------------------
-- 2. The list instance, spelled out, for the element-chases.
--    sequenceL = foldr (\x acc -> (:) <$> x <*> acc) (pure []).
------------------------------------------------------------------------

sequenceL :: Applicative f => [f a] -> f [a]
sequenceL = foldr (\x acc -> (:) <$> x <*> acc) (pure [])

traverseL :: Applicative f => (a -> f b) -> [a] -> f [b]
traverseL k = sequenceL . map k

------------------------------------------------------------------------
-- 3. Applicative morphisms (preserve pure and <*>) -- the arrows over
--    which Naturality #2 is quantified.
--
--    maybeToList :: Maybe ~> []  IS an applicative morphism:
--      maybeToList (pure x)  = [x]                       = pure x
--      maybeToList (u <*> v) = maybeToList u <*> maybeToList v
------------------------------------------------------------------------

maybeToList :: Maybe a -> [a]
maybeToList Nothing  = []
maybeToList (Just a) = [a]

------------------------------------------------------------------------
-- LAWS AS QUICKCHECK PROPERTIES
------------------------------------------------------------------------

-- NATURALITY #1 (payload), FREE from `forall a`:
--   fmap (fmap h) . sequenceA  ==  sequenceA . fmap (fmap h)
prop_naturality_payload :: Tree (Maybe Int) -> Fun Int Int -> Bool
prop_naturality_payload t (Fun _ h) =
      fmap (fmap h) (sequenceTree t)            -- right-then-down
  ==  sequenceTree (fmap (fmap h) t)            -- down-then-right

-- NATURALITY #2 (effect), over the applicative morphism maybeToList:
--   phi . sequenceA  ==  sequenceA . fmap phi
prop_naturality_effect :: Tree (Maybe Int) -> Bool
prop_naturality_effect t =
      maybeToList (sequenceTree t)
  ==  sequenceTree (fmap maybeToList t)

-- TRAVERSABLE LAW 2 (IDENTITY) -- NOT free; spine induction:
--   traverse Identity = Identity
prop_identity_law :: Tree Int -> Bool
prop_identity_law t = runIdentity (traverseTree Identity t) == t

-- TRAVERSABLE LAW 3 (COMPOSITION) against applicative Compose -- NOT free:
--   traverse (Compose . fmap g . k) = Compose . fmap (traverse g) . traverse k
prop_composition_law :: Tree Int -> Bool
prop_composition_law t =
      getCompose (traverseTree (Compose . fmap g . k) t)
  ==  getCompose (Compose (fmap (traverseTree g) (traverseTree k t)))
  where k x = if even x then Just x else Nothing :: Maybe Int
        g x = [x, x + 1] :: [Int]

-- traverse = sequenceA . fmap k  (the factoring used throughout)
prop_traverse_via_sequence :: Tree Int -> Bool
prop_traverse_via_sequence t =
      traverseTree k t == sequenceTree (fmap k t)
  where k x = if even x then Just x else Nothing :: Maybe Int

------------------------------------------------------------------------
-- 4. CORRECTED counterexample to Naturality #2 for a NON-morphism.
--    `dup` FAILS pure-preservation (dup (pure x) = [x,x] /= [x] = pure x),
--    so it is NOT an applicative morphism. (Failing pure alone disqualifies
--    it; we make NO claim that it preserves <*> -- it does not.) The witness
--    uses the EMPTY container, where `pure` is the only thing that runs, so
--    the pure-failure is isolated -- avoiding the coincidental pass of
--    `const []`.
--      dup (traverse Just [])   = dup (Just [])  = [[], []]   (length 2)
--      traverse (dup . Just) [] = pure []         = [[]]       (length 1)
------------------------------------------------------------------------

dup :: Maybe a -> [a]
dup Nothing  = []
dup (Just x) = [x, x]

starFailsForDup :: Bool
starFailsForDup =
      dup (traverseL Just ([] :: [Int]))      -- LHS = dup (Just []) = [[], []]
  /=  traverseL (dup . Just) ([] :: [Int])    -- RHS = pure []       = [[]]
  -- [[], []]  /=  [[]]   ==>  True  (the law genuinely fails, via pure)

------------------------------------------------------------------------
-- 5. The Foldable shadow: f = Const m collapses traverse to foldMap.
--    Const m is Applicative iff m is a Monoid.
------------------------------------------------------------------------

sumViaTraverse :: [Int] -> Int
sumViaTraverse = getSum . getConst . traverseL (Const . Sum)
-- sumViaTraverse [1,2,3,4] == 10

-- Fubini-via-Const on the Tree: layer-swap is total-preserving because
-- Sum is a commutative monoid (the Fubini hypothesis in costume).
prop_fubini_const :: Tree Int -> Bool
prop_fubini_const t =
      getSum (getConst (traverseTree (Const . Sum) t))
  ==  sum t

------------------------------------------------------------------------
-- 6. ISO corner (f = Identity) vs OBSTRUCTION (f = Maybe annihilates).
------------------------------------------------------------------------

isoIdentity :: [Int] -> Bool
isoIdentity xs = runIdentity (sequenceL (map Identity xs)) == xs   -- iso

notInjective :: Bool
notInjective =
  sequenceL [Just (1 :: Int), Nothing] == sequenceL [Nothing]      -- both Nothing
  -- two distinct inputs, one output  ==>  no left inverse  ==>  NOT iso

------------------------------------------------------------------------
-- 7. PARAMETRICITY BOUNDARY: a lawless inhabitant of the traverse type.
--    Typechecks, satisfies Naturality #1, but BREAKS the identity law.
--    Witnessed by a concrete NON-PALINDROME (no vacuous escape hatch).
------------------------------------------------------------------------

badTraverse :: Applicative f => (a -> f b) -> [a] -> f [b]
badTraverse k = sequenceL . map k . reverse    -- visits in reversed order

-- Concrete witness: [1,2] is not a palindrome, so badTraverse Identity
-- reverses it and traverse Identity = Identity genuinely FAILS.
prop_bad_breaks_identity :: Bool
prop_bad_breaks_identity =
      runIdentity (badTraverse Identity [1, 2 :: Int]) == [2, 1]   -- reversed
  &&  runIdentity (badTraverse Identity [1, 2 :: Int]) /= [1, 2]   -- != identity

------------------------------------------------------------------------
-- 8. Chase D: accumulate in lockstep (t=[], f=Writer (Sum Int)).
--    alpha = fst . runWriter forgets the log; it is an applicative
--    morphism INTO Identity-strength, so traversing with (alpha . tick)
--    -- which lands in plain Int, not an effect -- is just `map`. That is
--    the honest, well-typed form of the square (alpha . tick :: Int -> Int
--    cannot be the argument of traverse, which needs a -> f b).
------------------------------------------------------------------------

tick :: Int -> Writer (Sum Int) Int
tick x = writer (x, Sum 1)

alpha :: Writer (Sum Int) a -> a
alpha = fst . runWriter

prop_writer_fubini :: Bool
prop_writer_fubini =
      alpha (traverseL tick [10, 20])     -- = fst ([10,20], Sum 2) = [10,20]
  ==  map (alpha . tick) [10, 20]         -- = [10,20]  (alpha collapses to Identity-strength)

------------------------------------------------------------------------
-- 9. CASE STUDY: validate-then-batch = batch-then-validate.
--    Validation [Err] accumulates ALL errors (middle row of II.5).
--    Naturality #2 holds across `summarize` IFF codeOf is a monoid hom.
------------------------------------------------------------------------

data Err     = Err { errCode :: ErrCode, errMsg :: String } deriving (Eq, Show)
type ErrCode = String
data RawItem = RawItem Int deriving (Eq, Show)   -- payload = #errors to emit
data Item    = Item      deriving (Eq, Show)

data Validation e a = Failure e | Success a deriving (Eq, Show)

instance Functor (Validation e) where
  fmap _ (Failure e) = Failure e
  fmap g (Success a) = Success (g a)

instance Monoid e => Applicative (Validation e) where
  pure = Success
  Failure e1 <*> Failure e2 = Failure (e1 <> e2)   -- ACCUMULATE
  Failure e1 <*> Success _  = Failure e1
  Success _  <*> Failure e2 = Failure e2
  Success g  <*> Success a  = Success (g a)

validateItem :: RawItem -> Validation [Err] Item
validateItem (RawItem n)
  | n <= 0    = Success Item
  | otherwise = Failure [ Err ("E" ++ show i) ("err" ++ show i) | i <- [1..n] ]

-- Witnessed applicative morphism, carrying its monoid-hom audit artifact.
newtype MonoidHom m n = UnsafeHom { appHom :: m -> n }

data AppMorph m n where
  HoistByHom :: (Monoid m, Monoid n) => MonoidHom m n -> AppMorph m n

hoistValidationErr :: (m -> n) -> Validation m a -> Validation n a
hoistValidationErr h (Failure e) = Failure (h e)
hoistValidationErr _ (Success a) = Success a

runMorph :: AppMorph m n -> Validation m a -> Validation n a
runMorph (HoistByHom (UnsafeHom h)) = hoistValidationErr h

-- CORRECT codeOf: a monoid homomorphism [Err] -> Set ErrCode.
codeOf :: [Err] -> Set ErrCode
codeOf = Set.fromList . map errCode

summarizeM :: AppMorph [Err] (Set ErrCode)
summarizeM = HoistByHom (UnsafeHom codeOf)

-- The naturality-II square as a property (paths must agree).
prop_naturalityII :: [RawItem] -> Bool
prop_naturalityII batch =
      runMorph summarizeM (traverse validateItem batch)
   == traverse (runMorph summarizeM . validateItem) batch

-- The CHEAP guard the bugged `take 1` codeOf would fail (no traversal):
prop_codeOf_is_hom :: [Err] -> [Err] -> Bool
prop_codeOf_is_hom xs ys =
      codeOf (xs <> ys) == codeOf xs <> codeOf ys
   && codeOf [] == mempty

------------------------------------------------------------------------

main :: IO ()
main = do
  putStrLn "Naturality #1 (payload, FREE from forall):"
  quickCheck prop_naturality_payload
  putStrLn "Naturality #2 (effect, over applicative morphism maybeToList):"
  quickCheck prop_naturality_effect
  putStrLn "Identity law (NOT free; spine induction):"
  quickCheck prop_identity_law
  putStrLn "Composition law (NOT free; against Compose):"
  quickCheck prop_composition_law
  putStrLn "traverse = sequenceA . fmap k:"
  quickCheck prop_traverse_via_sequence
  putStrLn "Fubini via Const (Sum): layer-swap total-preserving:"
  quickCheck prop_fubini_const
  putStrLn "Writer-Fubini in lockstep:"           >> print prop_writer_fubini
  putStrLn "(*) FAILS for non-morphism dup:"      >> print starFailsForDup
  putStrLn "sumViaTraverse [1,2,3,4] (= 10):"     >> print (sumViaTraverse [1,2,3,4])
  putStrLn "Identity iso corner:"                 >> quickCheck isoIdentity
  putStrLn "Maybe obstruction (not injective):"   >> print notInjective
  putStrLn "Lawless inhabitant breaks identity:"  >> print prop_bad_breaks_identity
  putStrLn "Case study naturality-II square:"     >> quickCheck prop_naturalityII
  putStrLn "codeOf is a monoid homomorphism:"     >> quickCheck prop_codeOf_is_hom
