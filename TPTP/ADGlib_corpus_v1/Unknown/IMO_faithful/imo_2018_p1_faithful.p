%------------------------------------------------------------------------------
% File     : imo_2018_p1_faithful.p (original name: IMO 2018 Problem 1) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2018, Problem 1, official statement
% Version  : ADGlib_IMO.ax only (the dedicated lemma set of the faithful IMO formulations, 2026-12-03).
% English  : Let $\Gamma$ be the circumcircle of acute-angled triangle ABC. Points D and E lie on segments AB
%            and AC, respectively, such that AD = AE. The perpendicular bisectors of BD and CE intersect the
%            minor arcs AB and AC of $\Gamma$ at points F and G, respectively. Prove that the lines DE and FG
%            are parallel (or are the same line).
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2018_p1
%          : [IMO] IMO 2018 Problem 1, official statement
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   6 main;    3 non-degeneracy;    7 order/orientation)
%            Predicates used         : not_collinear, circumcenter, sameOrientation, between, congruent,
%                                      oppositeSides, not_equal, parallel
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: $\Gamma$ is given by its centre O.
%          : Note: 'Acute' is stated by the circumcentre: O is strictly inside ABC, i.e. ABO, BCO, CAO have
%            the orientation of ABC (2026-12-21; before: not stated, and the conjecture was false for a
%            triangle with an obtuse angle at B or C).
%          : Note: 'Or are the same line': the goal parallel(D,E,F,G) holds for the same line too.
%          : Note: F on the minor arc AB: F and the centre O on opposite sides of AB; G on the minor arc AC:
%            G and O on opposite sides of AC (2026-12-12; before: F and C on opposite sides of AB, i.e. the arc
%            not containing C, which is the minor arc only for an acute triangle).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_2018_p1_faithful,conjecture,
    ! [A,B,C,O,D,E,F,G] :
      ( ( not_collinear(A,B,C)
        & circumcenter(O,A,B,C)
        & sameOrientation(A,B,O,A,B,C)
        & sameOrientation(B,C,O,B,C,A)
        & sameOrientation(C,A,O,C,A,B)
        & between(A,D,B)
        & between(A,E,C)
        & congruent(A,D,A,E)
        & congruent(F,B,F,D)
        & congruent(O,F,O,A)
        & oppositeSides(A,B,F,O)
        & congruent(G,C,G,E)
        & congruent(O,G,O,A)
        & oppositeSides(A,C,G,O)
        & not_equal(D,E)
        & not_equal(F,G) )
     => ( parallel(D,E,F,G) ) ) ).
