%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_more_E013-3 (original name: 6_GDD_FULL/more/E013-3.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/more/E013-3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BD \perp AB$; $AC = AB$; $CD \perp AC$; $AE = AB$; $E$, $F$, $D$ are collinear;
%            $AF = AB$; $G$ is the midpoint of $EF$; $G$, $H$, $C$ are collinear; $AH = AC$. Non-degeneracy:
%            $B$, $C$, $H$ are not collinear, $A \neq B$, $A \neq C$, \ldots (11 in all). Then
%            $EF \parallel BH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/more/E013-3.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 124.391 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 60.742 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 17.711 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 17.35 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.563 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.811 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.260 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.0 s / 2.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 26.9 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   20 (   9 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, midpoint, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; ON_TLINE B D A B; ON_CIRCLE C A B;
%            ON_TLINE C D A C; ON_CIRCLE E A B; ON_LINE F D E; ON_CIRCLE F A B; MIDPOINT G E F;
%            INTERSECTION_LC H C G A C
%          : JGEX goal: SHOW: PARALLEL E F B H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 76.837 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 94 -> 32. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 124.391 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 32 -> 30.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 19.
fof(c_6_gdd_full_more_e013_3,conjecture,
    ! [B,D,A,C,E,F,G,H] :
      ( ( perpendicular(B,D,A,B)
        & congruent(A,C,A,B)
        & perpendicular(C,D,A,C)
        & congruent(A,E,A,B)
        & collinear(E,F,D)
        & congruent(A,F,A,B)
        & midpoint(G,E,F)
        & collinear(G,H,C)
        & congruent(A,H,A,C)
        & not_collinear(B,C,H)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,G)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,G)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(B,H) )
     => ( parallel(E,F,B,H) ) ) ).
