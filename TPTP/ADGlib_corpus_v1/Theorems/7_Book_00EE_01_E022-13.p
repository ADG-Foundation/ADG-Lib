%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E022-13 (original name: 7_Book/00EE/01/E022-13.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E022-13
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = AB$; $CD = CB$; $CE = CB$; $CF = CB$; $E$, $G$, $D$ are collinear; $AG = AD$;
%            $F$, $H$, $B$ are collinear; $AH = AB$; $H$, $I$, $D$ are collinear; $CI = CD$; $G$, $J$, $B$ are
%            collinear; $CJ = CB$. Non-degeneracy: $B$, $D$, $E$ are not collinear, $B$, $D$, $G$ are not
%            collinear, $B$, $E$, $J$ are not collinear, \ldots (12 in all). Then $EF \parallel IJ$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E022-13.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 14.571 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.122 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.236 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.63 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.092 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.101 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.099 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.3 s / 5.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 48.9 s / 27.0 s; tuned 24-strategy portfolio, 24 cores: 58.8 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   24 (  12 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J; CIRCLE A B; CIRCLE C B; INTERSECTION_CC D A B C B;
%            ON_CIRCLE E C B; ON_CIRCLE F C B; INTERSECTION_LC G D E A D; INTERSECTION_LC H B F A B;
%            INTERSECTION_LC I D H C D; INTERSECTION_LC J B G C B
%          : JGEX goal: SHOW: PARALLEL E F I J
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 2026-11-17 proved again on the current axioms with the 120 most used ADGlib
%            axioms (-s -11 -urr full) in 10.857 s; cut 183 -> 44 not proved again, premises kept; 19 axioms
%            used..
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 183 -> 41.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 41 -> 38.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 38 -> 24.
fof(c_7_book_00ee_01_e022_13,conjecture,
    ! [A,D,B,C,E,F,G,H,I,J] :
      ( ( congruent(A,D,A,B)
        & congruent(C,D,C,B)
        & congruent(C,E,C,B)
        & congruent(C,F,C,B)
        & collinear(E,G,D)
        & congruent(A,G,A,D)
        & collinear(F,H,B)
        & congruent(A,H,A,B)
        & collinear(H,I,D)
        & congruent(C,I,C,D)
        & collinear(G,J,B)
        & congruent(C,J,C,B)
        & not_collinear(B,D,E)
        & not_collinear(B,D,G)
        & not_collinear(B,E,J)
        & not_equal(H,B)
        & not_equal(I,D)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(B,I)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(I,J) )
     => ( parallel(E,F,I,J) ) ) ).
