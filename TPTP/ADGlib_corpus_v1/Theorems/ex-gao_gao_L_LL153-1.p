%------------------------------------------------------------------------------
% File     : ex-gao_gao_L_LL153-1 (original name: ex-gao/gao/L/LL153-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/L/LL153-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $G$ is the midpoint of $CB$; $H$ is the midpoint of $EF$; $E$ is the foot of the
%            perpendicular from $C$ to $AD$; $F$ is the foot of the perpendicular from $B$ to $AD$.
%            Non-degeneracy: $A \neq D$, $B \neq C$, $B \neq F$, \ldots (8 in all). Order and orientation: $G$
%            lies between $B$ and $C$ exactly when $H$ lies between $E$ and $F$. Then $GE = GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/L/LL153-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.728 s, urr 1.546 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.662 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.703 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.579 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.547 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.545 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.647 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            198.4 s / 196.4 s; 24 / 48 cores: 7.2 s / 3.3 s; tuned 24-strategy portfolio, 24 cores: 3.1 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   13 (   4 main;    8 non-degeneracy;    1 order/orientation)
%            Predicates used         : midpoint, sameBetweenness, foot, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; FOOT E C A D; FOOT F B A D; MIDPOINT G C B;
%            MIDPOINT H E F
%          : JGEX goal: SHOW: EQDISTANCE G E G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 79 -> 17; proved
%            again with the full ADGlib (41.238 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 17 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 13.
fof(ex_gao_gao_l_ll153_1,conjecture,
    ! [G,C,B,H,E,F,A,D] :
      ( ( midpoint(G,C,B)
        & midpoint(H,E,F)
        & sameBetweenness(B,G,C,E,H,F)
        & foot(E,C,A,D)
        & foot(F,B,A,D)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,E)
        & not_equal(E,F)
        & not_equal(E,H)
        & not_equal(G,H) )
     => ( congruent(G,E,G,F) ) ) ).
