%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_73 (original name: 6_GDD_FULL/61-80/73.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/73
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $DE = DA$; $DH = DE$; $G$, $H$, $E$ are collinear;
%            $F$ is the foot of the perpendicular from $E$ to $AC$; $G$ is the foot of the perpendicular from
%            $E$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $C$, $H$ are not collinear,
%            $A$, $E$, $H$ are not collinear, \ldots (10 in all). Then $GF \parallel HC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/73.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 70.916 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.516 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 10.536 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 9.718 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.038 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.935 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.986 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 14.0 s / 9.3 s; tuned 24-strategy portfolio, 24 cores: 7.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   6 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, foot, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; CIRCLE D A B C; ON_CIRCLE E D A;
%            FOOT F E A C; FOOT G E A B; ON_CIRCLE H D E; ON_LINE H E G
%          : JGEX goal: SHOW: PARALLEL G F H C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 2 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 26 -> 25.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 25 -> 24.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 24 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 14.
fof(c_6_gdd_full_61_80_73,conjecture,
    ! [D,A,B,C,E,H,G,F] :
      ( ( circumcenter(D,A,B,C)
        & congruent(D,E,D,A)
        & congruent(D,H,D,E)
        & collinear(G,H,E)
        & foot(F,E,A,C)
        & foot(G,E,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,C,H)
        & not_collinear(A,E,H)
        & not_collinear(E,F,G)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(G,F)
        & not_equal(H,C) )
     => ( parallel(G,F,H,C) ) ) ).
