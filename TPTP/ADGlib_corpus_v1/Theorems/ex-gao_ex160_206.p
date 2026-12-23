%------------------------------------------------------------------------------
% File     : ex-gao_ex160_206 (original name: ex-gao/ex160/206.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/206
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AE \parallel BD$; $AB \perp BD$; $AB = BD$; $AB \parallel DE$; $AC \parallel FG$;
%            $AG \parallel CF$; $AC \perp CF$; $AC = CF$; $E$, $H$, $B$ are collinear; $D$, $H$, $A$ are
%            collinear; $EI \parallel AG$; $GI \parallel AE$. Non-degeneracy: $B \neq D$, $D \neq E$,
%            $A \neq B$, \ldots (12 in all). Order and orientation: $ACH$ and $EIH$ have the same orientation;
%            \ldots (2 in all). Then $CH \perp HI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/206.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 41.01 s, urr 57.223 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 62.145 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 48.79 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 73.693 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 52.494 s (premise-cut version, last round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 52.213 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 52.277 s (one run of all 548 Theorems, 2026-12-06).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library a2814fc with cgt_of_pgram moved from ADGlib_GM.ax to ADGlib.ax, 400 s, 48-core server: 38.421 s (reformulated, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.1 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   26 (  12 main;   12 non-degeneracy;    2 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, not_equal, collinear,
%                                      sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; TRIANGLE A B C; SQUARE A B D E; SQUARE A C F G;
%            LINE B E; LINE D A; ON_LINE H B E; ON_LINE H A D; ON_PLINE E I A G; ON_PLINE G I A E; LINE H I;
%            LINE H C
%          : JGEX goal: SHOW: PERPENDICULAR C H H I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Reduced: 2026-11-13 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 144 -> 41 (sameOrientation premises kept: 4)
%          : 2026-11-19: premises cut from 41 to 39, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 39 -> 35.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 35 -> 34.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 34 -> 32.
%          : Premises: 2026-12-04 (final round) premises not used by the portfolio proof of the cut version removed: 32 -> 31.
%          : Premises: 2026-12-04 (last round) premises not used by the portfolio proof of the final-round version removed: 31 -> 30.
%          : Reformulated: 2026-12-06 squares ABDE and ACFG stated as parallelograms with a right angle and two equal adjacent sides: perpendicular(A,D,B,E), congruent(C,F,F,G), congruent(F,G,G,A) replaced by parallel(A,B,D,E), not_collinear(A,B,D), not_equal(B,D), not_equal(D,E), parallel(A,C,F,G), not_collinear(A,C,F); the removed premises follow from the new ones; conversely, the original premises imply the new ones
%            (with ncoll_of_perp): equivalent, both directions checked with Vampire. The Proved lines
%            before the last are for the earlier formulation.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 33 -> 22.
fof(ex_gao_ex160_206,conjecture,
    ! [A,B,D,E,C,F,G,H,I] :
      ( ( parallel(A,E,B,D)
        & perpendicular(A,B,B,D)
        & congruent(A,B,B,D)
        & parallel(A,B,D,E)
        & not_equal(B,D)
        & not_equal(D,E)
        & parallel(A,C,F,G)
        & parallel(A,G,C,F)
        & perpendicular(A,C,C,F)
        & congruent(A,C,C,F)
        & collinear(E,H,B)
        & collinear(D,H,A)
        & parallel(E,I,A,G)
        & parallel(G,I,A,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,G)
        & not_equal(E,I)
        & not_equal(G,I)
        & sameOrientation(A,C,H,E,I,H)
        & sameOrientation(A,E,G,E,I,G)
        & not_equal(F,G)
        & not_equal(C,F)
        & not_equal(C,H)
        & not_equal(H,I) )
     => ( perpendicular(C,H,H,I) ) ) ).
