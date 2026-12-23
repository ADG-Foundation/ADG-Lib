%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_14 (original name: 6_GDD_FULL/01-20/14.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/14
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $AD = AC$; $D$, $E$, $C$ are collinear; $BE = BC$; $E$, $F$, $B$ are
%            collinear; $BF = BC$; $AG = AC$; $BG = BC$. Non-degeneracy: $C$, $E$, $G$ are not collinear,
%            $A \neq C$, $B \neq C$, \ldots (7 in all). Then $G$, $D$, $F$ are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/14.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 12.185 s, urr 18.821 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.496 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.484 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.486 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.615 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.208 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.206 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            114.5 s / 114.2 s; 24 / 48 cores: 15.2 s / 7.0 s; tuned 24-strategy portfolio, 24 cores: 3.6 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   8 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; R_TRIANGLE C A B; CIRCLE A C; CIRCLE B C;
%            ON_CIRCLE D A C; INTERSECTION_LC E C D B C; INTERSECTION_LC F B E B C; INTERSECTION_CC G A C B C
%          : JGEX goal: SHOW: COLLINEAR D F G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 23 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 15.
fof(c_6_gdd_full_01_20_14,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( perpendicular(C,A,C,B)
        & congruent(A,D,A,C)
        & collinear(D,E,C)
        & congruent(B,E,B,C)
        & collinear(E,F,B)
        & congruent(B,F,B,C)
        & congruent(A,G,A,C)
        & congruent(B,G,B,C)
        & not_collinear(C,E,G)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(F,G) )
     => ( collinear(G,D,F) ) ) ).
