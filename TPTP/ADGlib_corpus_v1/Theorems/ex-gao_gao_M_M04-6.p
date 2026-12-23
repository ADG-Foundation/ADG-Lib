%------------------------------------------------------------------------------
% File     : ex-gao_gao_M_M04-6 (original name: ex-gao/gao/M/M04-6.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/M/M04-6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CB \perp BA$; $CB = BA$; $DA \perp AB$; $DA = AB$; $C$, $E$, $D$ are collinear; $B$,
%            $F$, $A$ are collinear; $D$, $G$, $A$ are collinear; $C$, $I$, $B$ are collinear; $H$, $I$, $G$
%            are collinear; $H$ is the foot of the perpendicular from $G$ to $EF$. Non-degeneracy: $B$, $F$,
%            $H$ are not collinear, $C$, $D$, $H$ are not collinear, $C$, $E$, $H$ are not collinear, \ldots
%            (14 in all). Order and orientation: $ABC$ and $ACD$ have the same orientation. Then $GI = FE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/M/M04-6.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 227.09 s (43 premises, 2026-11-23).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 116.375 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 186.333 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 432.3 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 220.146 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 203.076 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 204.086 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.0 s / 2.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   25 (  10 main;   14 non-degeneracy;    1 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, sameOrientation, foot, not_collinear,
%                                      not_equal
%
% Comments : Moved from Theorems to Unknown/vampire_proved_in_parts on 2026-11-21: no proof with the current axioms
%            (after the 2026-11-19 changes).
%          : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; NSQUARE C B A; PSQUARE D A B; ON_LINE E D C;
%            ON_LINE F A B; ON_LINE G A D; FOOT H G E F; ON_LINE I B C; ON_LINE I G H
%          : JGEX goal: SHOW: EQDISTANCE G I F E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 127 -> 43. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 227.09 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 42 axioms used) 43 -> 42.
%          : 2026-11-25 the premise not_collinear(B,H,I) restored (43 premises): the cut version (42) was not
%            proved as a whole (casc 1000 s and urr 1000 s on the server; own axioms 300 s on a laptop).
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 43 -> 42.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 42 -> 25.
fof(ex_gao_gao_m_m04_6_needed_axioms,conjecture,
    ! [C,B,A,D,E,F,G,I,H] :
      ( ( perpendicular(C,B,B,A)
        & congruent(C,B,B,A)
        & perpendicular(D,A,A,B)
        & congruent(D,A,A,B)
        & collinear(C,E,D)
        & collinear(B,F,A)
        & collinear(D,G,A)
        & collinear(C,I,B)
        & collinear(H,I,G)
        & sameOrientation(A,B,C,A,C,D)
        & foot(H,G,E,F)
        & not_collinear(B,F,H)
        & not_collinear(C,D,H)
        & not_collinear(C,E,H)
        & not_collinear(D,E,G)
        & not_collinear(E,F,I)
        & not_equal(I,B)
        & not_equal(I,G)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,I)
        & not_equal(E,F)
        & not_equal(G,H)
        & not_equal(H,I) )
     => ( congruent(G,I,F,E) ) ) ).
