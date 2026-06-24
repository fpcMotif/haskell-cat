{-# LANGUAGE RankNTypes          #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE DeriveFunctor       #-}
{-# LANGUAGE FlexibleContexts    #-}

-- |
-- Module      : FoldFree
-- Description : foldFree as the UNIQUE arrow out of a free monad, realising the
--               natural ISO  Nat(f, U m) ~= MonadMorphism(Free f, m) -- the
--               hom-set bijection of the adjunction  Free -| U  on [Hask,Hask].
--
-- SOURCE / TARGET CATEGORIES (House Rule 1):
--   * End  = [Hask, Hask]      objects: functors; morphisms: natural transes.
--   * Mon  = monads on Hask    objects: monads;  morphisms: MONAD MORPHISMS
--                              (nat. transes commuting with pure and join).
--   * U    : Mon  -> End   forgetful, COVARIANT.
--   * Free : End  -> Mon   its LEFT ADJOINT, COVARIANT.  Free -| U.
--   No contravariant turn occurs anywhere in this room (contrast contramap):
--   every functor here is covariant. The ONLY variance to track is that of the
--   hom-functor Mon(Free(-),-): contravariant in the 1st slot, covariant in 2nd.
--
-- THE ARROW: 'foldFree' is the RIGHT-to-LEFT direction of the hom-iso. It takes
--   a one-step handler  beta : f ==> U m  (an element of Nat(f,Um)) to the
--   UNIQUE monad morphism  foldFree beta : Free f --> m.  At fixed beta it is a
--   one-way ==> of monads; the ISO is on hom-SETS and only onto the MONAD-
--   MORPHISM subset of Nat(Free f, m).
--
-- No compiler was available (this Windows box has no GHC -- see NOTES.md);
-- every type below is reasoned by hand. Run via play.haskell.org if desired.
module FoldFree
  ( -- * The free monad (initial algebra of  a + f X)
    Free (..)
  , liftF                  -- unit eta of the adjunction
    -- * The universal arrow and the hom-set iso
  , foldFree               -- the right-adjunct
  , toFold, fromFold       -- the bijection  Nat(f,Um) ~= MonadMorphism(Free f,m)
  , prop_iso_left          -- fromFold . toFold = id            (holds ALWAYS)
  , prop_iso_right         -- toFold . fromFold = id            (only on morphisms)
    -- * Naturality: the FREE theorem (payload square) vs the PROVED laws
  , prop_foldFree_natural  -- free theorem  (parametricity in a)
  , prop_morphism_pure     -- proved by induction (NOT free)
  , prop_morphism_bind     -- proved by induction (NOT free)
    -- * Counit, retract, factorisation through eps
  , retract                -- counit  eps = foldFree id
  , foldFreeViaCounit
  , prop_fold_factors      -- foldFree beta = retract . hoistFree beta
    -- * Functoriality of Free on morphisms
  , hoistFree
  , prop_hoist_functor     -- hoistFree (b.a) = hoistFree b . hoistFree a
  , prop_hoist_fold_fusion -- foldFree b . hoistFree a = foldFree (b . a)   (★)
    -- * Initial-algebra semantics: foldFree IS a catamorphism
  , cataFree
  , prop_cata_eq_fold
    -- * Codensity / Yoneda improvement (fix the quadratic >>=)
  , Codensity (..)
  , reflect, improve       -- reflect = embed ; improve = reify = CoYoneda collapse
  , prop_improve_reflect   -- improve . reflect = id   (the asymptotic speedup)
    -- * A signature to chase elements through (algebraic-effects flavour)
  , TeletypeF (..)
  , Teletype
  , putLine, getLine'
    -- * The worked element-chase as runnable code
  , prog, demo
  ) where

import Prelude hiding (getLine)
import Data.Maybe (maybeToList)

-- ---------------------------------------------------------------------------
-- I.  THE FREE MONAD  =  INITIAL ALGEBRA OF   B a X = a + f X
-- ---------------------------------------------------------------------------
--   Free f a ~= mu X. (a + f X)
--   Pure :: a            -- "stop, here is the value"  (the  a  summand)
--   Free :: f (Free f a) -- "one more f-layer"         (the  f X summand)

data Free f a = Pure a | Free (f (Free f a))
  deriving Functor

-- | The adjunction UNIT  eta_f : f ==> U (Free f). One f-layer, then stop.
--   The iso is "everything is determined by what you do AFTER liftF".
liftF :: Functor f => f a -> Free f a
liftF = Free . fmap Pure

instance Functor f => Applicative (Free f) where
  pure = Pure
  Pure g  <*> x = fmap g x
  Free fg <*> x = Free (fmap (<*> x) fg)

instance Functor f => Monad (Free f) where
  return = pure
  Pure a  >>= k = k a                        -- graft at the leaf
  Free fa >>= k = Free (fmap (>>= k) fa)     -- walk to every leaf  (the O(n^2))
  -- LAWS for Free are a SEPARATE structural induction, NOT given by deriving.

-- ---------------------------------------------------------------------------
-- II.  foldFree : THE UNIQUE ARROW OUT, AND THE HOM-SET BIJECTION
-- ---------------------------------------------------------------------------
--   beta : forall x. f x -> m x  is a NATURAL TRANSFORMATION f ==> U m
--     (the inner rank-2 forall encodes naturality in the payload x).
--   foldFree beta : Free f a -> m a  is the UNIQUE monad morphism with
--     foldFree beta . liftF == beta.

foldFree :: forall f m a. (Functor f, Monad m)
         => (forall x. f x -> m x)           -- ^ beta : f ==> U m
         -> Free f a -> m a
foldFree _    (Pure a)  = pure a             -- Pure |-> pure (m's unit)
foldFree beta (Free fa) = beta fa >>= foldFree beta
-- ELEMENT-CHASE that foldFree beta . liftF = beta :
--   foldFree beta (liftF fx)
--     = foldFree beta (Free (fmap Pure fx))
--     = beta (fmap Pure fx) >>= foldFree beta
--     = fmap Pure (beta fx) >>= foldFree beta     -- NATURALITY of beta (!)
--     = beta fx >>= (foldFree beta . Pure)        -- fmap u w >>= h = w >>= (h.u)
--     = beta fx >>= pure                          -- foldFree beta (Pure a) = pure a
--     = beta fx.                                   -- right identity of m
-- LOAD-BEARING ingredients: naturality of beta (the inner forall) + m's
-- right-unit law; the middle rewrite is the derived fmap/bind identity
-- (a consequence of m's monad laws). NONE of them gives the morphism law below.

-- | Bijection, opening direction. Just 'foldFree' at the rank-2 forall.
toFold :: (Functor f, Monad m)
       => (forall x. f x -> m x) -> (forall a. Free f a -> m a)
toFold beta = foldFree beta

-- | Bijection, closing direction: restrict a morphism to the generators.
fromFold :: Functor f
         => (forall a. Free f a -> m a) -> (forall x. f x -> m x)
fromFold phi = phi . liftF
-- WHERE IT IS ISO / WHAT OBSTRUCTS THE OTHER ROUND-TRIP:
--   fromFold (toFold beta) = beta            -- ALWAYS (the chase above).
--   toFold (fromFold phi)  = phi             -- IFF phi is a MONAD MORPHISM.
-- For a merely-natural phi ignoring pure/join, foldFree (phi.liftF) /= phi.
-- So the bijection is  Nat(f,Um) ~= MonadMorphism(Free f,m) -- the RHS is the
-- morphism SUBSET of Nat(Free f,m). The forall does NOT certify the morphism
-- laws; that obstruction, named honestly, is the whole point.

-- | Round-trip 1: holds for ANY natural beta.
prop_iso_left :: (Functor f, Monad m, Eq (m x))
              => (forall y. f y -> m y) -> f x -> Bool
prop_iso_left beta fx = fromFold (toFold beta) fx == beta fx

-- | Round-trip 2: assert ONLY when phi is supplied as a genuine monad morphism.
prop_iso_right :: (Functor f, Monad m, Eq (m a))
               => (forall b. Free f b -> m b) -> Free f a -> Bool
prop_iso_right phi t = toFold (fromFold phi) t == phi t

-- ---------------------------------------------------------------------------
-- III.  NATURALITY: THE FREE THEOREM (payload) vs THE PROVED LAWS
-- ---------------------------------------------------------------------------
-- (NAT) Parametricity over the OUTER  a  gives, FOR FREE, the naturality square
--   of foldFree beta : Free f ==> m in the payload. That is the ONLY free gift.

prop_foldFree_natural
  :: (Functor f, Monad m, Eq (m b))
  => (forall x. f x -> m x) -> (a -> b) -> Free f a -> Bool
prop_foldFree_natural beta g t =
  fmap g (foldFree beta t) == foldFree beta (fmap g t)

-- The MONAD-MORPHISM laws -- each a SEPARATE structural induction, NOT free:

-- | pure-law (trivial: Pure case).  foldFree beta . pure = pure.
prop_morphism_pure
  :: (Functor f, Monad m, Eq (m a))
  => (forall x. f x -> m x) -> a -> Bool
prop_morphism_pure beta a = foldFree beta (pure a) == pure a

-- | bind-law.  foldFree beta (m >>= k) = foldFree beta m >>= (foldFree beta . k).
--   PROVED BY INDUCTION ON THE Free TREE (not parametricity):
--     base m = Pure a:  LHS = foldFree beta (k a)
--                       RHS = pure a >>= (foldFree beta . k) = foldFree beta (k a).  OK
--     step m = Free fa: ...uses NATURALITY of beta in the node step, the IH on
--                       the subtree, AND ASSOCIATIVITY of m's >>= -- that last
--                       line is why this is a theorem about m, not a free gift.
prop_morphism_bind
  :: (Functor f, Monad m, Eq (m b))
  => (forall x. f x -> m x) -> Free f a -> (a -> Free f b) -> Bool
prop_morphism_bind beta m k =
  foldFree beta (m >>= k) == (foldFree beta m >>= (foldFree beta . k))

-- UNIQUENESS (why "passes the test => behaves in prod"):
--   If phi is ANY monad morphism with phi . liftF = beta, then phi = foldFree beta.
--   Induction: phi (Pure a) = pure a = foldFree beta (Pure a) (pure-law); on a
--   Free node, the bind-law + phi.liftF = beta + IH force agreement. There is NO
--   second interpreter to disagree with the one a property pinned on liftF;
--   pinning phi . liftF pins phi EVERYWHERE.

-- ---------------------------------------------------------------------------
-- IV.  COUNIT, RETRACT, FACTORISATION THROUGH eps
-- ---------------------------------------------------------------------------
-- Counit eps_m = foldFree id : Free (U m) ==> m. NOT invertible (adjunction,
-- not equivalence). The hom-iso factors as  foldFree beta = eps_m . Free beta.

retract :: Monad m => Free m a -> m a
retract = foldFree id

foldFreeViaCounit :: (Functor f, Monad m)
                  => (forall x. f x -> m x) -> Free f a -> m a
foldFreeViaCounit beta = retract . hoistFree beta

prop_fold_factors :: (Functor f, Monad m, Eq (m a))
                  => (forall x. f x -> m x) -> Free f a -> Bool
prop_fold_factors beta t = foldFree beta t == foldFreeViaCounit beta t

-- ---------------------------------------------------------------------------
-- V.  FUNCTORIALITY OF Free ON MORPHISMS  (hoistFree = Free on arrows)
-- ---------------------------------------------------------------------------
-- hoistFree alpha : Free f ==> Free g relabels every f-layer by alpha; it is
-- the action of  Free : End -> Mon  on a morphism alpha : f ==> g. Covariant.
-- Constraint is exactly  Functor g : we apply alpha FIRST (giving g (Free f a)),
-- then fmap the recursion over the TARGET g. (The library does the same; the
-- alternative  Free (alpha (fmap (hoistFree alpha) fa))  would fmap over the
-- SOURCE f and so demand  Functor f -- equal by naturality of alpha, but a
-- different constraint. We match the stated  Functor g  signature.)

hoistFree :: Functor g
          => (forall x. f x -> g x) -> Free f a -> Free g a
hoistFree _     (Pure a)  = Pure a
hoistFree alpha (Free fa) = Free (fmap (hoistFree alpha) (alpha fa))

prop_hoist_functor
  :: (Functor f, Functor g, Functor h, Eq (Free h a))
  => (forall x. g x -> h x) -> (forall x. f x -> g x) -> Free f a -> Bool
prop_hoist_functor beta alpha t =
  hoistFree (beta . alpha) t == (hoistFree beta . hoistFree alpha) t

-- | THE HEADLINE FUSION (★), proved by induction. Four ingredients in the Free
--   step: naturality of alpha, naturality of beta, the monad law
--   fmap u w >>= h = w >>= (h.u), and the IH. NOT a single free theorem.
prop_hoist_fold_fusion
  :: (Functor f, Functor g, Monad m, Eq (m a))
  => (forall x. g x -> m x) -> (forall x. f x -> g x) -> Free f a -> Bool
prop_hoist_fold_fusion beta alpha t =
  (foldFree beta . hoistFree alpha) t == foldFree (beta . alpha) t

-- ---------------------------------------------------------------------------
-- VI.  INITIAL-ALGEBRA SEMANTICS:  foldFree IS A CATAMORPHISM
-- ---------------------------------------------------------------------------
-- Free f a is the initial algebra of B a X = a + f X. The catamorphism with
-- algebra alg : a + f r -> r is the unique B-algebra map. Choosing r = m a and
-- alg = (pure ||| join.beta) reproduces foldFree EXACTLY -- foldr one floor up.

cataFree :: Functor f
         => (a -> r)            -- ^ handle the  a  summand  (here: pure)
         -> (f r -> r)          -- ^ handle the  f r summand (here: join.beta)
         -> Free f a -> r
cataFree onPure _   (Pure a)  = onPure a
cataFree onPure onF (Free fa) = onF (fmap (cataFree onPure onF) fa)

prop_cata_eq_fold :: (Functor f, Monad m, Eq (m a))
                  => (forall x. f x -> m x) -> Free f a -> Bool
prop_cata_eq_fold beta t =
  foldFree beta t == cataFree pure (\fmr -> beta fmr >>= id) t
  -- (beta fmr >>= id) = join (beta fmr); fmr :: f (m a) so beta fmr :: m (m a).

-- ---------------------------------------------------------------------------
-- VII.  CODENSITY / YONEDA: FIX THE QUADRATIC  (>>=)
-- ---------------------------------------------------------------------------
-- Free's (>>=) re-walks the left spine -> O(n^2), the monadic (++)-left-nest.
-- Codensity m a = forall b. (a -> m b) -> m b is the right Kan extension Ran_m m;
-- its (>>=) is FUNCTION COMPOSITION -> O(1) bind. Bridge = the Lesson 0006
-- CoYoneda collapse  forall b. (a->b)->g b ~= g a  via  \t -> t id.

newtype Codensity m a = Codensity { runCodensity :: forall b. (a -> m b) -> m b }

instance Functor (Codensity m) where
  fmap g (Codensity t) = Codensity (\k -> t (k . g))

instance Applicative (Codensity m) where
  pure a = Codensity (\k -> k a)
  Codensity tf <*> Codensity ta = Codensity (\k -> tf (\g -> ta (\a -> k (g a))))

instance Monad (Codensity m) where
  return = pure
  Codensity t >>= f = Codensity (\k -> t (\a -> runCodensity (f a) k))
  -- NO traversal of accumulated structure: composition of continuations -> O(1).

-- | reflect : embed m into its Codensity (the Kleisli/Yoneda embedding).
reflect :: Monad m => m a -> Codensity m a
reflect ma = Codensity (\k -> ma >>= k)

-- | improve = reify = the CoYoneda collapse (\t -> t pure), cf. Yukita's
--   (\t -> t id). Lowers Codensity back to m.
improve :: Monad m => Codensity m a -> m a
improve (Codensity t) = t pure

-- | improve . reflect = id  (collapse undoes embedding):
--   improve (reflect ma) = (\k -> ma >>= k) pure = ma >>= pure = ma.  (right id)
--   This is the RIGHT-UNIT round-trip -- ONE leg of the full Codensity iso; the
--   other leg  reflect . improve = id  is the parametricity half, not chased here.
--   reflect is a MONAD MORPHISM (an instance of the uniqueness above), so the
--   speedup is OBSERVABLY the same program: O(n^2) -> O(n) for left-nested binds.
prop_improve_reflect :: (Monad m, Eq (m a)) => m a -> Bool
prop_improve_reflect ma = improve (reflect ma) == ma

-- ---------------------------------------------------------------------------
-- VIII.  A SIGNATURE TO CHASE ELEMENTS THROUGH  (algebraic-effects flavour)
-- ---------------------------------------------------------------------------
-- TeletypeF is a Lawvere-style signature: PutLine (arity 1) and GetLine (takes
-- the read String to continue). Free TeletypeF is its term monad; a
-- beta : TeletypeF ==> m is a HANDLER; foldFree beta is the unique interpreter.

data TeletypeF k
  = PutLine String k
  | GetLine (String -> k)
  deriving Functor

type Teletype = Free TeletypeF

putLine :: String -> Teletype ()
putLine s = liftF (PutLine s ())

getLine' :: Teletype String
getLine' = liftF (GetLine id)

-- USAGE (commented; needs an IO handler + QuickCheck Arbitrary for carriers):
--   ioHandler :: TeletypeF x -> IO x
--   ioHandler (PutLine s k) = putStrLn s >> pure k
--   ioHandler (GetLine h)   = h <$> Prelude.getLine
--   run a program:  foldFree ioHandler myProgram :: IO a
-- Because foldFree is UNIQUE, a green prop on a PURE handler is evidence about
-- THE interpreter, not merely an interpreter: that is the prod guarantee.

-- ---------------------------------------------------------------------------
-- IX.  THE WORKED ELEMENT-CHASE, AS RUNNABLE CODE
-- ---------------------------------------------------------------------------
-- f = Maybe, m = [], beta = maybeToList. Two Just layers around 7.
prog :: Free Maybe Int
prog = Free (Just (Free (Just (Pure 7))))

demo :: [Int]
demo = foldFree maybeToList prog          -- == [7]
