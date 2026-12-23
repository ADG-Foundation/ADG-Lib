%------------------------------------------------------------------------------
% File     : imo_2015_p3_faithful.p (original name: IMO 2015, Problem 3) : TPTP-ADGlib (2026-11-28).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2015, Problem 3, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Let ABC be an acute triangle with AB > AC. Let $\Gamma$ be its circumcircle, H its orthocenter,
%            and F the foot of the altitude from A. Let M be the midpoint of BC. Let Q be the point on
%            $\Gamma$ such that $\angle HQA = 90^\circ$, and let K be the point on $\Gamma$ such that $\angle
%            HKQ = 90^\circ$. Assume that the points A, B, C, K and Q are all different, and lie on $\Gamma$
%            in this order. Prove that the circumcircles of triangles KQH and FKM are tangent to each other.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2015, Problem 3, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :   11
%            Predicates used         : not_collinear, circumcenter, perpendicular, foot, midpoint, congruent, sameOrientation, not_equal, collinear
%
% Comments : Formalized by hand from the official statement, 2026-11-28; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: $\Gamma$ is given by its centre O.
%          : Note: 'Acute' and 'AB > AC' are not stated (no predicates).
%          : Note: 'A, B, C, K, Q in this order on $\Gamma$': ABC, ACK and AKQ have the same orientation.
%          : Note: Tangency at K, the common point: K lies on the line of the centres O1, O2.
%          : Note: The not_equal premises B != C, A != C (lines of the encoding, added 2026-12-19) are derived:
%            Larus/geo proves each from the official premises.
%          : Note: H != Q and H != K are presupposed by the angles HQA and HKQ of the statement.
%          : Note: H != A and H != B follow from 'acute' (not stated): the orthocentre of an acute triangle is not
%            a vertex.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2015_p3_faithful,conjecture,
    ! [A,B,C,O,H,F,M,Q,K,O1,O2] :
      ( ( not_collinear(A,B,C)
        & circumcenter(O,A,B,C)
        & perpendicular(H,A,B,C)
        & perpendicular(H,B,A,C)
        & foot(F,A,B,C)
        & midpoint(M,B,C)
        & congruent(O,Q,O,A)
        & perpendicular(H,Q,Q,A)
        & congruent(O,K,O,A)
        & perpendicular(H,K,K,Q)
        & sameOrientation(A,B,C,A,C,K)
        & sameOrientation(A,B,C,A,K,Q)
        & not_equal(A,K)
        & not_equal(A,Q)
        & not_equal(B,K)
        & not_equal(B,Q)
        & not_equal(C,K)
        & not_equal(C,Q)
        & not_equal(K,Q)
        & circumcenter(O1,K,Q,H)
        & circumcenter(O2,F,K,M)
        & not_equal(H,A)
        & not_equal(B,C)
        & not_equal(H,B)
        & not_equal(A,C)
        & not_equal(H,Q)
        & not_equal(H,K) )
     => ( collinear(K,O1,O2) ) ) ).
