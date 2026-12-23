%------------------------------------------------------------------------------
% File     : 7_Book_LLL_yL252-6 (original name: 7_Book/LLL/yL252-6.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/yL252-6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \parallel BC$; $DC \parallel AB$; $C$, $E$, $A$ are collinear; $D$, $F$, $A$ are
%            collinear; $FE \parallel CD$; $B$, $G$, $A$ are collinear; $GE \parallel AD$; $G$, $H$, $E$ are
%            collinear; $D$, $H$, $C$ are collinear; $C$, $I$, $B$ are collinear; $F$, $I$, $E$ are collinear.
%            Non-degeneracy: $C$, $E$, $H$ are not collinear, $E \neq A$, $F \neq A$, \ldots (13 in all).
%            Order and orientation: $CHI$ and $EFG$ have the same orientation. Then $FG \parallel HI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/yL252-6.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 167.822 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.727 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 108.87 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 60.446 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 53.361 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 137.787 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 148.797 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   25 (  11 main;   13 non-degeneracy;    1 order/orientation)
%            Predicates used         : parallel, collinear, sameOrientation, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; ON_PLINE D A B C; ON_PLINE D C A B; ON_LINE E A C;
%            ON_LINE F A D; ON_PLINE F E C D; ON_LINE G A B; ON_PLINE G E A D; ON_LINE H E G; ON_LINE H C D;
%            ON_LINE I B C; ON_LINE I E F
%          : JGEX goal: SHOW: PARALLEL F G H I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 562.464 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 128 -> 40. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 167.822 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 40 -> 39.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 39 -> 23.
fof(c_7_book_lll_yl252_6,conjecture,
    ! [D,A,B,C,E,F,G,H,I] :
      ( ( parallel(D,A,B,C)
        & parallel(D,C,A,B)
        & collinear(C,E,A)
        & collinear(D,F,A)
        & parallel(F,E,C,D)
        & collinear(B,G,A)
        & parallel(G,E,A,D)
        & collinear(G,H,E)
        & collinear(D,H,C)
        & collinear(C,I,B)
        & collinear(F,I,E)
        & sameOrientation(C,H,I,E,F,G)
        & not_collinear(C,E,H)
        & not_equal(E,A)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(I,E)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G)
        & not_equal(H,I) )
     => ( parallel(F,G,H,I) ) ) ).
