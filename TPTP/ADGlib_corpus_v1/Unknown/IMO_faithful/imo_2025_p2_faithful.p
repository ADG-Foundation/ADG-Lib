%------------------------------------------------------------------------------
% File     : imo_2025_p2_faithful.p (original name: IMO 2025 Problem 2) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2025, Problem 2, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Let $\Omega$ and $\Gamma$ be circles with centres M and N, respectively, such that the radius of
%            $\Omega$ is less than the radius of $\Gamma$. Suppose circles $\Omega$ and $\Gamma$ intersect at
%            two distinct points A and B. Line MN intersects $\Omega$ at C and $\Gamma$ at D, such that points
%            C, M, N and D lie on the line in that order. Let P be the circumcentre of triangle ACD. Line AP
%            intersects $\Omega$ again at E $\neq$ A. Line AP intersects $\Gamma$ again at F $\neq$ A. Let H
%            be the orthocentre of triangle PMN. Prove that the line through H parallel to AP is tangent to
%            the circumcircle of triangle BEF.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2025_p2
%          : [IMO] IMO 2025 Problem 2, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :   12
%            Number of premises      :   27 (  16 main;    9 non-degeneracy;    2 order/orientation)
%            Predicates used         : not_equal, congruent, collinear, between, circumcenter, perpendicular,
%                                      not_collinear, parallel
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: The radius condition ($\Omega$ smaller than $\Gamma$) is an inequality and is not stated.
%            Its consequence that the radii differ is stated as E != F (2026-12-21): for equal radii E = F = B,
%            so the circle BEF is not determined and the conjecture was false.
%          : Note: Tangency is stated as in Newclid: X is the foot of the perpendicular from the centre O of
%            circle BEF to the line through H parallel to AP, and the goal says that X lies on that circle.
%          : Note: The not_equal premises N != P (lines of the encoding, added 2026-12-19) are derived: Larus/geo
%            proves each from the official premises.
%          : Note: A != P is presupposed by 'line AP'.
%          : Note: O != X is part of the claim (the distance from O to the tangent line is the radius): it is in
%            the goal.
%          : Note: The orthocentre H is given by perpendicular(H,P,M,N) and perpendicular(H,M,N,P), which contain
%            H != P and H != M. The statement guarantees both, as the triangle PMN has no right angle at P or M:
%            PM and PN are the perpendicular bisectors of AC and AD, so a right angle at P gives CA _|_ AD and
%            P is the midpoint of CD, on MN; a right angle at M gives AC || MN, and A is on MN.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_2025_p2_faithful,conjecture,
    ! [M,N,A,B,C,D,P,E,F,H,O,X] :
      ( ( not_equal(M,N)
        & congruent(M,A,M,B)
        & congruent(N,A,N,B)
        & not_equal(A,B)
        & collinear(C,M,N)
        & congruent(M,C,M,A)
        & collinear(D,M,N)
        & congruent(N,D,N,A)
        & between(C,M,N)
        & between(M,N,D)
        & circumcenter(P,A,C,D)
        & collinear(E,A,P)
        & congruent(M,E,M,A)
        & not_equal(E,A)
        & collinear(F,A,P)
        & congruent(N,F,N,A)
        & not_equal(F,A)
        & not_equal(E,F)
        & perpendicular(H,P,M,N)
        & perpendicular(H,M,N,P)
        & not_collinear(P,M,N)
        & circumcenter(O,B,E,F)
        & parallel(H,X,A,P)
        & perpendicular(O,X,H,X)
        & not_equal(H,X)
        & not_equal(N,P)
        & not_equal(A,P) )
     => ( not_equal(O,X) & congruent(O,X,O,B) ) ) ).
