%------------------------------------------------------------------------------
% File     : imo_2013_p4_faithful.p (original name: IMO 2013, Problem 4) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2013, Problem 4, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Let ABC be an acute-angled triangle with orthocentre H, and let W be a point on the side BC,
%            lying strictly between B and C. The points M and N are the feet of the altitudes from B and C,
%            respectively. Denote by $\omega_1$ the circumcircle of BWN, and let X be the point on $\omega_1$
%            such that WX is a diameter of $\omega_1$. Analogously, denote by $\omega_2$ the circumcircle of
%            triangle CWM, and let Y be the point on $\omega_2$ such that WY is a diameter of $\omega_2$.
%            Prove that the points X, Y and H are collinear.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2013, Problem 4, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :   11
%            Predicates used         : not_collinear, perpendicular, between, foot, circumcenter, midpoint, collinear,
%                                      not_equal
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: 'Acute' is not stated (no predicate).
%          : Note: The circles are given by their centres O1, O2.
%          : Note: The not_equal premises B != C, A != C, A != B (lines of the encoding, added 2026-12-19) are
%            derived: Larus/geo proves each from the official premises.
%          : Note: H != A, H != B and H != C follow from 'acute' (not stated): the orthocentre of an acute triangle
%            is not a vertex. H != C added 2026-12-21: without it the conjecture was false for a right angle at C,
%            where H = M = C and the circle CWM is not determined.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2013_p4_faithful,conjecture,
    ! [A,B,C,H,W,M,N,O1,O2,X,Y] :
      ( ( not_collinear(A,B,C)
        & perpendicular(H,A,B,C)
        & perpendicular(H,B,A,C)
        & between(B,W,C)
        & foot(M,B,A,C)
        & foot(N,C,A,B)
        & circumcenter(O1,B,W,N)
        & midpoint(O1,W,X)
        & circumcenter(O2,C,W,M)
        & midpoint(O2,W,Y)
        & not_equal(H,A)
        & not_equal(B,C)
        & not_equal(H,B)
        & not_equal(H,C)
        & not_equal(A,C)
        & not_equal(A,B) )
     => ( collinear(X,Y,H) ) ) ).
