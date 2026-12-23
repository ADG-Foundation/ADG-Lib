%------------------------------------------------------------------------------
% File     : ex-gao_ex160_e120 (original name: ex-gao/ex160/e120.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/e120
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AE \perp AB$; $BF \perp AB$; $C$ is the midpoint of $BA$; $CD = CA$; $DE \perp CD$;
%            $E$, $F$, $D$ are collinear; $E$, $G$, $B$ are collinear; $F$, $G$, $A$ are collinear.
%            Non-degeneracy: $A$, $D$, $E$ are not collinear, $A$, $E$, $G$ are not collinear, $B$, $D$, $F$
%            are not collinear, \ldots (11 in all). Order and orientation: $BEF$ and $DGE$ have the same
%            orientation; \ldots (2 in all). Then $DG \parallel AE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/e120.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 156.08 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 301.356 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 480.63 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 93.072 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 130.339 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 40.131 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 40.769 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 57.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   21 (   8 main;   11 non-degeneracy;    2 order/orientation)
%            Predicates used         : perpendicular, midpoint, congruent, collinear, sameOrientation,
%                                      sameBetweenness, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE A B; ON_TLINE A E A B; ON_TLINE B F A B;
%            MIDPOINT C B A; CIRCLE C A; ON_CIRCLE D C A; LINE C D; ON_TLINE D E C D; ON_LINE F D E; LINE E B;
%            LINE A F; ON_LINE G B E; ON_LINE G A F; LINE D G
%          : JGEX goal: SHOW: PARALLEL D G A E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 64 -> 33. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 109.584 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 38 axioms used) 33 -> 31.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 31 -> 20.
fof(ex_gao_ex160_e120_needed_axioms,conjecture,
    ! [A,E,B,F,C,D,G] :
      ( ( perpendicular(A,E,A,B)
        & perpendicular(B,F,A,B)
        & midpoint(C,B,A)
        & congruent(C,D,C,A)
        & perpendicular(D,E,C,D)
        & collinear(E,F,D)
        & collinear(E,G,B)
        & collinear(F,G,A)
        & sameOrientation(B,E,F,D,G,E)
        & sameBetweenness(E,D,F,B,G,E)
        & not_collinear(A,D,E)
        & not_collinear(A,E,G)
        & not_collinear(B,D,F)
        & not_equal(G,B)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(F,G)
        & not_equal(D,G) )
     => ( parallel(D,G,A,E) ) ) ).
