%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_e11aux (original name: ex-gao/ex160/4/e11aux.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/e11aux
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = DB$; $E$ is the midpoint of $DA$; $F$ is the midpoint of $CB$; $C$, $G$, $A$
%            are collinear; $F$, $G$, $E$ are collinear; $D$, $H$, $B$ are collinear; $F$, $H$, $E$ are
%            collinear; $D$, $I$, $B$ are collinear; $C$, $I$, $A$ are collinear; $K$ is the midpoint of $DC$.
%            Non-degeneracy: $C$, $F$, $K$ are not collinear, $D$, $E$, $K$ are not collinear, $E$, $F$, $K$
%            are not collinear, \ldots (10 in all). Then $GI = IH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/e11aux.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 73.909 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 75.833 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 48.94 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 39.135 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 25.444 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 13.739 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 13.872 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.7 s / 3.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 5.2 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   20 (  10 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, midpoint, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J K; QUADRANGLE A B C D; LINE D B; LINE A C;
%            EQDISTANCE A C D B; MIDPOINT E D A; MIDPOINT F C B; LINE E F; ON_LINE G A C; ON_LINE G E F;
%            ON_LINE H B D; ON_LINE H E F; ON_LINE I B D; ON_LINE I A C; MIDPOINT J B A; MIDPOINT K D C
%          : JGEX goal: SHOW: EQDISTANCE G I I H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 218 -> 37. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 47.215 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 23 axioms used) 37 -> 34.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 34 -> 32.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 32 -> 20.
fof(ex_gao_ex160_4_e11aux_needed_axioms,conjecture,
    ! [A,C,D,B,E,F,G,H,I,K] :
      ( ( congruent(A,C,D,B)
        & midpoint(E,D,A)
        & midpoint(F,C,B)
        & collinear(C,G,A)
        & collinear(F,G,E)
        & collinear(D,H,B)
        & collinear(F,H,E)
        & collinear(D,I,B)
        & collinear(C,I,A)
        & midpoint(K,D,C)
        & not_collinear(C,F,K)
        & not_collinear(D,E,K)
        & not_collinear(E,F,K)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(H,I) )
     => ( congruent(G,I,I,H) ) ) ).
