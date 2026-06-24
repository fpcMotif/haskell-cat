{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE ScopedTypeVariables #-}

-- | Parametricity is naturality — and strictly more, worked on
--   reverse : [] ==> [].
--
-- Source/target category: Hask (types as objects, total functions as
-- morphisms; composition (.), identity id). The functor in play is the list
-- endofunctor  [] : Hask -> Hask,  COVARIANT: its action on morphisms is
-- map :: (a -> b) -> ([a] -> [b]), with NO argument flip (map id = id,
-- map (g . f) = map g . map f). Both the source and the target of our natural
-- transformation are this same covariant functor, so
--   reverse :: forall a. [a] -> [a]
-- is a natural transformation [] ==> [] (CTFP 1.10).
--
-- NOTE (this machine has no Haskell toolchain; see NOTES "Environment"):
-- this module is type-correct by reasoning, and the QuickCheck properties are
-- the *executable witnesses* of the laws proven by hand in the lesson. Run on
-- play.haskell.org (add the QuickCheck package).
module Parametricity where

import Data.List (foldl', sortOn)
import Test.QuickCheck

------------------------------------------------------------------------
-- 1. The natural transformation itself, as a concrete total inhabitant.
------------------------------------------------------------------------

-- A total, correct reversal; a legitimate component family t_a : [a] -> [a].
rev :: forall a. [a] -> [a]
rev = foldl' (flip (:)) []

-- The functor action of [] (Hask's fmap @[] is map), named so the naturality
-- square reads off the type. mapL :: (a -> b) -> [a] -> [b].
mapL :: (a -> b) -> [a] -> [b]
mapL = map

-- §3 Wadler's middle row: forall a. a -> a is PINNED to id by its free
-- theorem (f . r = r . f for all f forces r = id). Here is the only one.
poly_id :: forall a. a -> a
poly_id = id

------------------------------------------------------------------------
-- 2. The Yoneda iso (covariant Yoneda lemma at f = []): the place the
--    forall is a natural ISOMORPHISM, in contrast to the one-way arrow rev.
--      forall b. (a -> b) -> [b]   ~=   [a]
--    Specialised to the list functor f = []. (This is Yoneda, NOT CoYoneda:
--    CoYoneda is the dual coend  exists b. ([b], b -> a) ~= [a].)
------------------------------------------------------------------------

newtype YonedaList a = YonedaList { runCoyo :: forall b. (a -> b) -> [b] }

toCoyo :: [a] -> YonedaList a
toCoyo xs = YonedaList (\k -> map k xs)      -- \k -> fmap k xs

fromCoyo :: YonedaList a -> [a]
fromCoyo (YonedaList g) = g id               -- instantiate the quantifier at id
-- fromCoyo . toCoyo = id  is immediate (map id = id).
-- toCoyo . fromCoyo = id  is the FREE THEOREM of the polymorphic g
--   (naturality in b forces g k = map k (g id)); NOT definitional, and NOT
--   QuickCheckable (it needs a polymorphic YonedaList input — see round2).

------------------------------------------------------------------------
-- 3. Boehm-Berarducci: lists are their own right fold (one-way without
--    parametricity; an iso WITH it). forall r. (a->r->r) -> r -> r ~= [a].
--    (flip foldr argument order: cons first, then nil.)
------------------------------------------------------------------------

newtype ChurchList a = ChurchList { runList :: forall r. (a -> r -> r) -> r -> r }

fromList :: [a] -> ChurchList a
fromList xs = ChurchList (\cons nil -> foldr cons nil xs)

toList :: ChurchList a -> [a]
toList (ChurchList g) = g (:) []
-- toList . fromList = id holds (induction-free chase on [1,2,3]);
-- fromList . toList = id is justified by the free theorem of the encoding
-- (the foldr/build fusion law) and FAILS for non-parametric inhabitants
-- (e.g. ones built with seq).

-- §5b CPS / double negation: (forall r. (a -> r) -> r) ~= a (Yoneda at Identity)
newtype CPS a = CPS { runCPS :: forall r. (a -> r) -> r }
toCPS :: a -> CPS a
toCPS a = CPS (\k -> k a)
fromCPS :: CPS a -> a
fromCPS (CPS f) = f id

------------------------------------------------------------------------
-- 4. The integration-bug witness from the case study (§iv): a monomorphic
--    rearranger that peeks at the element LOSES the forall and breaks the
--    naturality square whenever the transform reorders its key.
------------------------------------------------------------------------

-- A genuine shape-only rearranger: forall a forces (NAT) by Reynolds.
arrange :: forall a. [a] -> [a]
arrange = reverse . take 5            -- newest-5; cannot inspect a

-- The impostor: monomorphic, sorts on a payload field. NOT forall a.
arrangeBad :: [(Int, String)] -> [(Int, String)]
arrangeBad = sortOn fst

------------------------------------------------------------------------
-- 5. The laws, as executable QuickCheck witnesses.
--    Fun/Fn generate a HETEROGENEOUS random f :: Int -> Char (target type
--    differs from source) — exactly what distinguishes a true natural
--    transformation from a payload-peeking impostor.
------------------------------------------------------------------------

-- (FREE) Naturality square: map f . rev = rev . map f. Proven by hand
-- (lesson §ii.1, L1+L2); the type alone guarantees it (§ii.2).
prop_naturality :: Fun Int Char -> [Int] -> Bool
prop_naturality (Fn f) xs =
  (mapL f . rev) xs == (rev . mapL f) xs

-- (RELATIONAL, NOT naturality) length-preservation: take R = total relation;
-- rev may only permute positions, never inspect/drop/duplicate.
prop_length_preserved :: [Int] -> Bool
prop_length_preserved xs = length (rev xs) == length xs

-- (SEPARATE LAW, NOT free) involution: needs its own induction via
-- rev (a ++ b) = rev b ++ rev a. const [], take 3, tail share rev's type and
-- are NOT involutive.
prop_involution :: [Int] -> Bool
prop_involution xs = rev (rev xs) == xs

-- (FREE: map id = id) Yoneda round-trip 1 (the DEFINITIONAL direction
-- fromCoyo . toCoyo = id).
prop_coyo_round1 :: [Int] -> Bool
prop_coyo_round1 xs = fromCoyo (toCoyo xs) == xs

-- Yoneda round-trip 2, observed through a fixed continuation k (YonedaList
-- has no Eq). This witnesses the SAME definitional round-trip
-- fromCoyo . toCoyo = id seen through k: both sides reduce to map k xs.
-- It does NOT witness the genuinely-free direction toCoyo . fromCoyo = id,
-- which is not QuickCheckable at all (it needs a polymorphic YonedaList input,
-- not one we built via toCoyo).
prop_coyo_round2 :: Fun Int Char -> [Int] -> Bool
prop_coyo_round2 (Fn k) xs =
  runCoyo (toCoyo (fromCoyo (toCoyo xs))) k == runCoyo (toCoyo xs) k

-- (FREE: induction-free chase) Church round-trip.
prop_church_round :: [Int] -> Bool
prop_church_round xs = toList (fromList xs) == xs

-- (§iv) The integration bug as a property FAILURE: decode flips the ordering
-- key, so map decode . arrangeBad /= arrangeBad . map decode.
brokenSquareWitness :: [(Int, String)] -> Bool
brokenSquareWitness xs =
  map decode (arrangeBad xs) == arrangeBad (map decode xs)
  where decode (k, s) = (negate k, s)        -- decode reverses the fst-order

main :: IO ()
main = do
  putStrLn "naturality  map f . rev = rev . map f  (FREE):"
  quickCheck prop_naturality
  putStrLn "length-preservation (relational, NOT naturality):"
  quickCheck prop_length_preserved
  putStrLn "involution (SEPARATE proof, NOT free):"
  quickCheck prop_involution
  putStrLn "Yoneda round-trip 1 (definitional, free: map id = id):"
  quickCheck prop_coyo_round1
  putStrLn "Yoneda round-trip 2 (definitional through k; free direction not QuickCheckable):"
  quickCheck prop_coyo_round2
  putStrLn "Church/Boehm-Berarducci round-trip:"
  quickCheck prop_church_round
  putStrLn "broken square (this SHOULD fail, exhibiting the §iv bug):"
  quickCheck (expectFailure brokenSquareWitness)
