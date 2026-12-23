%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_47 (original name: 6_GDD_FULL/41-60/47.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/47
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $UA \perp BD$; $UD \perp AB$;
%            $VA \perp CD$; $VD \perp AC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $D$, $U$ are
%            not collinear, $D$, $U$, $V$ are not collinear, \ldots (11 in all). Then $V$, $A$, $U$, $D$ are
%            concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/47.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.732 s, urr 39.811 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.662 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.849 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.259 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.597 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.543 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.799 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 24.1 s / 24.8 s; tuned 24-strategy portfolio, 24 cores: 2.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   6 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, perpendicular, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D U V; CIRCLE O A B C; ON_CIRCLE D O A; ORTHOCENTER U A B D;
%            ORTHOCENTER V A C D
%          : JGEX goal: SHOW: CYCLIC A U D V
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 5 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 14 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 13.
fof(c_6_gdd_full_41_60_47,conjecture,
    ! [O,A,B,C,D,U,V] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & perpendicular(U,A,B,D)
        & perpendicular(U,D,A,B)
        & perpendicular(V,A,C,D)
        & perpendicular(V,D,A,C)
        & not_collinear(A,B,C)
        & not_collinear(A,D,U)
        & not_collinear(D,U,V)
        & not_equal(A,V)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(D,V)
        & not_equal(U,A)
        & not_equal(U,D)
        & not_equal(A,B)
        & not_equal(A,C) )
     => ( concyclic(V,A,U,D) ) ) ).
