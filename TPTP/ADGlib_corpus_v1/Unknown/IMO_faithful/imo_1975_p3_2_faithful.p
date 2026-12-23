%------------------------------------------------------------------------------
% File     : imo_1975_p3_2_faithful.p (original name: IMO 1975 Problem 3) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 1975, Problem 3, official statement (part 2 of 2)
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : On the sides of an arbitrary triangle ABC, triangles ABR, BCP, CAQ are constructed externally
%            with $\angle$CBP = $\angle$CAQ = 45$^\circ$, $\angle$BCP = $\angle$ACQ = 30$^\circ$, $\angle$ABR
%            = $\angle$BAR = 15$^\circ$. Prove that $\angle$QRP = 90$^\circ$ and QR = RP.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 1975_p3
%          : [IMO] IMO 1975 Problem 3, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   19 (   6 main;   10 non-degeneracy;    3 order/orientation)
%            Predicates used         : not_collinear, sameOrientation, fullAngle = ..., perpendicular,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: The angles are directed full angles for a counterclockwise triangle ABC; the side
%            conditions (P, Q, R outside) exclude the clockwise triangle, so the formulation covers the mirror
%            image of every configuration once (the statement is symmetric under reflection).
%          : Note: Newclid's version has the directed angles but not the side conditions: for a triangle of
%            the other orientation its P, Q, R lie inside.
%          : Note: The not_equal premises B != C, B != P, C != P, A != C, A != Q, C != Q, A != B, A != R, B != R
%            (lines of the encoding, added 2026-12-19) are derived: Larus/geo proves each from the official
%            premises.
%          : Note: R != Q and R != P are part of the claim (the angle QRP exists): they are in the goal.
%          : Fixed: 2026-12-21 included d15_plus_d15, d15_plus_d30, inv_d45 from
%            ADGlib_unused_euclidean_2D.ax: they relate deg_15, deg_45 and deg_135 to deg_30; without them
%            the constants are independent, and the conjecture is not provable (it is false in a model of the
%            four included files).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').
include('Axioms/ADGlib_unused_euclidean_2D.ax',[d15_plus_d15,d15_plus_d30,inv_d45]).

fof(imo_1975_p3_2_faithful,conjecture,
    ! [A,B,C,P,Q,R] :
      ( ( not_collinear(A,B,C)
        & sameOrientation(B,C,P,C,B,A)
        & sameOrientation(C,A,Q,A,C,B)
        & sameOrientation(A,B,R,B,A,C)
        & fullAngle(B,C,B,P) = deg_135
        & fullAngle(C,B,C,P) = deg_30
        & fullAngle(A,C,A,Q) = deg_45
        & fullAngle(C,A,C,Q) = deg_150
        & fullAngle(A,B,A,R) = deg_165
        & fullAngle(B,A,B,R) = deg_15
        & not_equal(B,C)
        & not_equal(B,P)
        & not_equal(C,P)
        & not_equal(A,C)
        & not_equal(A,Q)
        & not_equal(C,Q)
        & not_equal(A,B)
        & not_equal(A,R)
        & not_equal(B,R) )
     => ( not_equal(R,Q) & not_equal(R,P) & perpendicular(R,Q,R,P) ) ) ).
