%------------------------------------------------------------------------------
% File     : 3_JAR_JAR02-new_fig211 (original name: 3_JAR/JAR02-new/fig211.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 3_JAR/JAR02-new/fig211
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $DE = DA$; $F$ is the foot of the perpendicular
%            from $E$ to $AB$; $G$ is the foot of the perpendicular from $E$ to $BC$; $H$ is the foot of the
%            perpendicular from $E$ to $AC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $B$, $E$, $G$
%            are not collinear, $E$, $G$, $H$ are not collinear, \ldots (11 in all). Then $H$, $F$, $G$ are
%            collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/3_JAR/JAR02-new/fig211.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 22.001 s, urr 200.616 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 8.108 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 16.749 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 14.472 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.464 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.727 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.458 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 43.5 s / 28.0 s; tuned 24-strategy portfolio, 24 cores: 17.0 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   5 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, foot, not_collinear, not_equal, collinear
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCUMCENTER D A B C; ON_CIRCLE E D A; FOOT F E A B;
%            FOOT G E B C; FOOT H E A C
%          : JGEX goal: SHOW: COLLINEAR F G H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 89 -> 31; proved
%            again with the full ADGlib (330.233 s). Cutting premises makes the conjecture stronger.
%          : 2026-11-18: premises cut from 31 to 26, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 26 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 16.
fof(c_3_jar_jar02_new_fig211,conjecture,
    ! [D,A,B,C,E,F,G,H] :
      ( ( circumcenter(D,A,B,C)
        & congruent(D,E,D,A)
        & foot(F,E,A,B)
        & foot(G,E,B,C)
        & foot(H,E,A,C)
        & not_collinear(A,B,C)
        & not_collinear(B,E,G)
        & not_collinear(E,G,H)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(E,F)
        & not_equal(F,G) )
     => ( collinear(H,F,G) ) ) ).
