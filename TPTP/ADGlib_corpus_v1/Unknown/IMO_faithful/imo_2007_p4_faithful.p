%------------------------------------------------------------------------------
% File     : imo_2007_p4_faithful.p (original name: IMO 2007 Problem 4) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2007, Problem 4, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : In triangle ABC the bisector of angle BCA intersects the circumcircle again at R, the
%            perpendicular bisector of BC at P, and the perpendicular bisector of AC at Q. The midpoint of BC
%            is K and the midpoint of AC is L. Prove that the triangles RPK and RQL have the same area.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2007_p4
%          : [IMO] IMO 2007 Problem 4, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :   11 (   9 main;    1 non-degeneracy;    1 order/orientation)
%            Predicates used         : not_collinear, circumcenter, congruent, sameOrientation, collinear,
%                                      midpoint, ratio = ...
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: R is the midpoint of the arc AB not containing C (the second intersection of the internal
%            bisector).
%          : Note: Equal areas restated without auxiliary points: [RPK] = RP$\cdot$CK$\cdot$sin$\angle$(CK,CR)/2 and [RQL] =
%            RQ$\cdot$CL$\cdot$sin$\angle$(CL,CR)/2 with equal angles at C (the bisector), so the areas are equal iff RP:RQ =
%            CL:CK.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_2007_p4_faithful,conjecture,
    ! [A,B,C,O,R,P,Q,K,L] :
      ( ( not_collinear(A,B,C)
        & circumcenter(O,A,B,C)
        & congruent(O,R,O,A)
        & congruent(R,A,R,B)
        & sameOrientation(A,B,R,B,A,C)
        & collinear(P,C,R)
        & congruent(P,B,P,C)
        & collinear(Q,C,R)
        & congruent(Q,A,Q,C)
        & midpoint(K,B,C)
        & midpoint(L,A,C) )
     => ( ratio(length(R,P),length(R,Q)) = ratio(length(C,L),length(C,K)) ) ) ).
