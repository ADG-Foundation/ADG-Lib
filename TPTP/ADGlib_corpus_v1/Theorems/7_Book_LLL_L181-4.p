%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L181-4 (original name: 7_Book/LLL/L181-4.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L181-4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \parallel BC$; $DC \parallel AB$; $D$, $E$, $A$ are collinear; $C$, $F$, $B$ are
%            collinear; $FE \parallel AB$; $E$, $G$, $C$ are collinear; $F$, $G$, $D$ are collinear; $F$, $H$,
%            $A$ are collinear; $E$, $H$, $B$ are collinear. Non-degeneracy: $A$, $B$, $F$ are not collinear,
%            $A$, $B$, $H$ are not collinear, $C$, $E$, $F$ are not collinear, \ldots (17 in all). Then
%            $GH \parallel DA$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L181-4.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 130.387 s (2026-11-26).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.919 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 99.387 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 134.571 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 22.198 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 21.169 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 21.286 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 14.6 s / 7.0 s; tuned 24-strategy portfolio, 24 cores: 5.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   26 (   9 main;   17 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; ON_PLINE D A B C; ON_PLINE D C A B; ON_LINE E A D;
%            ON_LINE F B C; ON_PLINE F E A B; ON_LINE G C E; ON_LINE G D F; ON_LINE H A F; ON_LINE H B E
%          : JGEX goal: SHOW: PARALLEL G H D A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameside(G,D,F,H,B,E)
%          : 2026-11-25 proved in parts: all 35 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop; failed ones again on 2026-11-24 on a 48-core server, 300 s; the last one, step 20, on
%            2026-11-25 on the same server, 1000 s: casc 462.8 s); as a whole not proved earlier on a laptop, not
%            yet tried on the 48-core server; moved from Unknown/newclid_proved_vampire_failed.
%          : 2026-11-26 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 93 -> 36; the cut conjecture proved as a whole with the full library (casc, 48-core
%            server, 130.387 s); moved from Unknown/vampire_proved_in_parts.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 36 -> 26.
fof(c_7_book_lll_l181_4,conjecture,
    ! [D,A,B,C,E,F,G,H] :
      ( ( parallel(D,A,B,C)
        & parallel(D,C,A,B)
        & collinear(D,E,A)
        & collinear(C,F,B)
        & parallel(F,E,A,B)
        & collinear(E,G,C)
        & collinear(F,G,D)
        & collinear(F,H,A)
        & collinear(E,H,B)
        & not_collinear(A,B,F)
        & not_collinear(A,B,H)
        & not_collinear(C,E,F)
        & not_collinear(E,F,G)
        & not_equal(E,A)
        & not_equal(G,C)
        & not_equal(G,D)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(E,F)
        & not_equal(E,H)
        & not_equal(F,H)
        & not_equal(G,H) )
     => ( parallel(G,H,D,A) ) ) ).
