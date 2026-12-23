%------------------------------------------------------------------------------
% File     : Other_ndgTest_73 (original name: Other/ndgTest/73.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/ndgTest/73
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $DE = DA$; $G$, $H$, $E$ are collinear; $DH = DE$;
%            $F$ is the foot of the perpendicular from $E$ to $AC$; $G$ is the foot of the perpendicular from
%            $E$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $C$, $E$ are not collinear,
%            $A$, $E$, $G$ are not collinear, \ldots (10 in all). Then $GF \parallel HC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/ndgTest/73.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 39.337 s, urr 298.661 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.621 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 9.781 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 10.171 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.958 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.120 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.368 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 57.0 s / 27.8 s; tuned 24-strategy portfolio, 24 cores: 25.4 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   6 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, foot, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE D A B C; ON_CIRCLE E D A; FOOT F E A C;
%            FOOT G E A B; INTERSECTION_LC H E G D E
%          : JGEX goal: SHOW: PARALLEL G F H C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 91 -> 24. Cutting
%            premises makes the conjecture stronger.
%          : 2026-11-19: premises cut from 24 to 22, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 22 -> 19.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 16.
fof(other_ndgtest_73,conjecture,
    ! [D,A,B,C,E,G,H,F] :
      ( ( circumcenter(D,A,B,C)
        & congruent(D,E,D,A)
        & collinear(G,H,E)
        & congruent(D,H,D,E)
        & foot(F,E,A,C)
        & foot(G,E,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,C,E)
        & not_collinear(A,E,G)
        & not_equal(F,A)
        & not_equal(H,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(C,H)
        & not_equal(E,F)
        & not_equal(F,G) )
     => ( parallel(G,F,H,C) ) ) ).
