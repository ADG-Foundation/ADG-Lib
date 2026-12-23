%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_56 (original name: 6_GDD_FULL/41-60/56.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/56
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $MA = MB$; $O$ is the circumcenter of $ABM$; $O$, $D$, $M$ are collinear; $B$, $D$,
%            $A$ are collinear; $AE \perp AO$; $ME \parallel AO$. Non-degeneracy: $A$, $B$, $M$ are not
%            collinear, $A$, $D$, $E$ are not collinear, $M$, $D$, $E$ are not collinear, \ldots (6 in all).
%            Then $ME = MD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/56.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 17.678 s, urr 15.222 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.822 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.419 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.127 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.022 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.916 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.021 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 21.1 s / 9.5 s; tuned 24-strategy portfolio, 24 cores: 2.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   6 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, circumcenter, collinear, perpendicular, parallel, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B M O D E; ISO_TRIANGLE M A B; CIRCLE O A B M; LINE M O;
%            ON_LINE D M O; ON_LINE D A B; LINE A O; ON_TLINE A E A O; ON_PLINE M E A O
%          : JGEX goal: SHOW: EQDISTANCE M E M D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 20 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 20 -> 19.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 11.
fof(c_6_gdd_full_41_60_56,conjecture,
    ! [M,A,B,O,D,E] :
      ( ( congruent(M,A,M,B)
        & circumcenter(O,A,B,M)
        & collinear(O,D,M)
        & collinear(B,D,A)
        & perpendicular(A,E,A,O)
        & parallel(M,E,A,O)
        & not_collinear(A,B,M)
        & not_collinear(A,D,E)
        & not_collinear(M,D,E)
        & not_equal(A,O)
        & not_equal(A,E)
        & not_equal(M,E) )
     => ( congruent(M,E,M,D) ) ) ).
