%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E037-22 (original name: 7_Book/00EE/03/E037-22.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E037-22
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $AC = CB$; $B$, $D$, $A$ are collinear; $CB = BD$; $E$ is the midpoint
%            of $BA$; $C$, $F$, $A$ are collinear; $CF = CE$. Non-degeneracy: $A \neq C$, $B \neq C$,
%            $F \neq D$. Order and orientation: $CDE$ and $CFD$ have the same orientation. Then $AC \perp FD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E037-22.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 30.115 s, urr 104.236 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.344 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.376 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 23.36 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.608 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.551 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.804 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 60.0 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   7 main;    3 non-degeneracy;    1 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, midpoint, not_equal, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; R_TRIANGLE C A B; EQDISTANCE A C C B; ON_LINE D A B;
%            EQDISTANCE C B B D; MIDPOINT E B A; CIRCLE C E; ON_LINE F A C; ON_CIRCLE F C E
%          : JGEX goal: SHOW: PERPENDICULAR A C F D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-11-12 added sameside(C,A,F,B,A,D): configuration fact read off JGEX's drawing;
%            without it the goal is false in some diagram (numerical check, conj_check_1111)
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 40 -> 23
%          : Rerun: 2026-11-17 premises cut 23 -> 20.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 20 -> 19.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 10.
fof(c_7_book_00ee_03_e037_22,conjecture,
    ! [C,A,B,D,E,F] :
      ( ( perpendicular(C,A,C,B)
        & congruent(A,C,C,B)
        & collinear(B,D,A)
        & congruent(C,B,B,D)
        & midpoint(E,B,A)
        & collinear(C,F,A)
        & congruent(C,F,C,E)
        & not_equal(A,C)
        & not_equal(B,C)
        & sameOrientation(C,D,E,C,F,D)
        & not_equal(F,D) )
     => ( perpendicular(A,C,F,D) ) ) ).
