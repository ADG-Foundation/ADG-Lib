%------------------------------------------------------------------------------
% File     : imo_2012_p5_faithful.p (original name: IMO 2012 Problem 5) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2012, Problem 5, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Let ABC be a triangle with $\angle$BCA = 90$^\circ$, and let D be the foot of the altitude from
%            C. Let X be a point in the interior of the segment CD. Let K be the point on the segment AX such
%            that BK = BC. Similarly, let L be the point on the segment BX such that AL = AC. Let M be the
%            point of intersection of AL and BK. Show that MK = ML.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2012_p5
%          : [IMO] IMO 2012 Problem 5, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   15 (   6 main;    6 non-degeneracy;    3 order/orientation)
%            Predicates used         : not_collinear, perpendicular, foot, between, congruent, collinear, not_equal
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: between(A,K,X) states 'K on the segment AX' (strictly inside: K = A or K = X is impossible
%            here).
%          : Note: The not_equal premises C != A, C != B, A != B (lines of the encoding, added 2026-12-19) are
%            derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_2012_p5_faithful,conjecture,
    ! [A,B,C,D,X,K,L,M] :
      ( ( not_collinear(A,B,C)
        & perpendicular(C,A,C,B)
        & foot(D,C,A,B)
        & between(C,X,D)
        & between(A,K,X)
        & congruent(B,K,B,C)
        & between(B,L,X)
        & congruent(A,L,A,C)
        & collinear(M,A,L)
        & collinear(M,B,K)
        & not_equal(A,L)
        & not_equal(B,K)
        & not_equal(C,A)
        & not_equal(C,B)
        & not_equal(A,B) )
     => ( congruent(M,K,M,L) ) ) ).
