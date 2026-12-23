%------------------------------------------------------------------------------
% File     : Other_ndgTest_90 (original name: Other/ndgTest/90.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/ndgTest/90
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $GD \perp AB$; $FD \perp AC$; $G$, $C1$,
%            $D$ are collinear; $OC1 = OD$; $F$, $B1$, $D$ are collinear; $OB1 = OD$. Non-degeneracy: $A$,
%            $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $C1 \neq D$, \ldots (11 in all).
%            Then $C1C \parallel B1B$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/ndgTest/90.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.32 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.301 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.395 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.675 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.939 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.784 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.894 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.0 s / 2.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 19.3 s / 22.9 s; tuned 24-strategy portfolio, 24 cores: 1.9 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   19 (   8 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, perpendicular, collinear, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D G F C1 B1; CIRCLE O A B C; ON_CIRCLE D O A; FOOT G D A B;
%            FOOT F D A C; INTERSECTION_LC C1 D G O D; INTERSECTION_LC B1 D F O D
%          : JGEX goal: SHOW: PARALLEL C1 C B1 B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-18: premises cut from 27 to 25, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 25 -> 22.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 17.
fof(other_ndgtest_90,conjecture,
    ! [O,A,B,C,D,G,F,C1,B1] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & perpendicular(G,D,A,B)
        & perpendicular(F,D,A,C)
        & collinear(G,C1,D)
        & congruent(O,C1,O,D)
        & collinear(F,B1,D)
        & congruent(O,B1,O,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_equal(C1,D)
        & not_equal(B1,D)
        & not_equal(A,C1)
        & not_equal(B,B1)
        & not_equal(C,C1)
        & not_equal(D,G)
        & not_equal(D,F)
        & not_equal(A,B)
        & not_equal(A,C) )
     => ( parallel(C1,C,B1,B) ) ) ).
