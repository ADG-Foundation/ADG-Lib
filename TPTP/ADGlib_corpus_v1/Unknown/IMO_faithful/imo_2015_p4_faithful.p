%------------------------------------------------------------------------------
% File     : imo_2015_p4_faithful.p (original name: IMO 2015, Problem 4) : TPTP-ADGlib (2026-11-29).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2015, Problem 4, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Triangle ABC has circumcircle $\Omega$ and circumcentre O. A circle $\Gamma$ with centre A
%            intersects the segment BC at points D and E, such that B, D, E and C are all different and lie
%            on line BC in this order. Let F and G be the points of intersection of $\Gamma$ and $\Omega$,
%            such that A, F, B, C and G lie on $\Omega$ in this order. Let K be the second point of
%            intersection of the circumcircle of triangle BDF and the segment AB. Let L be the second point
%            of intersection of the circumcircle of triangle CGE and the segment CA. Suppose that the lines
%            FK and GL are different and intersect at the point X. Prove that X lies on the line AO.
%
% Refs     : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [IMO] IMO 2015, Problem 4, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :   11
%            Predicates used         : not_collinear, circumcenter, congruent, between, sameOrientation, concyclic, not_collinear4, collinear
%
% Comments : Formalized by hand from the official statement, 2026-11-29; only the official
%            hypotheses, no diagram-derived facts.
%          : Note: A, F, B, C, G in this order on $\Omega$: AFB, ABC, ACG have the same orientation.
%          : Note: 'The lines FK and GL are different': not all of F, K, G, L collinear.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


fof(imo_2015_p4_faithful,conjecture,
    ! [A,B,C,O,D,E,F,G,K,L,X] :
      ( ( not_collinear(A,B,C)
        & circumcenter(O,A,B,C)
        & congruent(A,D,A,E)
        & between(B,D,C)
        & between(D,E,C)
        & congruent(A,F,A,D)
        & congruent(O,F,O,A)
        & congruent(A,G,A,D)
        & congruent(O,G,O,A)
        & sameOrientation(A,F,B,A,B,C)
        & sameOrientation(A,B,C,A,C,G)
        & concyclic(K,B,D,F)
        & between(A,K,B)
        & concyclic(L,C,G,E)
        & between(C,L,A)
        & not_collinear4(F,K,G,L)
        & collinear(X,F,K)
        & collinear(X,G,L) )
     => ( collinear(X,A,O) ) ) ).
