%------------------------------------------------------------------------------
% File     : imo_2011_p6_weakened.p (original name: IMO 2011, Problem 6) : TPTP-ADGlib (2026-11-28).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2011, Problem 6, official statement
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : Let ABC be an acute triangle with circumcircle $\Gamma$. Let $\ell$ be a tangent line to
%            $\Gamma$, and let $\ell_a$, $\ell_b$ and $\ell_c$ be the lines obtained by reflecting $\ell$ in
%            the lines BC, CA and AB, respectively. Show that the circumcircle of the triangle determined by
%            the lines $\ell_a$, $\ell_b$ and $\ell_c$ is tangent to the circle $\Gamma$.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2011, Problem 6, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :   23
%            Predicates used         : not_collinear, circumcenter, congruent, perpendicular, not_equal, foot, midpoint, collinear
%
% Comments : Formalized by hand from the official statement, 2026-11-28; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: $\Gamma$ is given by its centre O; $\ell$ is the line PT tangent at P; the reflection of a
%            point in a line is given by the foot and the midpoint.
%          : Note: 'Acute' is not stated (no predicate).
%          : Note: Tangency: X is a common point of the two circles, and the goal says that X lies on the
%            line of centres; two circles with a common point on the line of their centres are tangent there.
%          : Moved: 2026-12-19 from Unknown/IMO_faithful to Unknown, renamed from imo_2011_p6_faithful.p:
%            the conjecture assumes a common point X of the two circles, while the official problem also
%            claims that the circles meet; so it is not a faithful formulation.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2011_p6_weakened,conjecture,
    ! [A,B,C,O,P,T,XA,XB,XC,YA,YB,YC,PA,PB,PC,TA,TB,TC,A1,B1,C1,O1,X] :
      ( ( not_collinear(A,B,C)
        & circumcenter(O,A,B,C)
        & congruent(O,P,O,A)
        & perpendicular(O,P,P,T)
        & not_equal(P,T)
        & foot(XA,P,B,C)
        & midpoint(XA,P,PA)
        & foot(YA,T,B,C)
        & midpoint(YA,T,TA)
        & not_equal(PA,TA)
        & foot(XB,P,C,A)
        & midpoint(XB,P,PB)
        & foot(YB,T,C,A)
        & midpoint(YB,T,TB)
        & not_equal(PB,TB)
        & foot(XC,P,A,B)
        & midpoint(XC,P,PC)
        & foot(YC,T,A,B)
        & midpoint(YC,T,TC)
        & not_equal(PC,TC)
        & collinear(A1,PB,TB)
        & collinear(A1,PC,TC)
        & collinear(B1,PA,TA)
        & collinear(B1,PC,TC)
        & collinear(C1,PA,TA)
        & collinear(C1,PB,TB)
        & not_collinear(A1,B1,C1)
        & circumcenter(O1,A1,B1,C1)
        & congruent(O,X,O,A)
        & congruent(O1,X,O1,A1)
        & not_equal(O,O1)
        & not_equal(O,P)
        & not_equal(B,C)
        & not_equal(C,A)
        & not_equal(A,B) )
     => ( collinear(X,O,O1) ) ) ).
