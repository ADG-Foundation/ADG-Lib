%------------------------------------------------------------------------------
% File     : imo_2008_p1_3_faithful.p (original name: IMO 2008 Problem 1) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2008, Problem 1, official statement (part 3 of 3)
% Version  : ADGlib.ax and ADGlib_definitions.ax (the current library).
% English  : An acute-angled triangle ABC has orthocentre H. The circle passing through H with centre the
%            midpoint of BC intersects the line BC at A1 and A2. Similarly, the circle passing through H with
%            centre the midpoint of CA intersects the line CA at B1 and B2, and the circle passing through H
%            with centre the midpoint of AB intersects the line AB at C1 and C2. Show that A1, A2, B1, B2, C1,
%            C2 lie on a circle.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
%          : [IMO] International Mathematical Olympiad, https://www.imo-official.org.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entries 2008_p1a, 2008_p1b
%          : [IMO] IMO 2008 Problem 1, official statement
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo, default strategy), 100 s, one core: 9.1 s; complete proof 142 steps,
%            condensed 17; Rocq 9.3.0 accepts both Larus exports (2026-12-12).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.9 s / 4.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 12.8 s / 22.6 s; tuned 24-strategy portfolio, 24 cores: 10.3 s.
% Syntax   : Number of points        :   13
%            Number of premises      :   29 (  17 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : not_collinear, perpendicular, midpoint, collinear, congruent, not_equal,
%                                      concyclic
%
% Comments : Source: Newclid.
%          : IMO problem of AlphaGeometry/Newclid, formalized by hand from the official statement, 2026-11-12;
%            only the official hypotheses, no diagram-derived facts (cf. the Newclid version in Unknown/IMO_newclid/).
%          : Note: Six points on a circle = B2, C1, C2 on the circle through A1, A2, B1 (three files).
%          : Note: 'Acute' is not stated (no predicate).
%          : Note: consequences of 'acute' (which cannot be stated): H differs from A, B, C, and A1, A2, B1, B2,
%            C1, C2 differ from the vertices of their sides (each would mean a right angle).
%          : Moved: 2026-12-07 from Unknown/IMO_faithful to Theorems/IMO_faithful: all parts of the problem are
%            proved with ADGlib_IMO.ax, the lemma set of the IMO formulations at that time (now merged into
%            ADGlib.ax).
%          : Note: The not_equal premises B != C, C != A (lines of the encoding, added 2026-12-19) are derived:
%            Larus/geo proves each from the official premises.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 36 -> 27.
fof(imo_2008_p1_3_faithful,conjecture,
    ! [A,B,C,H,D,E,F,A1,A2,B1,B2,C1,C2] :
      ( ( not_collinear(A,B,C)
        & perpendicular(A,H,B,C)
        & perpendicular(B,H,C,A)
        & midpoint(D,B,C)
        & midpoint(E,C,A)
        & midpoint(F,A,B)
        & collinear(A1,B,C)
        & congruent(D,A1,D,H)
        & collinear(A2,B,C)
        & congruent(D,A2,D,H)
        & not_equal(A1,A2)
        & collinear(B1,C,A)
        & congruent(E,B1,E,H)
        & collinear(B2,C,A)
        & congruent(E,B2,E,H)
        & not_equal(B1,B2)
        & collinear(C1,A,B)
        & congruent(F,C1,F,H)
        & collinear(C2,A,B)
        & congruent(F,C2,F,H)
        & not_equal(C1,C2)
        & not_equal(H,A)
        & not_equal(H,B)
        & not_equal(H,C)
        & not_equal(A1,B)
        & not_equal(B1,C)
        & not_equal(C2,A)
        & not_equal(B,C)
        & not_equal(C,A) )
     => ( concyclic(C2,A1,A2,B1) ) ) ).
