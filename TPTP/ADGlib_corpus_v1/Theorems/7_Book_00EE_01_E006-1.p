%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E006-1 (original name: 7_Book/00EE/01/E006-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E006-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \parallel BC$; $DC \parallel AB$; $E$ is the midpoint of $CD$; $F$ is the
%            midpoint of $BA$; $C$, $G$, $A$ are collinear; $F$, $G$, $D$ are collinear; $E$, $H$, $B$ are
%            collinear; $C$, $H$, $A$ are collinear. Non-degeneracy: $A$, $B$, $D$ are not collinear, $A$,
%            $B$, $H$ are not collinear, $G \neq A$, \ldots (10 in all). Order and orientation: $BDE$ and
%            $BFD$ have the same orientation. Then $AG = GH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E006-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 60.442 s, urr 156.67 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 37.469 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 40.679 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 146.138 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 22.301 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 64.321 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 77.393 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (   8 main;   10 non-degeneracy;    1 order/orientation)
%            Predicates used         : parallel, midpoint, collinear, sameOrientation, not_collinear,
%                                      not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; ON_PLINE D A B C; ON_PLINE D C A B; MIDPOINT E C D;
%            MIDPOINT F B A; ON_LINE G A C; ON_LINE G D F; ON_LINE H B E; ON_LINE H A C
%          : JGEX goal: SHOW: EQDISTANCE A G G H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 91 -> 38. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 141.231 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 33 axioms used) 38 -> 34.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 34 -> 30.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 19.
fof(c_7_book_00ee_01_e006_1_needed_axioms,conjecture,
    ! [D,A,B,C,E,F,G,H] :
      ( ( parallel(D,A,B,C)
        & parallel(D,C,A,B)
        & midpoint(E,C,D)
        & midpoint(F,B,A)
        & collinear(C,G,A)
        & collinear(F,G,D)
        & collinear(E,H,B)
        & collinear(C,H,A)
        & sameOrientation(B,D,E,B,F,D)
        & not_collinear(A,B,D)
        & not_collinear(A,B,H)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(F,G)
        & not_equal(G,H) )
     => ( congruent(A,G,G,H) ) ) ).
