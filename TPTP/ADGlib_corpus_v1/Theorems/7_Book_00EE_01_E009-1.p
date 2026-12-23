%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E009-1 (original name: 7_Book/00EE/01/E009-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E009-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CB \perp AC$; $DB \perp AD$; $C$, $E$, $B$ are collinear; $AE = AB$; $D$, $F$, $B$
%            are collinear; $AF = AB$. Non-degeneracy: $B$, $C$, $D$ are not collinear, $E \neq B$,
%            $F \neq B$, \ldots (9 in all). Then $CD \parallel EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E009-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 13.424 s, urr 62.664 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.456 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.864 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.472 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.350 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.306 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.304 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            56.7 s / 57.1 s; 24 / 48 cores: 5.4 s / 2.8 s; tuned 24-strategy portfolio, 24 cores: 1.3 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, collinear, congruent, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; ON_TLINE C B A C; ON_TLINE D B A D; ON_CIRCLE D A C;
%            ON_LINE E B C; ON_CIRCLE E A B; ON_LINE F B D; ON_CIRCLE F A B
%          : JGEX goal: SHOW: PARALLEL C D E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-14 premises not used in Vampire's proof (urr, 10.915 s) dropped: 40 -> 22
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 22 -> 21; proved
%            again with the full ADGlib (14.389 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 21 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 14.
fof(c_7_book_00ee_01_e009_1,conjecture,
    ! [C,B,A,D,E,F] :
      ( ( perpendicular(C,B,A,C)
        & perpendicular(D,B,A,D)
        & collinear(C,E,B)
        & congruent(A,E,A,B)
        & collinear(D,F,B)
        & congruent(A,F,A,B)
        & not_collinear(B,C,D)
        & not_equal(E,B)
        & not_equal(F,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(E,F)
        & not_equal(C,D) )
     => ( parallel(C,D,E,F) ) ) ).
