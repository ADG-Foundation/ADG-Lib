%------------------------------------------------------------------------------
% File     : imo_2017_p4_faithful.p (original name: IMO 2017, Problem 4) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2017, Problem 4, official statement
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : Let R and S be different points on a circle $\Omega$ such that RS is not a diameter. Let $\ell$
%            be the tangent line to $\Omega$ at R. Point T is such that S is the midpoint of the line segment
%            RT. Point J is chosen on the shorter arc RS of $\Omega$ so that the circumcircle $\Gamma$ of
%            triangle JST intersects $\ell$ at two distinct points. Let A be the common point of $\Gamma$ and
%            $\ell$ that is closer to R. Line AJ meets $\Omega$ again at K. Prove that the line KT is tangent
%            to $\Gamma$.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2017, Problem 4, official statement
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo, default strategy), 100 s, one core: 7.3 s; complete proof 745 steps,
%            condensed 80; Rocq 9.3.0 accepts both Larus exports (2026-12-12).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.1 s / 4.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Predicates used         : not_collinear, congruent, midpoint, sameOrientation, not_equal, circumcenter, perpendicular, between, collinear
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: $\Omega$ is given by its centre O, $\Gamma$ by its centre O1.
%          : Note: J on the shorter arc RS: J and O on opposite sides of RS.
%          : Note: A and A2 are the two common points of $\Gamma$ and $\ell$; A is the closer to R: R, A, A2
%            in this order (both lie on the same side of R, since RA $\cdot$ RA2 = RS $\cdot$ RT > 0).
%          : Moved: 2026-12-12 from Unknown/IMO_faithful to Theorems/IMO_faithful: the whole problem is
%            proved (see the Proved line).
%          : Note: The not_equal premises O != R, R != A, R != A2, K != T, T != O1 (lines of the encoding, added
%            2026-12-19) are derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2017_p4_faithful,conjecture,
    ! [O,R,S,T,J,O1,A,A2,K] :
      ( ( not_collinear(R,S,O)
        & congruent(O,S,O,R)
        & midpoint(S,R,T)
        & congruent(O,J,O,R)
        & sameOrientation(R,S,J,S,R,O)
        & not_equal(J,R)
        & not_equal(J,S)
        & circumcenter(O1,J,S,T)
        & perpendicular(O,R,R,A)
        & congruent(O1,A,O1,J)
        & perpendicular(O,R,R,A2)
        & congruent(O1,A2,O1,J)
        & between(R,A,A2)
        & not_equal(A,J)
        & collinear(K,A,J)
        & congruent(O,K,O,R)
        & not_equal(K,J)
        & not_equal(O,R)
        & not_equal(R,A)
        & not_equal(R,A2)
        & not_equal(K,T)
        & not_equal(T,O1) )
     => ( perpendicular(K,T,T,O1) ) ) ).
