%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_36 (original name: 6_GDD_FULL/21-40/36.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/36
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $DC \perp AB$; $EB \perp AC$; $D$, $H$, $C$ are
%            collinear; $E$, $H$, $B$ are collinear; $O1$ is the circumcenter of $AHB$. Non-degeneracy: $A$,
%            $B$, $C$ are not collinear, $A$, $B$, $H$ are not collinear, $H \neq C$, \ldots (9 in all). Then
%            $\angle[AO1,AB] = \angle[AB,AO]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/36.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.652 s, urr 2.398 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.661 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.974 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.099 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.687 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.798 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.696 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.7 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            55.9 s / 20.6 s; 24 / 48 cores: 1.8 s / 1.5 s; tuned 24-strategy portfolio, 24 cores: 1.1 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, perpendicular, collinear, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D E H O1; TRIANGLE A B C; CIRCLE O A B C; FOOT D C A B;
%            FOOT E B A C; ON_LINE H C D; ON_LINE H B E; CIRCLE O1 A H B; LINE O O1
%          : JGEX goal: SHOW: EQANGLE O1 A B B A O
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 20 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 13.
fof(c_6_gdd_full_21_40_36,conjecture,
    ! [O,A,B,C,D,E,H,O1] :
      ( ( circumcenter(O,A,B,C)
        & perpendicular(D,C,A,B)
        & perpendicular(E,B,A,C)
        & collinear(D,H,C)
        & collinear(E,H,B)
        & circumcenter(O1,A,H,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,H)
        & not_equal(H,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(A,O1)
        & not_equal(A,O) )
     => ( fullAngle(A,O1,A,B) = fullAngle(A,B,A,O) ) ) ).
