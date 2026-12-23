%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_05 (original name: 6_GDD_FULL/01-20/05.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/05
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $HA \perp BC$; $O$ is the circumcenter of $ABC$; $C1$ is the circumcenter of $ABH$;
%            $B1$ is the circumcenter of $AHC$; $A1$ is the circumcenter of $BHC$. Non-degeneracy: $A$, $B$,
%            $C$ are not collinear, $A$, $B$, $H$ are not collinear, $A$, $C$, $H$ are not collinear, \ldots
%            (8 in all). Then $A1O \perp B1C1$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/05.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.883 s, urr 112.049 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.796 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.03 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.73 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.567 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.665 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.228 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            81.6 s / 80.6 s; 24 / 48 cores: 2.9 s / 1.4 s; tuned 24-strategy portfolio, 24 cores: 3.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   13 (   5 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, circumcenter, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C H O C1 B1 A1; TRIANGLE A B C; ORTHOCENTER H A B C;
%            CIRCUMCENTER O A B C; CIRCUMCENTER C1 A B H; CIRCUMCENTER B1 A H C; CIRCUMCENTER A1 B H C;
%            LINE B1 C1; LINE O A1
%          : JGEX goal: SHOW: PERPENDICULAR A1 O B1 C1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 96 -> 32; proved
%            again with the full ADGlib (12.940 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 32 -> 25.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 25 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 13.
fof(c_6_gdd_full_01_20_05,conjecture,
    ! [H,A,B,C,O,C1,B1,A1] :
      ( ( perpendicular(H,A,B,C)
        & circumcenter(O,A,B,C)
        & circumcenter(C1,A,B,H)
        & circumcenter(B1,A,H,C)
        & circumcenter(A1,B,H,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,H)
        & not_collinear(A,C,H)
        & not_collinear(B,C,H)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(O,A1)
        & not_equal(C1,B1) )
     => ( perpendicular(A1,O,B1,C1) ) ) ).
