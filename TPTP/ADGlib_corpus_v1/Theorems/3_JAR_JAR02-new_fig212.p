%------------------------------------------------------------------------------
% File     : 3_JAR_JAR02-new_fig212 (original name: 3_JAR/JAR02-new/fig212.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 3_JAR/JAR02-new/fig212
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DC \parallel AB$; $E$ is the foot of the perpendicular from $D$ to $AC$; $F$ is the
%            foot of the perpendicular from $B$ to $AC$; $G$ is the foot of the perpendicular from $C$ to
%            $BD$; $H$ is the foot of the perpendicular from $A$ to $BD$. Non-degeneracy: $B$, $F$, $H$ are
%            not collinear, $C$, $E$, $G$ are not collinear, $F \neq A$, \ldots (12 in all). Then
%            $GE \parallel HF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/3_JAR/JAR02-new/fig212.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 55.998 s, urr 36.404 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.055 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.407 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.498 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.586 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.590 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.532 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 36.1 s; tuned 24-strategy portfolio, 24 cores: 10.1 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (   5 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; INTERSECTION_PP D C A B A B C; FOOT E D A C;
%            FOOT F B A C; FOOT G C B D; FOOT H A B D
%          : JGEX goal: SHOW: PARALLEL G E H F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 25 -> 23.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 23 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 15.
fof(c_3_jar_jar02_new_fig212,conjecture,
    ! [D,C,A,B,E,F,G,H] :
      ( ( parallel(D,C,A,B)
        & foot(E,D,A,C)
        & foot(F,B,A,C)
        & foot(G,C,B,D)
        & foot(H,A,B,D)
        & not_collinear(B,F,H)
        & not_collinear(C,E,G)
        & not_equal(F,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,H)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(D,G)
        & not_equal(G,E)
        & not_equal(H,F) )
     => ( parallel(G,E,H,F) ) ) ).
