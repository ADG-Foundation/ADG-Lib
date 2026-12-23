%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L182-5 (original name: 7_Book/LLL/L182-5.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L182-5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \parallel BC$; $DC \parallel AB$; $D$, $E$, $C$ are collinear; $B$, $F$, $A$ are
%            collinear; $FC \parallel AE$; $E$, $G$, $B$ are collinear; $F$, $G$, $C$ are collinear; $F$, $H$,
%            $D$ are collinear; $E$, $H$, $A$ are collinear. Non-degeneracy: $A$, $B$, $D$ are not collinear,
%            $A$, $B$, $E$ are not collinear, $H \neq A$, \ldots (10 in all). Order and orientation: $AEF$ and
%            $CFE$ have the same orientation; \ldots (2 in all). Then $GE = FH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L182-5.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 53.07 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 137.523 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 151.648 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 631.517 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 339.663 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 334.613 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 330.079 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   21 (   9 main;   10 non-degeneracy;    2 order/orientation)
%            Predicates used         : parallel, collinear, sameOrientation, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; ON_PLINE D A B C; ON_PLINE D C A B; ON_LINE E C D;
%            ON_LINE F A B; ON_PLINE F C A E; ON_LINE G B E; ON_LINE G C F; ON_LINE H D F; ON_LINE H A E
%          : JGEX goal: SHOW: EQDISTANCE G E F H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (points as constants, each premise a hypothesis, Vampire with only
%            the axioms of its proof) 94 -> 37. Cutting premises makes the conjecture stronger.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 37 -> 21.
fof(c_7_book_lll_l182_5,conjecture,
    ! [D,A,B,C,E,F,G,H] :
      ( ( parallel(D,A,B,C)
        & parallel(D,C,A,B)
        & collinear(D,E,C)
        & collinear(B,F,A)
        & parallel(F,C,A,E)
        & collinear(E,G,B)
        & collinear(F,G,C)
        & collinear(F,H,D)
        & collinear(E,H,A)
        & sameOrientation(A,E,F,C,F,E)
        & sameOrientation(C,D,F,C,E,G)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_equal(H,A)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(F,H) )
     => ( congruent(G,E,F,H) ) ) ).
