%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_26 (original name: 6_GDD_FULL/21-40/26.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/26
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $HA \perp BC$; $HB \perp AC$; $OC$ is the circumcenter of $AHB$; $OA$ is the
%            circumcenter of $BHC$; $OB$ is the circumcenter of $CHA$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $H$ are not collinear, $A$, $C$, $H$ are not collinear, \ldots (11 in all).
%            Then \texttt{similarTrianglesDirectly(A,B,C,OA,OB,OC)}.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/26.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 4.536 s, urr 32.198 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 13.040 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 14.714 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.807 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.727 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.839 s (2026-12-05, after the removal of a redundant premise).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.230 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            86.6 s / 170.8 s; 24 / 48 cores: 4.1 s / 2.1 s; tuned 24-strategy portfolio, 24 cores: 9.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   5 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, circumcenter, not_collinear, not_equal,
%                                      similarTrianglesDirectly
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C H O Oc Oa Ob; TRIANGLE A B C; ORTHOCENTER H A B C; LINE B H;
%            LINE H A; LINE H C; CIRCUMCENTER O A B C; CIRCUMCENTER Oc A H B; CIRCUMCENTER Oa B H C;
%            CIRCUMCENTER Ob C H A; TRIANGLE Oc Oa Ob
%          : JGEX goal: SHOW: SIM_TRIANGLE A B C Oa Ob Oc
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 112 -> 37; proved
%            again with the full ADGlib (24.583 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 37 -> 27.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 27 -> 25.
%          : Premises: 2026-12-05 the premise perpendicular(H,C,A,B) removed: it follows from the others (orthocentre
%            theorem); without it, casc proves the conjecture in 9.8 s, and the premises can be illustrated.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 14.
fof(c_6_gdd_full_21_40_26,conjecture,
    ! [H,A,B,C,OC,OA,OB] :
      ( ( perpendicular(H,A,B,C)
        & perpendicular(H,B,A,C)
        & circumcenter(OC,A,H,B)
        & circumcenter(OA,B,H,C)
        & circumcenter(OB,C,H,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,H)
        & not_collinear(A,C,H)
        & not_collinear(B,C,H)
        & not_equal(A,H)
        & not_equal(B,H)
        & not_equal(OC,OA)
        & not_equal(OC,OB)
        & not_equal(OA,OB)
        & not_equal(B,C)
        & not_equal(A,C) )
     => ( similarTrianglesDirectly(A,B,C,OA,OB,OC) ) ) ).
