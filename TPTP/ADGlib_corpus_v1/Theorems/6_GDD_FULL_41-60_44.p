%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_44 (original name: 6_GDD_FULL/41-60/44.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/44
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $AA1 \perp AB$; $D$, $A1$, $C$ are
%            collinear; $CC1 \perp CD$; $B$, $C1$, $A$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $C$, $A1$, $C1$ are not collinear, $C1 \neq A$, \ldots (9 in all). Then
%            $DB \parallel A1C1$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/44.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 18.809 s, urr 126.573 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.738 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.351 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 13.693 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.374 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.324 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.547 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 81.9 s / 41.2 s; tuned 24-strategy portfolio, 24 cores: 8.4 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, perpendicular, collinear, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D A1 C1; CIRCLE O A B C; ON_CIRCLE D O A; LINE A B; LINE B C;
%            LINE C D; LINE D A; ON_TLINE A A1 A B; ON_LINE A1 C D; ON_TLINE C C1 C D; ON_LINE C1 A B
%          : JGEX goal: SHOW: PARALLEL D B A1 C1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 20 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 14.
fof(c_6_gdd_full_41_60_44,conjecture,
    ! [O,A,B,C,D,A1,C1] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & perpendicular(A,A1,A,B)
        & collinear(D,A1,C)
        & perpendicular(C,C1,C,D)
        & collinear(B,C1,A)
        & not_collinear(A,B,C)
        & not_collinear(C,A1,C1)
        & not_equal(C1,A)
        & not_equal(A,B)
        & not_equal(A,A1)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,C1)
        & not_equal(A1,C1) )
     => ( parallel(D,B,A1,C1) ) ) ).
