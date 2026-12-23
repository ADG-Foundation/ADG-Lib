%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_90 (original name: 6_GDD_FULL/81-109/90.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/90
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $OD = OA$; $GD \perp AB$; $FD \perp AC$;
%            $OC1 = OD$; $G$, $C1$, $D$ are collinear; $OB1 = OD$; $F$, $B1$, $D$ are collinear.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $C$, $D$, $B1$ are not collinear, $C1 \neq D$,
%            \ldots (9 in all). Then $C1C \parallel B1B$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/90.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.86 s, urr 39.26 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.135 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.821 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 3.195 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 1.295 s (premise-cut version, final round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.507 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.498 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.9 s / 3.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 9.2 s / 4.3 s; tuned 24-strategy portfolio, 24 cores: 4.0 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   8 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, perpendicular, collinear, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D G F C1 B1; TRIANGLE A B C; CIRCLE O A B C; ON_CIRCLE D O A;
%            FOOT G D A B; FOOT F D A C; ON_CIRCLE C1 O D; ON_LINE C1 D G; ON_CIRCLE B1 O D; ON_LINE B1 D F;
%            LINE C1 B1; LINE C1 C; LINE B1 B
%          : JGEX goal: SHOW: PARALLEL C1 C B1 B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 3 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 26 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 26 -> 24.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 24 -> 20.
%          : Premises: 2026-12-04 (final round) premises not used by the portfolio proof of the cut version removed: 20 -> 19.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 15.
fof(c_6_gdd_full_81_109_90,conjecture,
    ! [O,A,B,C,D,G,F,C1,B1] :
      ( ( circumcenter(O,A,B,C)
        & congruent(O,D,O,A)
        & perpendicular(G,D,A,B)
        & perpendicular(F,D,A,C)
        & congruent(O,C1,O,D)
        & collinear(G,C1,D)
        & congruent(O,B1,O,D)
        & collinear(F,B1,D)
        & not_collinear(A,B,C)
        & not_collinear(C,D,B1)
        & not_equal(C1,D)
        & not_equal(B,B1)
        & not_equal(C,C1)
        & not_equal(D,G)
        & not_equal(D,F)
        & not_equal(A,B)
        & not_equal(A,C) )
     => ( parallel(C1,C,B1,B) ) ) ).
