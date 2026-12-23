%------------------------------------------------------------------------------
% File     : imo_2002_p2_3_faithful.p (original name: IMO 2002 Problem 2) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2002, Problem 2, official statement (part 3 of 3)
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : BC is a diameter of a circle center O. A is any point on the circle with $\angle$AOC >
%            60$^\circ$. EF is the chord which is the perpendicular bisector of AO. D is the midpoint of the
%            minor arc AB. The line through O parallel to AD meets AC at J. Show that J is the incenter of
%            triangle CEF.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entries 2002_p2a, 2002_p2b
%          : [IMO] IMO 2002 Problem 2, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (  10 main;    5 non-degeneracy;    2 order/orientation)
%            Predicates used         : midpoint, congruent, not_equal, sameOrientation, oppositeSides, parallel,
%                                      collinear
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: D on the arc AB not containing C (D and C on opposite sides of AB); for the diameter BC
%            this arc is the minor one.
%          : Note: '$\angle$AOC > 60$^\circ$' is stated as oppositeSides(E,F,A,C): the arc EF containing A is the set
%            of the points of the circle within 60 degrees of A, so AOC > 60 degrees exactly when C is on the
%            other side of EF (2026-12-21; before: not stated, and the conjecture was false for AOC < 60
%            degrees, where J is outside the triangle CEF).
%          : Note: Incentre = three goals: two bisectors and J inside the triangle.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_2002_p2_3_faithful,conjecture,
    ! [B,C,O,A,E,F,D,J] :
      ( ( midpoint(O,B,C)
        & congruent(O,A,O,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & congruent(O,E,O,B)
        & congruent(E,A,E,O)
        & congruent(O,F,O,B)
        & congruent(F,A,F,O)
        & not_equal(E,F)
        & oppositeSides(E,F,A,C)
        & congruent(O,D,O,B)
        & congruent(D,A,D,B)
        & sameOrientation(A,B,D,B,A,C)
        & parallel(O,J,A,D)
        & collinear(J,A,C)
        & not_equal(O,J)
        & not_equal(A,D) )
     => ( ( sameOrientation(C,E,J,C,E,F) & sameOrientation(E,F,J,E,F,C) & sameOrientation(F,C,J,F,C,E) ) ) ) ).
