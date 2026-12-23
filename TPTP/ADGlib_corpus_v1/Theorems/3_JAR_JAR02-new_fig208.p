%------------------------------------------------------------------------------
% File     : 3_JAR_JAR02-new_fig208 (original name: 3_JAR/JAR02-new/fig208.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 3_JAR/JAR02-new/fig208
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BD = BC$; $AD = AC$; $BE = BC$; $BF = BC$; $E$, $G$, $D$ are collinear; $AG = AD$;
%            $F$, $H$, $C$ are collinear; $AH = AC$. Non-degeneracy: $C$, $D$, $E$ are not collinear, $C$,
%            $D$, $G$ are not collinear, $C$, $E$, $F$ are not collinear, \ldots (8 in all). Then
%            $GH \parallel EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/3_JAR/JAR02-new/fig208.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.536 s, urr 148.449 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.982 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.051 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.346 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.594 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.595 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.947 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.8 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 14.3 s / 7.2 s; tuned 24-strategy portfolio, 24 cores: 9.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   8 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; INTERSECTION_CC D B C A C; ON_CIRCLE E B C;
%            ON_CIRCLE F B C; INTERSECTION_LC G D E A D; INTERSECTION_LC H C F A C
%          : JGEX goal: SHOW: PARALLEL G H E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 26 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 14.
fof(c_3_jar_jar02_new_fig208,conjecture,
    ! [B,D,C,A,E,F,G,H] :
      ( ( congruent(B,D,B,C)
        & congruent(A,D,A,C)
        & congruent(B,E,B,C)
        & congruent(B,F,B,C)
        & collinear(E,G,D)
        & congruent(A,G,A,D)
        & collinear(F,H,C)
        & congruent(A,H,A,C)
        & not_collinear(C,D,E)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,G,H)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(G,H)
        & not_equal(E,F) )
     => ( parallel(G,H,E,F) ) ) ).
