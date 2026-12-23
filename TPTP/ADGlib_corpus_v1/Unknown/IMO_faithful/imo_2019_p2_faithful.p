%------------------------------------------------------------------------------
% File     : imo_2019_p2_faithful.p (original name: IMO 2019 Problem 2) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2019, Problem 2, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : In triangle ABC, point A1 lies on side BC and point B1 lies on side AC. Let P and Q be points on
%            segments AA1 and BB1, respectively, such that PQ is parallel to AB. Let P1 be a point on line
%            PB1, such that B1 lies strictly between P and P1, and $\angle$PP1C = $\angle$BAC. Similarly, let
%            Q1 be a point on line QA1, such that A1 lies strictly between Q and Q1, and $\angle$CQ1Q =
%            $\angle$CBA. Prove that points P, Q, P1, and Q1 are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2019_p2
%          : [IMO] IMO 2019 Problem 2, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :   18 (   3 main;    9 non-degeneracy;    6 order/orientation)
%            Predicates used         : not_collinear, between, parallel, not_equal, fullAngle = ...,
%                                      concyclic
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: Angle equalities as directed full angles in the orientation of the official figure ($\angle$PP1C
%            and $\angle$BAC, $\angle$CQ1Q and $\angle$CBA).
%          : Note: Points on sides and segments: strictly inside (the endpoints give degenerate cases).
%          : Note: The not_equal premises A != B, P1 != P, P1 != C, A != C, Q1 != C, Q1 != Q, B != C (lines of the
%            encoding, added 2026-12-19) are derived: Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_2019_p2_faithful,conjecture,
    ! [A,B,C,A1,B1,P,Q,P1,Q1] :
      ( ( not_collinear(A,B,C)
        & between(B,A1,C)
        & between(A,B1,C)
        & between(A,P,A1)
        & between(B,Q,B1)
        & parallel(P,Q,A,B)
        & not_equal(P,Q)
        & between(P,B1,P1)
        & fullAngle(P1,P,P1,C) = fullAngle(A,B,A,C)
        & between(Q,A1,Q1)
        & fullAngle(Q1,C,Q1,Q) = fullAngle(B,C,B,A)
        & not_equal(A,B)
        & not_equal(P1,P)
        & not_equal(P1,C)
        & not_equal(A,C)
        & not_equal(Q1,C)
        & not_equal(Q1,Q)
        & not_equal(B,C) )
     => ( concyclic(Q1,P,Q,P1) ) ) ).
