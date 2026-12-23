%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_27 (original name: 6_GDD_FULL/21-40/27.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/27
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $HA \perp BC$; $HB \perp AC$; $OA$ is the circumcenter of $BHC$; $OB$ is the
%            circumcenter of $CHA$. Non-degeneracy: $A$, $C$, $H$ are not collinear, $B$, $C$, $H$ are not
%            collinear, $H$, $OA$, $OB$ are not collinear, \ldots (7 in all). Then $HOA = HOB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/27.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.262 s, urr 15.967 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.413 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.281 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.257 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.564 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.769 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.360 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 10.9 s / 11.0 s; tuned 24-strategy portfolio, 24 cores: 8.2 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   4 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, circumcenter, not_collinear, congruent, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C H O Oc Oa Ob; TRIANGLE A B C; ORTHOCENTER H A B C; LINE B H;
%            LINE H A; LINE H C; CIRCUMCENTER O A B C; CIRCUMCENTER Oc A H B; CIRCUMCENTER Oa B H C;
%            CIRCUMCENTER Ob C H A; TRIANGLE Oc Oa Ob; LINE H Oc; LINE H Ob; LINE H Oa
%          : JGEX goal: SHOW: EQDISTANCE H Oa H Ob
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 19 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 7.
fof(c_6_gdd_full_21_40_27,conjecture,
    ! [H,A,B,C,OA,OB] :
      ( ( perpendicular(H,A,B,C)
        & perpendicular(H,B,A,C)
        & circumcenter(OA,B,H,C)
        & circumcenter(OB,C,H,A)
        & not_collinear(A,C,H)
        & not_collinear(B,C,H)
        & not_collinear(H,OA,OB)
        & not_equal(H,A)
        & not_equal(B,C)
        & not_equal(H,B)
        & not_equal(A,C) )
     => ( congruent(H,OA,H,OB) ) ) ).
