{-# LANGUAGE MultiParamTypeClasses #-}  -- class GAction g a  (two parameters)
{-# LANGUAGE FlexibleInstances     #-}  -- instance GAction Rot3 Momentum (synonym head)
{-# LANGUAGE ScopedTypeVariables   #-}  -- forall on local proofs / clarity
{-# LANGUAGE InstanceSigs          #-}  -- 'act :: ...' written inside instances
{-# LANGUAGE DerivingStrategies    #-}  -- 'deriving stock' on the carriers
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
--       the categorical content and is what the 'forall'/constraint buys us
--       below, MODULO the action laws a Haskell class cannot enforce.
--
--   (2) CONSERVATION  ({H, mu_xi} = 0, so mu_xi is constant along the flow of
--       H). This is a SEPARATE consequence of H being G-INVARIANT. Equivariance
--       alone does NOT give conservation; you need an invariant Hamiltonian.
--       Modeled here by 'conserves' and 'prop_noether', proved by the bracket
--       computation, not by parametricity. This is Noether's theorem.
--
--   (3) PSEUDOVECTOR-NESS of angular momentum. L = x cross p transforms by
--       Ad*_R = R itself ONLY because det R = +1 (the group is SO(3), not
--       O(3)). Under an improper rotation (det = -1) the cross product picks up
--       an extra sign: L is a PSEUDOvector. Modeled by 'actSO3' vs 'actO3' and
--       witnessed by 'prop_pseudovector'. This is a property of the
--       REPRESENTATION (the target functor G_func), not of mu.
--
-- It is a natural transformation (one-way =>), NOT a natural iso in general:
-- mu is iso exactly when M is a single coadjoint orbit and Phi is transitive
-- and free (Kostant-Souriau); a non-injective momentum (e.g. mu collapsing a
-- big M onto one orbit) or a non-surjective one obstructs the inverse. Witness:
-- 'prop_mu_not_iso_witness'.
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
    -- * Conservation is SEPARATE: Noether via an invariant Hamiltonian
  , Hamiltonian (..)
  , poisson, conserves, prop_noether
    -- * Pseudovector: Ad*_R = R only because det R = +1
  , actSO3, actO3, prop_pseudovector
    -- * Where it is iso, and what obstructs it
  , prop_mu_not_iso_witness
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
--
-- TARGET CATEGORY  = Set (we model carriers as Haskell types). A functor
--     BG -> Set is precisely a SET WITH A G-ACTION; a functor BG -> Vect is a
--     REPRESENTATION. So both F (phase space) and G_func (g*) are objects of
--     the functor category [BG, Set], and mu is an arrow there.
--
-- We model "a carrier a equipped with a G-action of the group encoded by grp"
-- as a class. As with every underlying-set model in the course, the class
-- CANNOT certify the action LAWS; those are proof obligations per instance.

-- | A left action of the group 'g' on the carrier 'a'. One method: act a single
--   group element. The whole functor F : BG -> Set is this 'act' (the object *
--   maps to 'a'; the morphism g maps to 'act g :: a -> a').
class GAction g a where
  act :: g -> a -> a

-- LAWS each GAction instance must satisfy (NOT enforced by the kernel; the
-- FUNCTORIALITY of F : BG -> Set):
--   (A1) act e          == id                      -- functor preserves id
--   (A2) act (g <> h)   == act g . act h           -- functor preserves comp
-- These two ARE "F is a functor". Equivariance (section III) is then naturality
-- between two such functors. Without (A1)/(A2) the word "natural" is empty, so
-- they are discharged per instance below by element-chase.

-- | Phi is just the action of F; a synonym to name the symplectomorphism
--   Phi_g : M -> M categorically (the image of the morphism g under F).
type Phi g a = g -> a -> a

-- ---------------------------------------------------------------------------
-- II.  CONCRETE GROUPS, ALGEBRAS, CARRIERS
-- ---------------------------------------------------------------------------

-- | A 3-vector (position or momentum lives here). Eq is up to a tolerance-free
--   exact rational-free Double compare; for the runnable examples we use small
--   integers stored as Double so equality is exact.
data Vec3 = Vec3 !Double !Double !Double deriving stock (Eq, Show)

-- | An element of g* = so(3)*. Abstractly a covector; via the so(3) ~ R^3
--   identification it is ALSO a 3-tuple, but we keep it a distinct type to make
--   the dualization visible and to stop us confusing M-vectors with momenta.
newtype CoVec3 = CoVec3 Vec3 deriving stock (Eq, Show)

dual :: Vec3 -> CoVec3
dual = CoVec3

undual :: CoVec3 -> Vec3
undual (CoVec3 v) = v

dot :: Vec3 -> Vec3 -> Double
dot (Vec3 a b c) (Vec3 x y z) = a*x + b*y + c*z

-- | The cross product. KEY FACT used twice below: for R in SO(3),
--      R u  cross  R v  ==  R (u cross v)            (det R = +1),
--   whereas for an IMPROPER R (det R = -1),
--      R u  cross  R v  == -R (u cross v).
--   That sign is the entire pseudovector story.
cross :: Vec3 -> Vec3 -> Vec3
cross (Vec3 a1 a2 a3) (Vec3 b1 b2 b3) =
  Vec3 (a2*b3 - a3*b2) (a3*b1 - a1*b3) (a1*b2 - a2*b1)

-- | SO(3) as a 3x3 matrix with the standing obligation  R^T R = I and
--   det R = +1. We carry rows. For the runnable examples we use the four
--   quarter-turn-friendly generators, which are exact in Double.
newtype Rot3 = Rot3 [[Double]] deriving stock (Eq, Show)

-- | O(3): a proper-or-improper orthogonal map. We model it as a sign times a
--   rotation,  O = (parity) * R, parity in {+1, -1}. parity = det.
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
-- This is the COVARIANT functor F : BG -> Set sending * to M and the morphism R
-- to the symplectomorphism Phi_R.

data Phase = Phase { posn :: !Vec3, momn :: !Vec3 } deriving stock (Eq, Show)

-- F's action of an SO(3) element (the image F(R) of the morphism R).
instance GAction Rot3 Phase where
  act :: Rot3 -> Phase -> Phase
  act r (Phase x p) = Phase (applyR r x) (applyR r p)
  -- LAW DISCHARGE:
  --   (A1) act idR (Phase x p) = Phase (I x) (I p) = Phase x p = id.        OK
  --   (A2) act (mulR r s) = applyR (rs) on both slots = applyR r . applyR s
  --        on both slots = act r . act s, since applyR is a matrix action.  OK

-- G_func (the coadjoint orbit space).  The carrier is g* = so(3)* ~ R^3, and
-- the action is the COADJOINT action Ad*_R. For so(3) the adjoint action of R
-- on g ~ R^3 is again R (so(3) is its own standard rep), and the coadjoint
-- action is the inverse-transpose; for an ORTHOGONAL R, R^{-T} = R. Hence:
--      Ad*_R (l) = R l       on g* = so(3)*.
-- The contravariant turn (dual rep => inverse-transpose) is REAL but, for the
-- orthogonal group, undone by R^{-T} = R. We keep CoVec3 distinct to mark it.

type Momentum = CoVec3

-- | The coadjoint action Ad*_R on g* = so(3)*. For SO(3): R^{-T} = R, so it is
--   just R applied through the dual identification.
adStar :: Rot3 -> Momentum -> Momentum
adStar r (CoVec3 l) = CoVec3 (applyR r l)

instance GAction Rot3 Momentum where
  act :: Rot3 -> Momentum -> Momentum
  act = adStar
  -- LAW DISCHARGE: identical to Phase, since adStar r = (applyR r) through the
  -- dual newtype, and applyR is a matrix action:
  --   (A1) adStar idR = id.                                                 OK
  --   (A2) adStar (mulR r s) = adStar r . adStar s.                         OK

-- ---------------------------------------------------------------------------
-- IV.  THE NATURAL TRANSFORMATION  mu : F => G_func
-- ---------------------------------------------------------------------------
--
-- BG has ONE object *, so the natural transformation mu has exactly ONE
-- component
--      mu_* : M -> g*,      mu_* = mu  below.
-- The component is angular momentum  L = x cross p  (read into g* via 'dual').
-- The "family of components" of an ordinary NT collapses, for BG, to this
-- single map -- but the ONE naturality square it must satisfy still ranges over
-- EVERY morphism g in G. That is the whole subtlety of delooping: few objects,
-- many morphisms.

-- | mu_* : M -> g*,  (x,p) |-> dual (x cross p). Angular momentum.
mu :: Phase -> Momentum
mu (Phase x p) = dual (x `cross` p)

-- ---------------------------------------------------------------------------
-- V.  NATURALITY  =  EQUIVARIANCE (the commented equation, then QuickCheck)
-- ---------------------------------------------------------------------------
--
-- The naturality square for the morphism R (BG has one object, so source =
-- target = *):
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
-- THE EQUATION (commented), then the QuickCheck property:
--
--      mu (Phi_R (x,p))  ==  Ad*_R (mu (x,p))         for every R in SO(3).
--
-- PROOF (the discharge; one line, and it is WHERE det R = +1 enters):
--   mu (Phi_R (x,p)) = mu (R x, R p)
--                    = dual ((R x) cross (R p))
--                    = dual (R (x cross p))        -- cross-product identity,
--                                                  --   VALID because det R = +1
--                    = Ad*_R (dual (x cross p))    -- def of Ad*_R = applyR R
--                    = Ad*_R (mu (x,p)).
-- So naturality is LITERALLY the equivariance of the cross product under proper
-- rotations. The single algebraic fact  R u x R v = R (u x v)  (det R = +1) IS
-- the naturality square. This is NOT delivered by parametricity (mu's type is
-- monomorphic Phase -> Momentum); it is an honest computation in the rep.

-- | A bundled equivariant context: a group element together with the two
--   actions it induces and the natural transformation's component. We bundle so
--   the QuickCheck property can range over group elements explicitly -- the BG
--   analogue of ranging over homs in the Frobenius module. Whoever constructs an
--   'Equivariant' owes the action laws (A1)/(A2) on eqSource and eqTarget.
data Equivariant g a b = Equivariant
  { eqGroup   :: g
  , eqSource  :: g -> a -> a     -- F(g)   = Phi_g
  , eqTarget  :: g -> b -> b     -- G(g)   = Ad*_g
  , eqNat     :: a -> b          -- the natural transformation's component, mu
  }

-- | The two endpoints of the naturality square at a point @x@ of the source.
--   Both have type @b@. The square commutes iff they are equal:
--     fst = nt . F(g)   (down-then-across, "act then mu")
--     snd = G(g) . nt   (across-then-down, "mu then act")
equivarianceSquare :: Equivariant g a b -> a -> (b, b)
equivarianceSquare (Equivariant g src tgt nt) x =
    ( nt (src g x)        -- nt . Phi_g
    , tgt g (nt x) )      -- Ad*_g . nt
-- This is a total, usable function: the entire data of one naturality square,
-- packaged so a property test can assert 'uncurry (==)' over many g and x. The
-- monomorphic mu-specific check is 'prop_mu_equivariant'; this generic form is
-- what you would 'quickCheck' once Arbitrary instances exist for g, a.

-- | QuickCheck property: the equivariance square commutes for the supplied
--   rotation and phase point. (Signature is QuickCheck-shaped; import
--   Test.QuickCheck and supply Arbitrary Rot3 / Arbitrary Phase to run. 'Eq'
--   on Momentum is unavoidable to assert '=='.)
prop_mu_equivariant :: Rot3 -> Phase -> Bool
prop_mu_equivariant r ph =
    mu (act r ph) == adStar r (mu ph)
  --  ^ mu . Phi_R          ^ Ad*_R . mu
  -- For a genuine SO(3) matrix this is True by the section-V computation. For a
  -- matrix that is orthogonal but IMPROPER (det = -1) it is FALSE -- which is
  -- the pseudovector witness; see 'prop_pseudovector'. So the property quietly
  -- encodes "R must really be in SO(3)", the constraint a Haskell type cannot
  -- carry.

-- ---------------------------------------------------------------------------
-- VI.  CONSERVATION IS A SEPARATE CONSEQUENCE (Noether's theorem)
-- ---------------------------------------------------------------------------
--
-- Equivariance of mu says symmetry acts compatibly. It does NOT, by itself, say
-- any component of mu is conserved. CONSERVATION needs a Hamiltonian H that is
-- G-INVARIANT. Then Noether:
--
--   infinitesimal equivariance:   {mu_xi, mu_eta} == mu_{[xi,eta]}      (*)
--   H invariant under the flow of xi  <=>  {H, mu_xi} == 0
--   therefore  d/dt (mu_xi) = {mu_xi, H} == 0  along H's flow.          (**)
--
-- (*) is the comoment map being a Lie-algebra homomorphism g -> (C^infty(M),{,})
-- (see 'Comoment'); (**) is conservation. Neither is a free theorem; both are
-- bracket computations. We model the FINITE-DIMENSIONAL shadow on M = T*R^3 with
-- the canonical bracket and check {H, L_z} = 0 for a rotation-invariant H.

-- | The canonical Poisson bracket of two observables on T*R^3, supplied as
--   their gradients (dH/dx, dH/dp). {f,g} = df/dx . dg/dp - df/dp . dg/dx.
--   We pass gradients directly to avoid symbolic differentiation.
poisson :: (Vec3, Vec3)   -- ^ (df/dx, df/dp)
        -> (Vec3, Vec3)   -- ^ (dg/dx, dg/dp)
        -> Double
poisson (fx, fp) (gx, gp) = (fx `dot` gp) - (fp `dot` gx)

-- | A Hamiltonian bundled with its gradient field, plus the claim of
--   G-invariance. 'hInvariant' is a PROOF OBLIGATION (H . Phi_g == H), not
--   enforced; it is the hypothesis Noether needs.
data Hamiltonian = Hamiltonian
  { hVal       :: Phase -> Double
  , hGrad      :: Phase -> (Vec3, Vec3)   -- (dH/dx, dH/dp)
  , hInvariant :: Bool                    -- obligation: H . Phi_R == H for R in SO(3)
  }

-- | 'conserves H gradL ph' = is the observable with gradient 'gradL' conserved
--   under H's flow at the point ph? i.e. is {observable, H} == 0 there?
conserves :: Hamiltonian -> (Phase -> (Vec3, Vec3)) -> Phase -> Bool
conserves h gradObs ph = poisson (gradObs ph) (hGrad h ph) == 0

-- | Noether, finite shadow: IF H is G-invariant THEN each component of the
--   momentum map is conserved. We check the z-component L_z = x1 p2 - x2 p1,
--   whose gradient is (dL/dx, dL/dp) = ((p2,-p1,0),(-x2,x1,0)) wait -- compute:
--      L_z = x1 p2 - x2 p1
--      dL_z/dx = ( p2, -p1, 0 )      ... d/dx1 = p2, d/dx2 = -p1
--      dL_z/dp = ( -x2, x1, 0 )      ... d/dp1 = -x2, d/dp2 = x1
prop_noether :: Hamiltonian -> Phase -> Bool
prop_noether h ph@(Phase (Vec3 x1 x2 _) (Vec3 p1 p2 _)) =
    not (hInvariant h)            -- if H is NOT invariant, claim is vacuous
      || conserves h gradLz ph    -- if it IS invariant, L_z is conserved
  where
    gradLz _ = ( Vec3 p2 (-p1) 0, Vec3 (-x2) x1 0 )
-- DISCHARGE for the standard rotation-invariant H(x,p) = |p|^2/2m + V(|x|):
--   hGrad = (V'(|x|) x/|x|, p/m); then
--   {L_z, H} = dL_z/dx . dH/dp - dL_z/dp . dH/dx
--            = (p2,-p1,0).(p1/m,p2/m,p3/m) - (-x2,x1,0).(V' x1/|x|,V' x2/|x|,..)
--            = (p2 p1 - p1 p2)/m - V'/|x| (-x2 x1 + x1 x2)
--            = 0 - 0 = 0.                                                    OK
-- The cancellation uses ONLY that H depends on x through |x| and on p through
-- |p| -- i.e. rotation invariance. Drop invariance and the second term survives:
-- conservation genuinely requires the SEPARATE invariance hypothesis. QED shadow.

-- ---------------------------------------------------------------------------
-- VII.  PSEUDOVECTOR:  Ad*_R = R  ONLY BECAUSE  det R = +1
-- ---------------------------------------------------------------------------
--
-- Under a PROPER rotation, L = x cross p transforms as a vector: L |-> R L.
-- Under an IMPROPER orthogonal map O = (det O) R with det O = -1 (a reflection
-- or inversion), the cross product flips:
--      (O x) cross (O p) = (det O) * O (x cross p) = - O (x cross p).
-- So L picks up the extra sign det O: it is a PSEUDOvector. This is a fact about
-- the TARGET functor G_func's action under the LARGER group O(3); SO(3) never
-- sees it because there det = +1 always. The moment-map naturality square holds
-- on SO(3) and BREAKS on the improper coset of O(3) unless you transport L by
-- the PSEUDO-action  L |-> (det O) O L.

-- | The honest SO(3) action on the angular-momentum slot: just R.
actSO3 :: Rot3 -> Vec3 -> Vec3
actSO3 = applyR

-- | The TRUE O(3) action on a pseudovector: multiply by the parity. With this
--   action equivariance is restored on all of O(3); with the naive 'applyR'
--   alone it fails on the improper coset.
actO3 :: O3 -> Vec3 -> Vec3
actO3 (O3 parity r) v = scale parity (applyR r v)
  where scale s (Vec3 a b c) = Vec3 (s*a) (s*b) (s*c)

-- | Witness the pseudovector sign. For an improper O (parity = -1):
--      mu transported by the NAIVE vector action (applyR only) does NOT
--      commute, whereas mu transported by the PSEUDO action (actO3) does.
--   Returns (naiveAgrees, pseudoAgrees) = (False, True) on an improper O.
prop_pseudovector :: O3 -> Phase -> (Bool, Bool)
prop_pseudovector (O3 parity r) (Phase x p) =
    ( naiveLHS == naiveRHS      -- naive vector law: expected FALSE when parity=-1
    , pseudoLHS == pseudoRHS )  -- pseudovector law: expected TRUE  always
  where
    ox = applyR r x ; op = applyR r p     -- O acts on x,p by the full matrix
    parityScale (Vec3 a b c) = Vec3 (parity*a) (parity*b) (parity*c)
    oxFull = parityScale ox ; opFull = parityScale op
    -- transformed L computed directly from transformed inputs:
    lTrans   = oxFull `cross` opFull
    -- naive: claim L |-> O L (as if a true vector)
    naiveLHS = lTrans
    naiveRHS = parityScale (applyR r (x `cross` p))     -- = O L
    -- pseudo: claim L |-> (det O) O L
    pseudoLHS = lTrans
    pseudoRHS = let Vec3 a b c = parityScale (applyR r (x `cross` p))
                in Vec3 (parity*a) (parity*b) (parity*c) -- = det O * O L
-- IDENTITY USED:  (O x) cross (O p) = det(O) * O (x cross p). With O = parity*R
-- and det O = parity*det R = parity (det R = +1):
--   (parity R x) cross (parity R p) = parity^2 (R x cross R p)
--                                   = (R x cross R p)        (parity^2 = 1)
--                                   = R (x cross p)          (det R = +1).
--   meanwhile  det O * O (x cross p) = parity * parity * R(x cross p)
--                                    = R (x cross p).  Equal -> pseudo law OK.
--   The naive law wants  R(x cross p) == parity * R(x cross p), i.e. parity==1.
--   FALSE when parity = -1.  That single inequality is "L is a pseudovector".

-- ---------------------------------------------------------------------------
-- VIII.  ONE-WAY =>, NOT A NATURAL ISO: WHERE IT IS ISO, WHAT OBSTRUCTS IT
-- ---------------------------------------------------------------------------
--
-- mu : F => G_func is a natural transformation, not a natural iso in general.
-- It is iso (an equivariant bijection) EXACTLY when M is a single coadjoint
-- orbit and Phi is transitive and free -- the Kostant-Souriau picture where the
-- orbit IS the phase space. It FAILS to be iso whenever mu is not bijective:
--   * NOT INJECTIVE: radial motion (x parallel to p) gives L = x cross p = 0 for
--     a whole family of distinct phase points, so mu^{-1}(0) is large and mu is
--     far from injective. (More: scaling x by s and p by 1/s fixes L too.)
--   * NOT SURJECTIVE onto a chosen level: fix M with bounded |x|,|p|; large L
--     are unreachable.
-- This is the analogue of "ev : V -> V** is a natural iso only on
-- finite-dimensional V": same natural transformation everywhere, iso only on a
-- sub(category) -- here, on a single free transitive orbit.

-- | Witness non-injectivity (hence non-iso): two DISTINCT phase points with the
--   SAME momentum. x parallel to p forces L = 0; pick two different such points.
prop_mu_not_iso_witness :: Bool
prop_mu_not_iso_witness =
    ph1 /= ph2 && mu ph1 == mu ph2
  where
    ph1 = Phase (Vec3 1 0 0) (Vec3 2 0 0)   -- x || p  => L = 0
    ph2 = Phase (Vec3 0 1 0) (Vec3 0 3 0)   -- x || p  => L = 0, different point

-- ---------------------------------------------------------------------------
-- IX.  ADJACENT IDEAS, HONESTLY TYPED
-- ---------------------------------------------------------------------------

-- (a) EQUIVARIANCE = INTERTWINER (Schur's lemma rhyme).
--   In representation theory a natural transformation between two functors
--   BG -> Vect IS a G-INTERTWINER:  T . rho_1(g) == rho_2(g) . T. mu is the
--   nonlinear (Set-level) cousin; restricted to the linearization it is an
--   intertwiner. Schur: if both reps are irreducible, every intertwiner is 0 or
--   iso (and over C, a scalar on a self-intertwiner). This is the rep-theoretic
--   reason a momentum map onto an irreducible coadjoint orbit is either trivial
--   or essentially unique up to scale -- a STRONG uniqueness that equivariance
--   ALONE does not give; it needs irreducibility (a separate hypothesis).
data Schur g v w = Schur
  { schurT      :: v -> w               -- the intertwiner / NT component
  , schurRho1   :: g -> v -> v          -- source representation rho_1
  , schurRho2   :: g -> w -> w          -- target representation rho_2
  }
-- LAW (obligation; the intertwiner square = naturality):
--   schurT . schurRho1 g  ==  schurRho2 g . schurT      for all g.

-- (b) COMOMENT MAP  g -> C^infty(M).
--   Dual to mu is the COMOMENT  mu^* : g -> C^infty(M),  xi |-> (m |-> <mu(m),xi>).
--   Equivariance of mu upgrades to: mu^* is a LIE-ALGEBRA HOMOMORPHISM,
--      {mu^*(xi), mu^*(eta)} == mu^*([xi,eta]),
--   which is the infinitesimal naturality (*) feeding Noether. This is a SEPARATE
--   theorem (it can fail by a cocycle sigma : g x g -> R -- a non-equivariant
--   moment map -- whose vanishing is the obstruction; see the LAW note). Typed:
newtype Comoment g = Comoment { runComoment :: g -> Phase -> Double }
-- LAW (obligation): runComoment is R-linear in g and a Lie-algebra hom into
--   (C^infty(M), Poisson). A nonzero cocycle sigma : g x g -> R measures its
--   failure; sigma = 0 iff the comoment is a strict hom (equivariant moment map).

-- (c) MARSDEN-WEINSTEIN REDUCTION  mu^{-1}(c) / G_c.
--   At a value c in g* fixed by the coadjoint isotropy G_c, the reduced phase
--   space is  M_red = mu^{-1}(c) / G_c, again symplectic, with dim dropping by
--   2 * dim(G-orbit). This is the categorical QUOTIENT/colimit shadow of the
--   moment map: symmetry is "used up" to shrink the system. We model only the
--   set-level fibre quotient (the symplectic structure is not representable
--   here), to NAME the construction, not to certify its symplecticity.
reducedSpace :: Eq c
             => (Phase -> c)          -- ^ mu followed by a chart g* -> c
             -> c                     -- ^ the level value c
             -> (Phase -> Phase -> Bool) -- ^ "same G_c-orbit" equivalence
             -> [Phase]               -- ^ a sample of M to quotient
             -> [[Phase]]             -- ^ orbits in the fibre = points of M_red
reducedSpace muChart c sameOrbit sample =
    quotientBy sameOrbit [ m | m <- sample, muChart m == c ]
  where
    -- group the level set into G_c-orbits (the quotient's points)
    quotientBy _   []       = []
    quotientBy rel (x : xs) =
      let (here, rest) = span' (rel x) xs
      in  (x : here) : quotientBy rel rest
    span' p ys = (filter p ys, filter (not . p) ys)

-- (d) THE COMOMENT IS THE Cont/YONEDA SHADOW OF mu.
--   The comoment  mu^* : g -> (Phase -> Double)  pairs a Lie-algebra direction
--   xi against the momentum:  mu^*(xi)(m) = <mu(m), xi>. Read with the arguments
--   flipped, this is a map
--        muCont :: Phase -> (g -> Double)
--        muCont m xi = <mu m, xi>
--   i.e. mu landed in the CONTINUATION/double-dual encoding of g*:
--        Phase -> Cont Double g     where  Cont r a = (a -> r) -> r
--   specialized to the LINEAR continuations  (g -> Double), which is exactly the
--   algebraic double dual g** ~ g* (the pairing IS the Yoneda/representable
--   embedding  g* >-> (g -> R)). Two honest consequences, each needing its own
--   discharge -- never claimed "for free":
--     * The map  l |-> (xi |-> <l,xi>)  from g* into (g -> R) is a natural
--       transformation  Id => ((-) -> R) -> R  in the Yoneda sense; it is ISO
--       (g* ~ g**) only in FINITE dimension -- the SAME finiteness obstruction
--       as ev : V -> V** in the double-dual room. Infinite-dim g loses the iso.
--     * Equivariance of mu transports through the pairing to give
--          <Ad*_g l, xi> == <l, Ad_{g^{-1}} xi>           (the defining adjoint)
--       which is precisely why the target action had to be the COADJOINT (dual)
--       action: the contravariant turn 'g -> Double' demands g^{-1} on the other
--       side. That g^{-1} is the contravariance the essay told us to watch for;
--       on the orthogonal group it is undone (R^{-1}=R^T, and through the pairing
--       R^{-T}=R), which is why 'adStar' could be the bare matrix R above.
--   So 'Cont Double' / the Yoneda embedding is the right FP frame for the COdual
--   side of a moment map; the cocycle in (b) is exactly the failure of muCont to
--   be a strict pairing-hom.

-- ---------------------------------------------------------------------------
-- X.  WHAT PARAMETRICITY GIVES vs WHAT NEEDS A SEPARATE PROOF
-- ---------------------------------------------------------------------------
--
--   * mu :: Phase -> Momentum is MONOMORPHIC. There is NO 'forall a' over a
--     payload, so the unconstrained "theorems-for-free" naturality machinery
--     (reverse/traverse/lenses) does NOT apply here. Equivariance is an honest
--     algebraic computation (section V), not a free theorem. Do not over-claim.
--
--   * The polymorphism that IS available is over the GROUP/CARRIER, encoded by
--     the class 'GAction g a'. A constrained-polymorphic combinator
--          forall g a. GAction g a => g -> a -> a
--     has a free theorem quantified over GAction-RESPECTING maps only -- morally
--     over equivariant maps (intertwiners). But a Haskell class cannot enforce
--     the action laws (A1)/(A2), so the honest statement is: IF 'act' satisfies
--     (A1)/(A2) (a real G-action) THEN such a combinator is automatically
--     equivariant. That implication is the constrained free theorem; the laws
--     themselves are discharged per instance, NOT by 'forall'.
--
--   * Parametricity does NOT give: that mu specifically is x cross p (a modeling
--     choice), the det R = +1 fact that makes the equivariance square commute
--     (an SO(3) computation), CONSERVATION (needs an invariant H + the bracket
--     calc, section VI), the Lie-algebra-hom comoment property (section IX-b,
--     can fail by a cocycle), SURJECTIVITY/INJECTIVITY (false in general,
--     section VIII), or Schur uniqueness (needs irreducibility). Each is a
--     separate discharge, mostly by computation or by induction on the group
--     word, never by the type alone.
--
--   * Where it IS a natural ISO (single free transitive coadjoint orbit) is a
--     property of the chosen F, not of the arrow's type; the type Phase ->
--     Momentum is the same whether or not mu happens to be bijective.
