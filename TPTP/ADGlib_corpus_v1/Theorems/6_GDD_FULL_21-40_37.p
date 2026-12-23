%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_37 (original name: 6_GDD_FULL/21-40/37.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/37
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $HA \perp BC$; $HB \perp AC$; $OC1 = OC$; $H$,
%            $C1$, $C$ are collinear; $OA1 = OA$; $H$, $A1$, $A$ are collinear. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $B$, $H$, $C1$ are not collinear, $B$, $H$, $A1$ are not collinear, \ldots (10
%            in all). Then $BA1 = BC1$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/37.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.279 s, urr 6.563 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.367 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.285 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.609 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.292 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.009 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.457 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 30.4 s / 14.5 s; tuned 24-strategy portfolio, 24 cores: 15.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, perpendicular, congruent, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O H C1 A1; TRIANGLE A B C; CIRCLE O A B C; ORTHOCENTER H A B C;
%            LINE C H; ON_CIRCLE C1 O C; ON_LINE C1 C H; LINE A H; ON_CIRCLE A1 O A; ON_LINE A1 A H
%          : JGEX goal: SHOW: EQDISTANCE B A1 B C1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 3 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 premises cut 25 -> 24.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 24 -> 23.
%          : Premises: 2026-12-05 the premise perpendicular(H,C,A,B) removed: it follows from the others; without it, casc proves
%            the conjecture in 58.9 s (found while making the premises illustratable).
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 14.
fof(c_6_gdd_full_21_40_37,conjecture,
    ! [O,A,B,C,H,C1,A1] :
      ( ( circumcenter(O,A,B,C)
        & perpendicular(H,A,B,C)
        & perpendicular(H,B,A,C)
        & congruent(O,C1,O,C)
        & collinear(H,C1,C)
        & congruent(O,A1,O,A)
        & collinear(H,A1,A)
        & not_collinear(A,B,C)
        & not_collinear(B,H,C1)
        & not_collinear(B,H,A1)
        & not_equal(C1,C)
        & not_equal(A1,A)
        & not_equal(A,H)
        & not_equal(C,H)
        & not_equal(B,C)
        & not_equal(H,B)
        & not_equal(A,C) )
     => ( congruent(B,A1,B,C1) ) ) ).
