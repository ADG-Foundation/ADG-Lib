%------------------------------------------------------------------------------
% File     : imo_1995_p1_faithful.p (original name: IMO 1995 Problem 1) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 1995, Problem 1, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Let A, B, C, D be four distinct points on a line, in that order. The circles with diameters AC
%            and BD intersect at X and Y. The line XY meets BC at Z. Let P be a point on the line XY other
%            than Z. The line CP intersects the circle with diameter AC at C and M, and the line BP intersects
%            the circle with diameter BD at B and N. Prove that the lines AM, DN, XY are concurrent.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 1995_p1
%          : [IMO] IMO 1995 Problem 1, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :   13
%            Number of premises      :   22 (  15 main;    5 non-degeneracy;    2 order/orientation)
%            Predicates used         : between, midpoint, congruent, not_equal, collinear
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: Concurrency: Q is the intersection of AM and XY, and the goal says that Q lies on DN.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_1995_p1_faithful,conjecture,
    ! [A,B,C,D,O1,O2,X,Y,Z,P,M,N,Q] :
      ( ( between(A,B,C)
        & between(B,C,D)
        & midpoint(O1,A,C)
        & midpoint(O2,B,D)
        & congruent(O1,X,O1,A)
        & congruent(O2,X,O2,B)
        & congruent(O1,Y,O1,A)
        & congruent(O2,Y,O2,B)
        & not_equal(X,Y)
        & collinear(Z,X,Y)
        & collinear(Z,B,C)
        & collinear(P,X,Y)
        & not_equal(P,Z)
        & collinear(M,C,P)
        & congruent(O1,M,O1,A)
        & not_equal(M,C)
        & collinear(N,B,P)
        & congruent(O2,N,O2,B)
        & not_equal(N,B)
        & collinear(Q,A,M)
        & collinear(Q,X,Y)
        & not_equal(A,M) )
     => ( collinear(Q,D,N) ) ) ).
