%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_51 (original name: 6_GDD_FULL/41-60/51.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/51
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $BD \perp AC$; $OD = OA$; $OE = OD$; $O$, $E$, $D$
%            are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $E \neq D$, $A \neq C$, \ldots (5
%            in all). Then $BE \parallel AC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/51.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.625 s, urr 3 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.763 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.83 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.897 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.496 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.545 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.696 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            120.5 s / 114.0 s; 24 / 48 cores: 4.5 s / 4.6 s; tuned 24-strategy portfolio, 24 cores: 1.6 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   10 (   5 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, perpendicular, congruent, collinear, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D E; TRIANGLE A B C; CIRCLE O A B C; ON_TLINE B D A C;
%            ON_CIRCLE D O A; LINE D O; ON_CIRCLE E O D; ON_LINE E D O; LINE A E
%          : JGEX goal: SHOW: PARALLEL B E A C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 15 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 15 -> 13.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 10.
fof(c_6_gdd_full_41_60_51,conjecture,
    ! [O,A,B,C,D,E] :
      ( ( circumcenter(O,A,B,C)
        & perpendicular(B,D,A,C)
        & congruent(O,D,O,A)
        & congruent(O,E,O,D)
        & collinear(O,E,D)
        & not_collinear(A,B,C)
        & not_equal(E,D)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(B,E) )
     => ( parallel(B,E,A,C) ) ) ).
