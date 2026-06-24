{-# LANGUAGE MultiParamTypeClasses #-}  -- class GAction g a  (two parameters)
{-# LANGUAGE FlexibleInstances     #-}  -- instance GAction Rot3 Momentum (synonym head)
{-# LANGUAGE ScopedTypeVariables   #-}  -- forall on local proofs / clarity
{-# LANGUAGE InstanceSigs          #-}  -- 'act :: ...' written inside instances
{-# LANGUAGE DerivingStrategies    #-}  -- 'deriving stock' on the carriers
{-# LANGUAGE RankNTypes            #-}  -- the forall in 'naturalOnly' / 'Center'-style witnesses
-- (strict data fields with ! are Haskell-98; no BangPatterns needed.)

-- |
-- Module      : MomentMap
-- Description : The moment map  mu : F => G_func  as an EQUIVARIANT natural
--               transformation between two G-actions on the one-object
--               groupoid BG. Symmetry becomes a (separately) conserved quantity.
--
-- HEADLINE ARROW.  Fix a Lie group G with Lie algebra g and dual g*. A
-- Hamiltonian G-action on a phase space M is a functor  F : BG -> Set  (a
-- G-action, Phi). The coadjoint action of G on g* is another functor
--  G_func : BG -> Set  (the action Ad*). The moment map is the natural
-- transformation
--
--      mu : F => G_func,        mu_* : M -> g*,
--
-- whose single naturality square (BG has ONE object, so ONE square, but it
-- ranges over every g in G) is EXACTLY equivariance:
--
--      mu . Phi_g  ==  Ad*_g . mu        for every g in G.
--
-- THREE THINGS THE ESSAY KEEPS SEPARATE, AND SO DOES THIS MODULE:
--
--   (1) EQUIVARIANCE  (mu is a natural transformation of G-actions). This is
--       the categorical content. It is NOT a free theorem here: mu is
--       monomorphic, so the square is an honest computation, MODULO the action
--       laws a Haskell class cannot enforce.
--
--   (2) CONSERVATION  ({H, mu_xi} = 0, so mu_xi is constant along the flow of
--       H). This is a SEPARATE consequence of H being G-INVARIANT. Equivariance
--       alone does NOT give conservation; you need an invariant Hamiltonian.
--       Modeled by 'conserves' and 'prop_noether', proved by the bracket
--       computation, not by parametricity. This is Noether's theorem.
--
--   (3) PSEUDOVECTOR-NESS of angular momentum. L = x cross p transforms by
--       Ad*_R = R itself ONLY because det R = +1 (the group is SO(3), not
--       O(3)). Under an improper rotation (det = -1) the cross product picks up
--       an extra sign: L is a PSEUDOvector. Modeled by 'actSO3' vs 'actO3' and
--       witnessed by 'prop_pseudovector'. A property of the TARGET functor
--       G_func under the LARGER group, not of mu.
--
-- It is a natural transformation (one-way =>), NOT a natural iso in general:
-- mu is iso exactly when M is a single coadjoint orbit and Phi is transitive
-- and free (Kostant-Souriau); a non-injective momentum (mu collapsing a big M
-- onto one orbit) or a non-surjective one obstructs the inverse. Witness:
-- 'prop_mu_not_iso_witness'. This is the same shape as ev : V -> V** being a
-- natural iso only in finite dimension (Lesson 0007).
--
-- No compiler was available; every type below is reasoned by hand.
module MomentMap
  ( -- * The one-object groupoid BG as a class of G-actions
    GAction (..)
  , Phi
    -- * Concrete groups / algebras to chase elements through
  , Rot3 (..)        -- SO(3): a proper rotation, det = +1
  , O3 (..)          -- O(3): rotation possibly composed with a reflection
  , Vec3 (..), CoVec3 (..)
  , cross, dot, dual, undual
    -- * The two functors F, G_func : BG -> Set and the carriers
  , Phase (..)       -- F : a point (x,p) in M = T*R^3, the G-action Phi
  , Momentum         -- G_func : g* carrier, the coadjoint action Ad*
  , adStar           -- Ad*_g  : the coadjoint action on g* = so(3)* ~ R^3
    -- * The natural transformation mu : F => G_func
  , mu               -- mu_* : M -> g*,  (x,p) |-> x cross p  (angular momentum)
    -- * Naturality = equivariance (commented equation + QuickCheck property)
  , Equivariant (..)
  , equivarianceSquare
  , prop_mu_equivariant
    -- * The naturality square as a bundled intertwiner (Schur's shape)
  , Intertwiner (..)
  , intertwinerSquare
  , muIntertwiner
    -- * Conservation is SEPARATE: Noether via an invariant Hamiltonian
  , Hamiltonian (..)
  , poisson, conserves, prop_noether
    -- * Pseudovector: Ad*_R = R only because det R = +1
  , actSO3, actO3, prop_pseudovector
    -- * Where it is iso, and what obstructs it
  , prop_mu_not_iso_witness
    -- * Parametricity ledger: the naturality square ONLY, nothing else
  , naturalOnly
    -- * Adjacent ideas, honestly typed
  , Schur (..)       -- equivariance = intertwiner (Schur's lemma rhyme)
  , Comoment (..)    -- comoment map  g -> C^infty(M)  (Lie-algebra hom)
  , reducedSpace     -- Marsden-Weinstein reduction  mu^{-1}(c)/G_c
  ) where


-- ---------------------------------------------------------------------------
-- I.  THE ONE-OBJECT GROUPOID  BG  AS A CLASS OF G-ACTIONS
-- ---------------------------------------------------------------------------
--
-- SOURCE CATEGORY  = BG, the delooping of a group G:
--     objects   : exactly ONE, the bullet  *.
--     morphisms : the elements g of G; composition is the group product;
--                 every morphism is invertible (BG is a GROUPOID).
--     VARIANCE  : functors  BG -> Set  are COVARIANT (left actions). A
--                 contravariant functor BG^op -> Set is a RIGHT action; we use
--                 left actions throughout. (The coadjoint action is the
--                 contragredient/dual of the adjoint, and the dualization is
--                 where a contravariant turn hides -- see 'adStar' below.)
--                 BG^op ~ BG via g |-> g^{-1}; that inversion is the iso to
--                 watch, and is exactly what makes Ad* covariant.
--
-- TARGET CATEGORY  = Set (we model carriers as Haskell types). A functor
--     BG -> Set is precisely a SET WITH A G-ACTION; a functor BG -> Vect is a
--     REPRESENTATION. So both F (phase space) and G_func (g*) are objects of
--     the functor category [BG, Set], and mu is an arrow there.

-- | A left action of the group 'g' on the carrier 'a'. The whole functor
--   F : BG -> Set is this 'act' (object * |-> a; morphism g |-> act g :: a -> a).
class GAction g a where
  act :: g -> a -> a

-- LAWS each GAction instance must satisfy (NOT enforced; the FUNCTORIALITY of
-- F : BG -> Set):
--   (A1) act e          == id                      -- functor preserves id
--   (A2) act (g <> h)   == act g . act h           -- functor preserves comp
-- Without (A1)/(A2) the word "natural" is empty, so they are discharged per
-- instance below by element-chase.

-- | Phi names the symplectomorphism Phi_g : M -> M categorically (the image of
--   the morphism g under F).
type Phi g a = g -> a -> a

-- ---------------------------------------------------------------------------
-- II.  CONCRETE GROUPS, ALGEBRAS, CARRIERS
-- ---------------------------------------------------------------------------

-- | A 3-vector (position or momentum). Small integers stored as Double, so
--   equality in the runnable examples is exact.
data Vec3 = Vec3 !Double !Double !Double deriving stock (Eq, Show)

-- | An element of g* = so(3)*. A distinct type to keep the dualization visible
--   and stop us confusing M-vectors with momenta.
newtype CoVec3 = CoVec3 Vec3 deriving stock (Eq, Show)

dual :: Vec3 -> CoVec3
dual = CoVec3

undual :: CoVec3 -> Vec3
undual (CoVec3 v) = v

dot :: Vec3 -> Vec3 -> Double
dot (Vec3 a b c) (Vec3 x y z) = a*x + b*y + c*z

-- | The cross product. KEY FACT used twice below: for any A in O(3),
--      A u  cross  A v  ==  (det A) * A (u cross v).
--   det R = +1 on SO(3) (naturality holds); det = -1 on a reflection (the
--   pseudovector sign).
cross :: Vec3 -> Vec3 -> Vec3
cross (Vec3 a1 a2 a3) (Vec3 b1 b2 b3) =
  Vec3 (a2*b3 - a3*b2) (a3*b1 - a1*b3) (a1*b2 - a2*b1)

-- | SO(3) as a 3x3 matrix (rows), with the standing obligation R^T R = I and
--   det R = +1.
newtype Rot3 = Rot3 [[Double]] deriving stock (Eq, Show)

-- | O(3): a proper-or-improper orthogonal map, modeled as a sign times a
--   rotation,  O = (parity) * R, parity in {+1,-1}, parity = det.
data O3 = O3 { o3parity :: !Double, o3rot :: !Rot3 } deriving stock (Eq, Show)

-- | Apply a rotation matrix to a vector.
applyR :: Rot3 -> Vec3 -> Vec3
applyR (Rot3 [[a,b,c],[d,e,f],[g,h,i]]) (Vec3 x y z) =
  Vec3 (a*x + b*y + c*z) (d*x + e*y + f*z) (g*x + h*y + i*z)
applyR _ _ = error "applyR: Rot3 must be a 3x3 row-major matrix"

-- | Group composition for SO(3) = matrix product.
mulR :: Rot3 -> Rot3 -> Rot3
mulR (Rot3 a) (Rot3 b) = Rot3 [ [ sum [ a!!i!!k * b!!k!!j | k <- [0..2] ]
                                | j <- [0..2] ]
                              | i <- [0..2] ]

idR :: Rot3
idR = Rot3 [[1,0,0],[0,1,0],[0,0,1]]

-- ---------------------------------------------------------------------------
-- III.  THE TWO FUNCTORS  F, G_func : BG -> Set
-- ---------------------------------------------------------------------------
--
-- F (phase space).  M = T*R^3 = pairs (x, p). G = SO(3) acts diagonally:
--      Phi_R (x, p) = (R x, R p).
-- COVARIANT functor F : BG -> Set, * |-> M, morphism R |-> Phi_R.

data Phase = Phase { posn :: !Vec3, momn :: !Vec3 } deriving stock (Eq, Show)

instance GAction Rot3 Phase where
  act :: Rot3 -> Phase -> Phase
  act r (Phase x p) = Phase (applyR r x) (applyR r p)
  -- LAW DISCHARGE:
  --   (A1) act idR (Phase x p) = Phase (I x) (I p) = id.                    OK
  --   (A2) act (mulR r s) = applyR (rs) both slots = act r . act s.         OK

-- G_func (the coadjoint orbit space). Carrier g* = so(3)* ~ R^3; action is the
-- COADJOINT action Ad*_R. The adjoint of R on g ~ R^3 is R; the coadjoint is
-- the inverse-transpose; for ORTHOGONAL R, R^{-T} = R. Hence Ad*_R l = R l.
-- The contravariant turn (dual rep => inverse-transpose) is REAL but undone by
-- R^{-T} = R; we keep CoVec3 distinct to mark it.

type Momentum = CoVec3

-- | The coadjoint action Ad*_R on g* = so(3)*. For SO(3): R^{-T} = R.
adStar :: Rot3 -> Momentum -> Momentum
adStar r (CoVec3 l) = CoVec3 (applyR r l)

instance GAction Rot3 Momentum where
  act :: Rot3 -> Momentum -> Momentum
  act = adStar
  -- LAW DISCHARGE: adStar r = applyR r through the dual newtype:
  --   (A1) adStar idR = id.                                                 OK
  --   (A2) adStar (mulR r s) = adStar r . adStar s.                         OK

-- ---------------------------------------------------------------------------
-- IV.  THE NATURAL TRANSFORMATION  mu : F => G_func
-- ---------------------------------------------------------------------------
--
-- BG has ONE object *, so the NT mu has exactly ONE component
--      mu_* : M -> g*,      mu_* = mu  below.
-- The "family of components" collapses, for BG, to this single map -- but the
-- ONE naturality square it must satisfy still ranges over EVERY morphism g.
-- That is the whole subtlety of delooping: few objects, many morphisms.

-- | mu_* : M -> g*,  (x,p) |-> dual (x cross p). Angular momentum.
mu :: Phase -> Momentum
mu (Phase x p) = dual (x `cross` p)

-- ---------------------------------------------------------------------------
-- V.  NATURALITY  =  EQUIVARIANCE (commented equation, then QuickCheck)
-- ---------------------------------------------------------------------------
--
--             mu
--      M  ----------->  g*
--      |                |
--  F(R)=Phi_R       G_func(R)=Ad*_R          Ad*_R . mu  ==  mu . Phi_R
--      |                |
--      v                v
--      M  ----------->  g*
--             mu
--
-- THE EQUATION:  mu (Phi_R (x,p))  ==  Ad*_R (mu (x,p))   for every R in SO(3).
--
-- PROOF (one line; WHERE det R = +1 enters):
--   mu (Phi_R (x,p)) = dual ((R x) cross (R p))
--                    = dual (R (x cross p))     -- cross identity, det R = +1
--                    = Ad*_R (dual (x cross p)) = Ad*_R (mu (x,p)).
-- Naturality is LITERALLY equivariance of the cross product under proper
-- rotations. NOT delivered by parametricity (mu :: Phase -> Momentum is
-- monomorphic); an honest computation in the rep.

-- | A bundled naturality square: a group element with both actions and the NT
--   component, so a QuickCheck property can range over group elements -- the BG
--   analogue of ranging over homs in the Frobenius module. The constructor owes
--   the action laws (A1)/(A2) on eqSource and eqTarget.
data Equivariant g a b = Equivariant
  { eqGroup   :: g
  , eqSource  :: g -> a -> a     -- F(g)   = Phi_g
  , eqTarget  :: g -> b -> b     -- G(g)   = Ad*_g
  , eqNat     :: a -> b          -- the natural transformation's component, mu
  }

-- | The two endpoints of the naturality square at a point @x@. The square
--   commutes iff they are equal:
--     fst = nt . F(g)   (down-then-across, "act then mu")
--     snd = G(g) . nt   (across-then-down, "mu then act")
equivarianceSquare :: Equivariant g a b -> a -> (b, b)
equivarianceSquare (Equivariant g src tgt nt) x =
    ( nt (src g x)        -- nt . Phi_g
    , tgt g (nt x) )      -- Ad*_g . nt

-- | QuickCheck property: the equivariance square commutes for the supplied
--   rotation and phase point. (Import Test.QuickCheck and supply Arbitrary Rot3
--   / Arbitrary Phase to run.)
prop_mu_equivariant :: Rot3 -> Phase -> Bool
prop_mu_equivariant r ph =
    mu (act r ph) == adStar r (mu ph)
  --  ^ mu . Phi_R          ^ Ad*_R . mu
  -- True for a genuine SO(3) matrix (section V). FALSE for an orthogonal-but-
  -- IMPROPER one (det = -1) -- the pseudovector witness; see prop_pseudovector.
  -- The property quietly encodes "R must really be in SO(3)", the constraint a
  -- Haskell type cannot carry.

-- ---------------------------------------------------------------------------
-- V-b.  THE SAME SQUARE, BUNDLED AS AN INTERTWINER (Schur's shape)
-- ---------------------------------------------------------------------------
--
-- An NT between two BG -> Hask functors IS a G-intertwiner: a single arrow
-- commuting with BOTH actions. The law moment (phi g x) == coad g (moment x)
-- is the naturality square -- NOT a free theorem of the carrier; proven by the
-- section-V element-chase for the specific phi, coad. Functoriality of coad
-- forces the inverse-transpose:  coad g = transpose (ad (inverse g)); dropping
-- 'inverse' gives coad (g*h) = coad h . coad g (an ANTI-functor), and the
-- square stops commuting for non-abelian g (Problem 2 / Problem 7).

data Intertwiner g m gstar = Intertwiner
  { phi    :: g -> m -> m         -- F       : BG -> Hask  (covariant)
  , coad   :: g -> gstar -> gstar -- G_func  : BG -> Hask  (covariant; coad g = Ad*_g)
  , moment :: m -> gstar          -- the single component mu
  }

-- | The two endpoints (moment . phi g, coad g . moment); commutes iff equal.
intertwinerSquare :: Intertwiner g m gstar -> g -> m -> (gstar, gstar)
intertwinerSquare (Intertwiner ph co mo) g x = ( mo (ph g x), co g (mo x) )

-- | The moment map packaged as the intertwiner it is.
muIntertwiner :: Intertwiner Rot3 Phase Momentum
muIntertwiner = Intertwiner act adStar mu

-- ---------------------------------------------------------------------------
-- VI.  CONSERVATION IS A SEPARATE CONSEQUENCE (Noether's theorem)
-- ---------------------------------------------------------------------------
--
-- Equivariance says symmetry acts compatibly. It does NOT, by itself, say any
-- component of mu is conserved. CONSERVATION needs a G-INVARIANT Hamiltonian H:
--
--   infinitesimal equivariance:   {mu_xi, mu_eta} == mu_{[xi,eta]}      (*)
--   H invariant under the flow of xi  <=>  {H, mu_xi} == 0
--   therefore  d/dt (mu_xi) = {mu_xi, H} == 0  along H's flow.          (**)
--
-- (*) is the comoment being a Lie-algebra hom (Comoment); (**) is conservation.
-- Neither is a free theorem; both are bracket computations.

-- | The canonical Poisson bracket on T*R^3 via gradients (df/dx, df/dp):
--   {f,g} = df/dx . dg/dp - df/dp . dg/dx.
poisson :: (Vec3, Vec3)   -- ^ (df/dx, df/dp)
        -> (Vec3, Vec3)   -- ^ (dg/dx, dg/dp)
        -> Double
poisson (fx, fp) (gx, gp) = (fx `dot` gp) - (fp `dot` gx)

-- | A Hamiltonian + its gradient field + the G-INVARIANCE claim (a proof
--   obligation H . Phi_g == H, not enforced; the hypothesis Noether needs).
data Hamiltonian = Hamiltonian
  { hVal       :: Phase -> Double
  , hGrad      :: Phase -> (Vec3, Vec3)   -- (dH/dx, dH/dp)
  , hInvariant :: Bool                    -- obligation: H . Phi_R == H for R in SO(3)
  }

-- | Is the observable with gradient 'gradObs' conserved under H's flow at ph?
conserves :: Hamiltonian -> (Phase -> (Vec3, Vec3)) -> Phase -> Bool
conserves h gradObs ph = poisson (gradObs ph) (hGrad h ph) == 0

-- | Noether, finite shadow: IF H is G-invariant THEN L_z is conserved.
--   L_z = x1 p2 - x2 p1;  dL_z/dx = (p2,-p1,0);  dL_z/dp = (-x2,x1,0).
prop_noether :: Hamiltonian -> Phase -> Bool
prop_noether h ph@(Phase (Vec3 x1 x2 _) (Vec3 p1 p2 _)) =
    not (hInvariant h)            -- if H is NOT invariant, claim is vacuous
      || conserves h gradLz ph    -- if it IS invariant, L_z is conserved
  where
    gradLz _ = ( Vec3 p2 (-p1) 0, Vec3 (-x2) x1 0 )
-- DISCHARGE for H(x,p) = |p|^2/2m + V(|x|):  {L_z, H}
--   = (p2,-p1,0).(p1/m,p2/m,p3/m) - (-x2,x1,0).(V' x1/|x|, V' x2/|x|, ..)
--   = (p2 p1 - p1 p2)/m - V'/|x| (-x2 x1 + x1 x2) = 0.
-- Uses ONLY rotation invariance; drop it and the second term survives ->
-- conservation genuinely requires the SEPARATE invariance hypothesis.

-- ---------------------------------------------------------------------------
-- VII.  PSEUDOVECTOR:  Ad*_R = R  ONLY BECAUSE  det R = +1
-- ---------------------------------------------------------------------------
--
-- (O x) cross (O p) = (det O) * O (x cross p). On SO(3) det = +1 (never seen);
-- on the improper coset of O(3) the extra sign is the pseudovector sign. The
-- moment-map square holds on SO(3) and BREAKS on the improper coset unless L is
-- transported by the PSEUDO-action L |-> (det O) O L. A fact about the TARGET
-- functor G_func under the larger group O(3), not about mu.

-- | The honest SO(3) action on the L-slot: just R.
actSO3 :: Rot3 -> Vec3 -> Vec3
actSO3 = applyR

-- | The TRUE O(3) action on a pseudovector: multiply by the parity.
actO3 :: O3 -> Vec3 -> Vec3
actO3 (O3 parity r) v = scale parity (applyR r v)
  where scale s (Vec3 a b c) = Vec3 (s*a) (s*b) (s*c)

-- | (naiveAgrees, pseudoAgrees). On an improper O (parity = -1): (False, True).
prop_pseudovector :: O3 -> Phase -> (Bool, Bool)
prop_pseudovector (O3 parity r) (Phase x p) =
    ( naiveLHS == naiveRHS      -- naive vector law: expected FALSE when parity=-1
    , pseudoLHS == pseudoRHS )  -- pseudovector law: expected TRUE  always
  where
    ox = applyR r x ; op = applyR r p
    parityScale (Vec3 a b c) = Vec3 (parity*a) (parity*b) (parity*c)
    oxFull = parityScale ox ; opFull = parityScale op
    lTrans   = oxFull `cross` opFull
    naiveLHS = lTrans
    naiveRHS = parityScale (applyR r (x `cross` p))                 -- = O L
    pseudoLHS = lTrans
    pseudoRHS = parityScale (parityScale (applyR r (x `cross` p)))  -- = det O * O L
-- IDENTITY:  (parity R x) cross (parity R p) = parity^2 (R x cross R p)
--          = R(x cross p)  [parity^2 = 1, det R = +1].
--   pseudo wants  det O * O L = parity^2 R(xxp) = R(xxp): EQUAL.
--   naive  wants  R(xxp) == parity R(xxp), i.e. parity == 1: FALSE when -1.
--   That single inequality IS "L is a pseudovector".

-- ---------------------------------------------------------------------------
-- VIII.  ONE-WAY =>, NOT A NATURAL ISO: WHERE IT IS ISO, WHAT OBSTRUCTS IT
-- ---------------------------------------------------------------------------
--
-- mu : F => G_func is iso (an equivariant bijection) EXACTLY when M is a single
-- coadjoint orbit and Phi is transitive and free (Kostant-Souriau). It FAILS
-- whenever mu is not bijective:
--   * NOT INJECTIVE: x parallel to p gives L = x cross p = 0 for a whole family,
--     so mu^{-1}(0) is large. (Also scaling x by s and p by 1/s fixes L.)
--   * NOT SURJECTIVE onto a level: bounded |x|,|p| can't reach large L.
-- The analogue of "ev : V -> V** is iso only in finite dimension": same NT
-- everywhere, iso only on a sub(category) -- here a single free transitive orbit.

-- | Witness non-injectivity (hence non-iso): two DISTINCT phase points (x||p,
--   L=0) with the SAME momentum.
prop_mu_not_iso_witness :: Bool
prop_mu_not_iso_witness =
    ph1 /= ph2 && mu ph1 == mu ph2
  where
    ph1 = Phase (Vec3 1 0 0) (Vec3 2 0 0)   -- x || p  => L = 0
    ph2 = Phase (Vec3 0 1 0) (Vec3 0 3 0)   -- x || p  => L = 0, different point

-- ---------------------------------------------------------------------------
-- VIII-b.  THE PARAMETRICITY LEDGER, AS A TYPE
-- ---------------------------------------------------------------------------
--
-- A polymorphic transformation gives the NATURALITY SQUARE for free, but ONLY
-- the square -- no action/group law, no bracket {mu_xi,mu_eta}=mu_[xi,eta], no
-- uniqueness, no conservation. Those each need a separate proof.
naturalOnly :: forall s gstar. (s -> gstar) -> s -> gstar
naturalOnly f = f
-- The free theorem of  forall s. (s -> gstar) -> s -> gstar  is the naturality
-- square and nothing else. The REAL mu (Phase -> Momentum) is MONOMORPHIC, so
-- even this thin free theorem does not apply to it; mu's square is the honest
-- computation in section V.

-- ---------------------------------------------------------------------------
-- IX.  ADJACENT IDEAS, HONESTLY TYPED
-- ---------------------------------------------------------------------------

-- (a) EQUIVARIANCE = INTERTWINER (Schur's lemma rhyme).
--   An NT between two functors BG -> Vect IS a G-INTERTWINER
--   T . rho_1(g) == rho_2(g) . T. Schur: if both reps are irreducible, every
--   intertwiner is 0 or iso (over C, a scalar on a self-intertwiner) -- a STRONG
--   uniqueness that equivariance ALONE does not give; it needs irreducibility
--   (a SEPARATE hypothesis).
data Schur g v w = Schur
  { schurT      :: v -> w               -- the intertwiner / NT component
  , schurRho1   :: g -> v -> v          -- source representation rho_1
  , schurRho2   :: g -> w -> w          -- target representation rho_2
  }
-- LAW (obligation; the intertwiner square = naturality):
--   schurT . schurRho1 g  ==  schurRho2 g . schurT      for all g.

-- (b) COMOMENT MAP  g -> C^infty(M).
--   mu^* : g -> C^infty(M),  xi |-> (m |-> <mu(m),xi>). Equivariance upgrades to
--   a LIE-ALGEBRA HOMOMORPHISM  {mu^*(xi), mu^*(eta)} == mu^*([xi,eta]) (the
--   infinitesimal naturality (*) feeding Noether). A SEPARATE theorem (it can
--   fail by a cocycle sigma : g x g -> R, the non-equivariant moment map).
newtype Comoment g = Comoment { runComoment :: g -> Phase -> Double }
-- LAW (obligation): runComoment is R-linear in g and a Lie-algebra hom into
--   (C^infty(M), Poisson); a nonzero cocycle sigma measures the failure;
--   sigma = 0 iff the comoment is a strict hom (equivariant moment map).

-- (c) MARSDEN-WEINSTEIN REDUCTION  mu^{-1}(c) / G_c.
--   At a value c fixed by the coadjoint isotropy G_c, M_red = mu^{-1}(c) / G_c
--   is again symplectic, dim dropping by 2 * dim(G-orbit). The categorical
--   QUOTIENT/colimit shadow. We model only the set-level fibre quotient (the
--   symplectic structure is not representable here), to NAME the construction.
reducedSpace :: Eq c
             => (Phase -> c)             -- ^ mu followed by a chart g* -> c
             -> c                        -- ^ the level value c
             -> (Phase -> Phase -> Bool) -- ^ "same G_c-orbit" equivalence
             -> [Phase]                  -- ^ a sample of M to quotient
             -> [[Phase]]                -- ^ orbits in the fibre = points of M_red
reducedSpace muChart c sameOrbit sample =
    quotientBy sameOrbit [ m | m <- sample, muChart m == c ]
  where
    quotientBy _   []       = []
    quotientBy rel (x : xs) =
      let (here, rest) = span' (rel x) xs
      in  (x : here) : quotientBy rel rest
    span' p ys = (filter p ys, filter (not . p) ys)

-- (d) THE COMOMENT IS THE Cont/YONEDA SHADOW OF mu.
--   muCont :: Phase -> (g -> Double),  muCont m xi = <mu m, xi>, i.e. mu landed
--   in the CONTINUATION/double-dual encoding of g*:  Phase -> Cont Double g
--   restricted to LINEAR continuations (g -> Double) = g** ~ g* (the pairing IS
--   the Yoneda/representable embedding g* >-> (g -> R)). Two honest consequences:
--     * l |-> (xi |-> <l,xi>) : Id => ((-) -> R) -> R is ISO (g* ~ g**) only in
--       FINITE dimension -- the SAME finiteness obstruction as ev : V -> V**
--       (Lesson 0007). Infinite-dim g loses the iso.
--     * <Ad*_g l, xi> == <l, Ad_{g^{-1}} xi> forces the COADJOINT target; that
--       g^{-1} is the contravariance to watch. On the orthogonal group it is
--       undone (R^{-1}=R^T, so R^{-T}=R), which is why 'adStar' is the bare R.

-- ---------------------------------------------------------------------------
-- X.  WHAT PARAMETRICITY GIVES vs WHAT NEEDS A SEPARATE PROOF
-- ---------------------------------------------------------------------------
--
--   * mu :: Phase -> Momentum is MONOMORPHIC. No 'forall a' payload, so the
--     unconstrained "theorems-for-free" naturality machinery (reverse/traverse/
--     lenses) does NOT apply. Equivariance is the honest computation in V.
--
--   * The available polymorphism is over the GROUP/CARRIER, via 'GAction g a'.
--     A constrained combinator  forall g a. GAction g a => g -> a -> a  has a
--     free theorem quantified over GAction-RESPECTING (morally equivariant) maps
--     ONLY -- and even that is the IMPLICATION "IF act satisfies (A1)/(A2) THEN
--     equivariant", since a Haskell class cannot enforce the action laws. The
--     laws are discharged per instance, NOT by 'forall'.
--
--   * Parametricity does NOT give: that mu is x cross p (a modeling choice), the
--     det R = +1 fact (an SO(3) computation), CONSERVATION (needs invariant H +
--     bracket calc, VI), the Lie-algebra-hom comoment (IX-b, can fail by a
--     cocycle), SURJECTIVITY/INJECTIVITY (false in general, VIII), or Schur
--     uniqueness (needs irreducibility). Each is a separate discharge.
