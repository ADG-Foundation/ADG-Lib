%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_02 (original name: 6_GDD_FULL/01-20/02.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/02
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $A1$ is the midpoint of $CB$; $B1$ is the midpoint of $CA$; $C1$ is the midpoint of
%            $BA$; $O$ is the circumcenter of $ABC$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $B \neq A1$, $A1 \neq O$, \ldots (4 in all). Then $OA1 \perp B1C1$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/02.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.579 s, urr 1.265 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.252 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.559 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.347 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.391 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.341 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.344 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 17.9 s / 24.0 s; tuned 24-strategy portfolio, 24 cores: 11.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :    8 (   4 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, circumcenter, not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C A1 B1 C1 O; TRIANGLE A B C; MIDPOINT A1 C B; MIDPOINT B1 C A;
%            MIDPOINT C1 B A; TRIANGLE C1 B1 A1; CIRCLE O A B C; LINE O A1
%          : JGEX goal: SHOW: PERPENDICULAR O A1 B1 C1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 44 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 15 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 15 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 8.
fof(c_6_gdd_full_01_20_02,conjecture,
    ! [A1,C,B,B1,A,C1,O] :
      ( ( midpoint(A1,C,B)
        & midpoint(B1,C,A)
        & midpoint(C1,B,A)
        & circumcenter(O,A,B,C)
        & not_collinear(A,B,C)
        & not_equal(B,A1)
        & not_equal(A1,O)
        & not_equal(B1,C1) )
     => ( perpendicular(O,A1,B1,C1) ) ) ).
