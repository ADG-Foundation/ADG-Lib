%------------------------------------------------------------------------------
% File     : imo_1983_p2_faithful.p (original name: IMO 1983 Problem 2) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 1983, Problem 2, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Let A be one of the two distinct points of intersection of two unequal coplanar circles C1 and C2
%            with centers O1 and O2, respectively. One of the common tangents to the circles touches C1 at P1
%            and C2 at P2, while the other touches C1 at Q1 and C2 at Q2. Let M1 be the midpoint of P1Q1, and
%            M2 be the midpoint of P2Q2. Prove that $\angle$O1AO2 = $\angle$M1AM2.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 1983_p2
%          : [IMO] IMO 1983 Problem 2, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :   23 (  12 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : not_equal, congruent, perpendicular, midpoint, fullAngle = ...,
%                                      sameOrientation
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: B is the second intersection point (the circles meet in two distinct points).
%          : Note: 'Unequal circles' (different radii) is an inequality and not stated.
%          : Note: The goal is the equality of the two angles as full angles (modulo 180 degrees) and the same
%            orientation of the triangles A O1 O2 and A M1 M2; together they give the equality of the angles
%            themselves (2026-12-21; before: only modulo 180 degrees, which is weaker than the official claim).
%          : Note: The not_equal premises O1 != P1, O2 != P2, O1 != Q1, O2 != Q2, A != O1, A != O2 (lines of the
%            encoding, added 2026-12-19) are derived: Larus/geo proves each from the official premises.
%          : Note: A != M1 and A != M2 are part of the claim (the angle M1AM2 exists): they are in the goal.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_1983_p2_faithful,conjecture,
    ! [O1,O2,A,B,P1,P2,Q1,Q2,M1,M2] :
      ( ( not_equal(O1,O2)
        & congruent(O1,B,O1,A)
        & congruent(O2,B,O2,A)
        & not_equal(A,B)
        & congruent(O1,P1,O1,A)
        & congruent(O2,P2,O2,A)
        & perpendicular(O1,P1,P1,P2)
        & perpendicular(O2,P2,P1,P2)
        & not_equal(P1,P2)
        & congruent(O1,Q1,O1,A)
        & congruent(O2,Q2,O2,A)
        & perpendicular(O1,Q1,Q1,Q2)
        & perpendicular(O2,Q2,Q1,Q2)
        & not_equal(Q1,Q2)
        & not_equal(P1,Q1)
        & midpoint(M1,P1,Q1)
        & midpoint(M2,P2,Q2)
        & not_equal(O1,P1)
        & not_equal(O2,P2)
        & not_equal(O1,Q1)
        & not_equal(O2,Q2)
        & not_equal(A,O1)
        & not_equal(A,O2) )
     => ( not_equal(A,M1) & not_equal(A,M2) & fullAngle(A,O1,A,O2) = fullAngle(A,M1,A,M2)
        & sameOrientation(A,O1,O2,A,M1,M2) ) ) ).
