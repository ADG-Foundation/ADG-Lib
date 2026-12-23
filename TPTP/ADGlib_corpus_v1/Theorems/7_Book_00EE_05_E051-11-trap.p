%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-11-trap (original name: 7_Book/00EE/05/E051-11-trap.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-11-trap
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $C$, $E$, $B$ are collinear; $EF \parallel AB$; $D$, $F$, $A$ are
%            collinear; $C$, $G$, $A$ are collinear; $F$, $G$, $E$ are collinear; $F$, $H$, $E$ are collinear;
%            $D$, $H$, $B$ are collinear. Non-degeneracy: $C$, $D$, $H$ are not collinear, $A \neq B$,
%            $C \neq D$, \ldots (6 in all). Order and orientation: $ACD$ and $AGF$ have the same orientation;
%            \ldots (2 in all). Then $FG = HE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-11-trap.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 128.094 s (2026-11-26).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 21.242 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 12.284 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 25.828 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.738 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.696 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.748 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   8 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : parallel, collinear, sameOrientation, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRAPEZOID A B C D; LINE D B; LINE A C; ON_LINE E B C;
%            ON_PLINE E F A B; ON_LINE F A D; ON_LINE G A C; ON_LINE G E F; ON_LINE H E F; ON_LINE H B D
%          : JGEX goal: SHOW: EQDISTANCE F G H E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: not_collinear(C,E,F)
%          : 2026-11-25 proved in parts: all 19 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop; failed ones again on 2026-11-24 on a 48-core server, 300 s; the last one, step 8, on
%            2026-11-25 on the same server, 1000 s: casc 753.7 s); as a whole not proved earlier on a laptop, not
%            yet tried on the 48-core server; moved from Unknown/newclid_proved_vampire_failed.
%          : 2026-11-26 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 32 -> 30; the cut conjecture proved as a whole with the full library (casc, 48-core
%            server, 128.094 s); moved from Unknown/vampire_proved_in_parts.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 30 -> 29.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 16.
fof(c_7_book_00ee_05_e051_11_trap,conjecture,
    ! [A,B,C,D,E,F,G,H] :
      ( ( parallel(A,B,C,D)
        & collinear(C,E,B)
        & parallel(E,F,A,B)
        & collinear(D,F,A)
        & collinear(C,G,A)
        & collinear(F,G,E)
        & collinear(F,H,E)
        & collinear(D,H,B)
        & sameOrientation(A,C,D,A,G,F)
        & sameOrientation(B,C,D,B,E,H)
        & not_collinear(C,D,H)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(G,H)
        & not_equal(C,G)
        & not_equal(E,F) )
     => ( congruent(F,G,H,E) ) ) ).
