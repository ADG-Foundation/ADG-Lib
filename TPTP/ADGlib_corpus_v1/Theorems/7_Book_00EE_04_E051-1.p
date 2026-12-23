%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E051-1 (original name: 7_Book/00EE/04/E051-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E051-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $C$, $D$, $A$ are collinear; $C$, $E$, $B$ are collinear; $AD = BE$; $B$,
%            $F$, $A$ are collinear; $E$, $F$, $D$ are collinear; $DG \parallel BC$; $B$, $G$, $A$ are
%            collinear. Non-degeneracy: $A$, $D$, $G$ are not collinear, $D \neq G$, $A \neq B$, \ldots (4 in
%            all). Order and orientation: $BEF$ and $DFG$ have the same orientation. Then $FD = FE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E051-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 8.452 s, urr 154.353 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.484 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.521 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 9.676 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.356 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.845 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.747 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 113.0 s / not proved; tuned 24-strategy portfolio, 24 cores: 5.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   8 main;    4 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, collinear, parallel, sameOrientation, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ISO_TRIANGLE C A B; ON_LINE D A C; ON_LINE E B C;
%            EQDISTANCE A D B E; LINE D E; ON_LINE F A B; ON_LINE F D E; ON_PLINE D G B C; ON_LINE G A B
%          : JGEX goal: SHOW: EQDISTANCE F D F E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 26 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 13.
fof(c_7_book_00ee_04_e051_1,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( congruent(C,A,C,B)
        & collinear(C,D,A)
        & collinear(C,E,B)
        & congruent(A,D,B,E)
        & collinear(B,F,A)
        & collinear(E,F,D)
        & parallel(D,G,B,C)
        & collinear(B,G,A)
        & sameOrientation(B,E,F,D,F,G)
        & not_collinear(A,D,G)
        & not_equal(D,G)
        & not_equal(A,B)
        & not_equal(B,C) )
     => ( congruent(F,D,F,E) ) ) ).
