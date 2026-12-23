%------------------------------------------------------------------------------
% File     : imo_2002_p2_1_faithful.p (original name: IMO 2002 Problem 2) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2002, Problem 2, official statement (part 1 of 3)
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
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 1.5 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.2 s / 3.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (  10 main;    8 non-degeneracy;    1 order/orientation)
%            Predicates used         : midpoint, congruent, not_equal, sameOrientation, parallel, collinear,
%                                      fullAngle = ...
%
% Comments : Source: Newclid.
%          : Moved: 2026-12-17 from Theorems/IMO_faithful to Theorems: only part 1 of 3 is proved,
%            so the problem is not fully proved (parts 2 and 3 in Unknown/IMO_faithful).
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: D on the arc AB not containing C (D and C on opposite sides of AB); for the diameter BC
%            this arc is the minor one.
%          : Note: '$\angle$AOC > 60$^\circ$' is an inequality and is not stated.
%          : Note: Incentre = three goals: two bisectors and J inside the triangle.
%          : Note: C != E and C != F are consequences of the official condition AOC > 60 degrees (which
%            cannot be stated): C = E or C = F exactly when AOC = 60 degrees.
%          : Moved: 2026-12-16 from Unknown/IMO_faithful to Theorems/IMO_faithful: proved by ADGlibProver (see the Proved line).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_2002_p2_1_faithful,conjecture,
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
        & not_equal(C,E)
        & not_equal(C,F)
        & congruent(O,D,O,B)
        & congruent(D,A,D,B)
        & sameOrientation(A,B,D,B,A,C)
        & parallel(O,J,A,D)
        & collinear(J,A,C)
        & not_equal(O,J)
        & not_equal(A,D)
        & not_equal(E,J) )
     => ( fullAngle(E,C,E,J) = fullAngle(E,J,E,F) ) ) ).
