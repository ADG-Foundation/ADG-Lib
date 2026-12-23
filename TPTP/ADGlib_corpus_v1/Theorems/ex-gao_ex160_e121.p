%------------------------------------------------------------------------------
% File     : ex-gao_ex160_e121 (original name: ex-gao/ex160/e121.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/e121
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC \perp AB$; $D$ is the midpoint of $BA$; $CE = CA$; $E$, $F$, $D$ are collinear;
%            $CF = CA$; $CG = CF$; $B$, $G$, $F$ are collinear; $E$, $H$, $B$ are collinear; $CH = CA$.
%            Non-degeneracy: $A$, $D$, $F$ are not collinear, $A$, $E$, $F$ are not collinear, $E$, $F$, $G$
%            are not collinear, \ldots (7 in all). Order and orientation: $BDE$ and $BDF$ have the same
%            orientation. Then $AB \parallel GH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/e121.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 270.061 s, urr 52.101 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 138.222 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 173.87 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 111.491 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 52.267 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 65.308 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 80.338 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.4 s / 2.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 26.7 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (   9 main;    7 non-degeneracy;    1 order/orientation)
%            Predicates used         : perpendicular, midpoint, congruent, collinear, sameOrientation,
%                                      not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; LINE A B; ON_TLINE A C A B; CIRCLE C A;
%            MIDPOINT D B A; ON_CIRCLE E C A; LINE D E; ON_LINE F D E; ON_CIRCLE F C A; LINE B E; LINE B F;
%            ON_CIRCLE G C F; ON_LINE G F B; ON_LINE H B E; ON_CIRCLE H C A; LINE G H; LINE A H
%          : JGEX goal: SHOW: PARALLEL A B G H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 90
%            most used axioms: 98 -> 37; proved again with the full ADGlib (32.110 s). Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-19: premises cut from 37 to 36, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 36 -> 34.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 34 -> 17.
fof(ex_gao_ex160_e121,conjecture,
    ! [A,C,B,D,E,F,G,H] :
      ( ( perpendicular(A,C,A,B)
        & midpoint(D,B,A)
        & congruent(C,E,C,A)
        & collinear(E,F,D)
        & congruent(C,F,C,A)
        & congruent(C,G,C,F)
        & collinear(B,G,F)
        & collinear(E,H,B)
        & congruent(C,H,C,A)
        & sameOrientation(B,D,E,B,D,F)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(E,F,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(E,H)
        & not_equal(G,H) )
     => ( parallel(A,B,G,H) ) ) ).
