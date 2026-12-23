%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_65 (original name: 6_GDD_FULL/61-80/65.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/65
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $B$, $E$, $A$ are collinear; $EF \parallel BC$;
%            $C$, $F$, $A$ are collinear; $G$ is the circumcenter of $AEF$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $E$, $F$ are not collinear, $E \neq F$, \ldots (4 in all). Then $D$, $A$, $G$
%            are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/65.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.169 s, urr 1.409 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.483 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.199 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.745 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.288 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.394 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.341 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            52.9 s / 52.7 s; 24 / 48 cores: 2.0 s / 1.4 s; tuned 24-strategy portfolio, 24 cores: 2.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :    9 (   5 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, parallel, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; CIRCLE D A B C; ON_LINE E A B;
%            ON_PLINE E F B C; ON_LINE F A C; CIRCLE G A E F
%          : JGEX goal: SHOW: COLLINEAR A G D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 2 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 13 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 7.
fof(c_6_gdd_full_61_80_65,conjecture,
    ! [D,A,B,C,E,F,G] :
      ( ( circumcenter(D,A,B,C)
        & collinear(B,E,A)
        & parallel(E,F,B,C)
        & collinear(C,F,A)
        & circumcenter(G,A,E,F)
        & not_collinear(A,B,C)
        & not_collinear(A,E,F)
        & not_equal(E,F)
        & not_equal(B,C) )
     => ( collinear(D,A,G) ) ) ).
