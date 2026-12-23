%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_104 (original name: 6_GDD_FULL/81-109/104.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/104
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the midpoint of $AB$; $EG = EA$; $GD \perp EG$; $BC \parallel AD$; $D$, $C$,
%            $G$ are collinear; $F$ is the midpoint of $CD$; $H$ is the foot of the perpendicular from $F$ to
%            $AB$. Non-degeneracy: $A$, $G$, $D$ are not collinear, $E$, $G$, $F$ are not collinear, $D$, $F$,
%            $H$ are not collinear, \ldots (14 in all). Order and orientation: $E$ lies between $A$ and $B$
%            exactly when $F$ lies between $C$ and $D$. Then $CH \perp DH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/104.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 83.796 s, urr 446.55 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 24.840 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 57.442 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 74.585 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.139 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.037 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.146 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.6 s / 2.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 158.4 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   22 (   7 main;   14 non-degeneracy;    1 order/orientation)
%            Predicates used         : midpoint, congruent, perpendicular, parallel, collinear, sameBetweenness,
%                                      foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B E G D C F H; LINE A B; MIDPOINT E A B; CIRCLE E A; ON_CIRCLE G E A;
%            LINE E G; ON_TLINE G D E G; LINE A D; ON_PLINE B C A D; ON_LINE C G D; MIDPOINT F C D;
%            FOOT H F A B
%          : JGEX goal: SHOW: PERPENDICULAR C H D H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 85 -> 32. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 44.692 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 38 axioms used) 32 -> 32.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 32 -> 31.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 31 -> 21.
fof(c_6_gdd_full_81_109_104_needed_axioms,conjecture,
    ! [E,A,B,G,D,C,F,H] :
      ( ( midpoint(E,A,B)
        & congruent(E,G,E,A)
        & perpendicular(G,D,E,G)
        & parallel(B,C,A,D)
        & collinear(D,C,G)
        & midpoint(F,C,D)
        & sameBetweenness(A,E,B,C,F,D)
        & foot(H,F,A,B)
        & not_collinear(A,G,D)
        & not_collinear(E,G,F)
        & not_collinear(D,F,H)
        & not_equal(H,A)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(G,D)
        & not_equal(G,H)
        & not_equal(D,C)
        & not_equal(C,H)
        & not_equal(D,H) )
     => ( perpendicular(C,H,D,H) ) ) ).
