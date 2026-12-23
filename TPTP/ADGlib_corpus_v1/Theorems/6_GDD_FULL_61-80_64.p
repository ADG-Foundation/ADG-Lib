%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_64 (original name: 6_GDD_FULL/61-80/64.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/64
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BF = BE$; $AF = AE$; $BM = BE$; $AE1 = AE$; $M$, $E1$, $E$ are collinear; $M$, $F1$,
%            $F$ are collinear; $AF1 = AE$. Non-degeneracy: $E$, $F$, $M$ are not collinear, $E$, $F$, $F1$
%            are not collinear, $E$, $E1$, $F1$ are not collinear, \ldots (7 in all). Then $E1F1 \perp MB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/64.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 4.696 s, urr 118.918 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.843 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.575 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.749 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.952 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.951 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.840 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 37.3 s / 15.0 s; tuned 24-strategy portfolio, 24 cores: 11.6 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   7 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B E F D M E1 F1; LINE A B; CIRCLE B E; CIRCLE A E; ON_CIRCLE F B E;
%            ON_CIRCLE F A E; LINE E F; ON_LINE D A B; ON_LINE D E F; ON_CIRCLE M B E; LINE M E;
%            ON_CIRCLE E1 A E; ON_LINE E1 E M; LINE E1 D; LINE F M; ON_LINE F1 F M; ON_CIRCLE F1 A E;
%            LINE E1 F1; LINE B M
%          : JGEX goal: SHOW: PERPENDICULAR E1 F1 M B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-24 ground cut (points as constants, each premise a hypothesis, Vampire with only
%            the axioms of its proof) 23 -> 22. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 12.
fof(c_6_gdd_full_61_80_64,conjecture,
    ! [B,F,E,A,M,E1,F1] :
      ( ( congruent(B,F,B,E)
        & congruent(A,F,A,E)
        & congruent(B,M,B,E)
        & congruent(A,E1,A,E)
        & collinear(M,E1,E)
        & collinear(M,F1,F)
        & congruent(A,F1,A,E)
        & not_collinear(E,F,M)
        & not_collinear(E,F,F1)
        & not_collinear(E,E1,F1)
        & not_equal(A,E)
        & not_equal(B,E)
        & not_equal(E1,F1)
        & not_equal(M,B) )
     => ( perpendicular(E1,F1,M,B) ) ) ).
