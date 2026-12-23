%------------------------------------------------------------------------------
% File     : 3_JAR_JAR01_-_new_simson (original name: 3_JAR_JAR01_-_new_simson) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 3_JAR_JAR01_-_new_si
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $E$ is the foot of the perpendicular
%            from $D$ to $BC$; $F$ is the foot of the perpendicular from $D$ to $AC$; $G$ is the foot of the
%            perpendicular from $D$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $E \neq B$,
%            $D \neq G$, \ldots (13 in all). Then $F$, $G$, $E$ are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] 3_JAR_JAR01_-_new_simson
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 42.012 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.125 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 16.89 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 19.739 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 8.380 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.428 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.001 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 1.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 45.7 s / 21.5 s; tuned 24-strategy portfolio, 24 cores: 7.6 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   18 (   5 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, foot, not_collinear, not_equal, collinear
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D E F G; CIRCUMCENTER O A B C; ON_CIRCLE D O A; FOOT E D B C;
%            FOOT F D A C; FOOT G D A B
%          : JGEX goal: SHOW: COLLINEAR G E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-19: premises cut from 24 to 23, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 18.
fof(c_3_jar_jar01___new_simson,conjecture,
    ! [O,A,B,C,D,E,F,G] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & foot(E,D,B,C)
        & foot(F,D,A,C)
        & foot(G,D,A,B)
        & not_collinear(A,B,C)
        & not_equal(E,B)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(B,C)
        & not_equal(C,E)
        & not_equal(A,B)
        & not_equal(B,G)
        & not_equal(A,C)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F) )
     => ( collinear(F,G,E) ) ) ).
