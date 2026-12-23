%------------------------------------------------------------------------------
% File     : imo_2011_p6_faithful.p (original name: IMO 2011, Problem 6) : TPTP-ADGlib (2026-12-19).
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
% Comments : Formalized by hand from the official statement, 2026-12-19, from imo_2011_p6_weakened.p
%            (Unknown); only the official hypotheses, no diagram-derived facts.
%          : Note: $\Gamma$ is given by its centre O; $\ell$ is the line PT tangent at P; the reflection of a
%            point in a line is given by the foot and the midpoint.
%          : Note: 'Acute' is not stated (no predicate).
%          : Note: Tangency as an existential goal: the centres differ, and some point X lies on both circles
%            and on the line of their centres; two circles with distinct centres and a common point on the
%            line of centres are tangent there. The weakened version, with X given as a premise and the
%            distinct centres assumed, is Unknown/imo_2011_p6_weakened.p.
%          : Note: The not_equal premises O != P, B != C, C != A, A != B (lines of the encoding, added 2026-12-19)
%            are derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2011_p6_faithful,conjecture,
    ! [A,B,C,O,P,T,XA,XB,XC,YA,YB,YC,PA,PB,PC,TA,TB,TC,A1,B1,C1,O1] :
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
        & not_equal(O,P)
        & not_equal(B,C)
        & not_equal(C,A)
        & not_equal(A,B) )
     => ? [X] :
          ( not_equal(O,O1)
          & congruent(O,X,O,A)
          & congruent(O1,X,O1,A1)
          & collinear(X,O,O1) ) ) ).
