%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_52 (original name: 6_GDD_FULL/41-60/52.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/52
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $EC \perp ED$; $O$ is the midpoint of $DC$; $CA \perp CD$; $EA \perp EO$; $A$, $F$,
%            $C$ are collinear; $E$, $F$, $D$ are collinear. Non-degeneracy: $E$, $A$, $F$ are not collinear,
%            $C \neq D$, $C \neq E$, \ldots (7 in all). Then $AE = AF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/52.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.293 s, urr 11.776 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.483 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.281 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.027 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.105 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.206 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.153 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 158.1 s / 95.7 s; tuned 24-strategy portfolio, 24 cores: 8.3 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   6 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, midpoint, collinear, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT C D E O A F; R_TRIANGLE E C D; MIDPOINT O D C; LINE E O;
%            ON_TLINE C A C D; ON_TLINE E A E O; ON_LINE F C A; ON_LINE F D E
%          : JGEX goal: SHOW: EQDISTANCE A E A F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 18 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 18 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 12.
fof(c_6_gdd_full_41_60_52,conjecture,
    ! [E,C,D,O,A,F] :
      ( ( perpendicular(E,C,E,D)
        & midpoint(O,D,C)
        & perpendicular(C,A,C,D)
        & perpendicular(E,A,E,O)
        & collinear(A,F,C)
        & collinear(E,F,D)
        & not_collinear(E,A,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,A)
        & not_equal(D,E)
        & not_equal(E,O)
        & not_equal(E,A) )
     => ( congruent(A,E,A,F) ) ) ).
