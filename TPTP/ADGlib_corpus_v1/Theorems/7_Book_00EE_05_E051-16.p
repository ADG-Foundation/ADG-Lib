%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-16 (original name: 7_Book/00EE/05/E051-16.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-16
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $D$, $E$, $B$ are collinear; $C$, $E$, $A$ are collinear;
%            $EF \parallel AB$; $D$, $F$, $A$ are collinear; $F$, $G$, $E$ are collinear; $C$, $G$, $B$ are
%            collinear. Non-degeneracy: $A$, $B$, $E$ are not collinear, $A$, $E$, $F$ are not collinear, $B$,
%            $E$, $G$ are not collinear, \ldots (12 in all). Then $FE = EG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-16.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 100.696 s (2026-11-26).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 10.617 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 10.066 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 30.658 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.611 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.555 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.588 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 7.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   19 (   7 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, collinear, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRAPEZOID A B C D; LINE D B; LINE A C; ON_LINE E B D;
%            ON_LINE E A C; ON_PLINE E F A B; ON_LINE F A D; ON_LINE G E F; ON_LINE G B C
%          : JGEX goal: SHOW: EQDISTANCE F E E G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-25 proved in parts: all 24 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop; failed ones again on 2026-11-24 on a 48-core server, 300 s; the last one, step 22, on
%            2026-11-25 on the same server, 1000 s: casc 402.9 s); as a whole not proved earlier on a laptop, not
%            yet tried on the 48-core server; moved from Unknown/newclid_proved_vampire_failed.
%          : 2026-11-26 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 61 -> 26; the cut conjecture proved as a whole with the full library (casc, 48-core
%            server, 100.696 s); moved from Unknown/vampire_proved_in_parts.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 19.
fof(c_7_book_00ee_05_e051_16,conjecture,
    ! [A,B,C,D,E,F,G] :
      ( ( parallel(A,B,C,D)
        & collinear(D,E,B)
        & collinear(C,E,A)
        & parallel(E,F,A,B)
        & collinear(D,F,A)
        & collinear(F,G,E)
        & collinear(C,G,B)
        & not_collinear(A,B,E)
        & not_collinear(A,E,F)
        & not_collinear(B,E,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E)
        & not_equal(E,F) )
     => ( congruent(F,E,E,G) ) ) ).
