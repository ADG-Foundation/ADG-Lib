%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E021-3 (original name: 7_Book/00EE/01/E021-3.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E021-3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $CD \perp AC$; $BD \perp AB$; $A$, $E$, $C$ are collinear; $AE = AC$.
%            Non-degeneracy: $A$, $C$, $D$ are not collinear, $B$, $C$, $E$ are not collinear, $A \neq B$,
%            \ldots (8 in all). Then $AD \parallel BE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E021-3.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 8.053 s, urr 23.997 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.967 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.911 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.341 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.393 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.445 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.483 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 12.1 s / 4.9 s; tuned 24-strategy portfolio, 24 cores: 2.0 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   13 (   5 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, collinear, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; CIRCLE A B; ON_CIRCLE C A B; ON_TLINE C D A C;
%            ON_TLINE B D A B; INTERSECTION_LC E C A A C
%          : JGEX goal: SHOW: PARALLEL A D B E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 16 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 10.
fof(c_7_book_00ee_01_e021_3,conjecture,
    ! [A,C,B,D,E] :
      ( ( congruent(A,C,A,B)
        & perpendicular(C,D,A,C)
        & perpendicular(B,D,A,B)
        & collinear(A,E,C)
        & congruent(A,E,A,C)
        & not_collinear(A,C,D)
        & not_collinear(B,C,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(A,D)
        & not_equal(B,E) )
     => ( parallel(A,D,B,E) ) ) ).
