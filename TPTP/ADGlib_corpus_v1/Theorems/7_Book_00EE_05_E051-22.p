%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-22 (original name: 7_Book/00EE/05/E051-22.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-22
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $BD \perp AB$; $D$, $E$, $A$ are collinear; $CE = AC$;
%            $EF \parallel AB$; $CF = CE$; $G$ is the foot of the perpendicular from $D$ to $AF$.
%            Non-degeneracy: $A$, $B$, $D$ are not collinear, $A$, $B$, $G$ are not collinear, $A$, $D$, $G$
%            are not collinear, \ldots (10 in all). Then $AF = FG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-22.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 107.242 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 60.415 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 26.31 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 118.547 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.631 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.733 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.618 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 23.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, perpendicular, collinear, congruent, parallel, foot,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE A B; MIDPOINT C B A; ON_TLINE B D A B; LINE D A;
%            ON_LINE E A D; ON_RCIRCLE E C A C; ON_PLINE E F A B; ON_CIRCLE F C E; LINE A F; FOOT G D A F
%          : JGEX goal: SHOW: EQDISTANCE A F F G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 63 -> 24. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 238.263 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 35 axioms used) 24 -> 24.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 24 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 16.
fof(c_7_book_00ee_05_e051_22_needed_axioms,conjecture,
    ! [C,B,A,D,E,F,G] :
      ( ( midpoint(C,B,A)
        & perpendicular(B,D,A,B)
        & collinear(D,E,A)
        & congruent(C,E,A,C)
        & parallel(E,F,A,B)
        & congruent(C,F,C,E)
        & foot(G,D,A,F)
        & not_collinear(A,B,D)
        & not_collinear(A,B,G)
        & not_collinear(A,D,G)
        & not_equal(E,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(E,F)
        & not_equal(F,G)
        & not_equal(B,D) )
     => ( congruent(A,F,F,G) ) ) ).
