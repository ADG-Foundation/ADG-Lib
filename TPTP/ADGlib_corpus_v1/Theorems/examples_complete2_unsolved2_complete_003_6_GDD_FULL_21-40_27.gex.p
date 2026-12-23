%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved2_complete_003_6_GDD_FULL_21-40_27.gex (original name: examples/complete2/unsolved2/complete_003_6_GDD_FULL_21-40_27.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_21-40_27 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AO2 = HO2$; $AO3 = HO3$; $BO = AO$; $CO = BO$; $CO1 = HO1$; $CO2 = HO2$;
%            $HO1 = BO1$; $HO3 = BO3$; $AB \perp CH$; $AC \perp BH$. Non-degeneracy: $A \neq B$, $A \neq C$,
%            $A \neq H$, \ldots (6 in all). Order and orientation: $AOO3$ and $BO3O$ have the same
%            orientation; \ldots (3 in all). Then $HO1 = HO2$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved2/complete_003_6_GDD_FULL_21-40_27.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: not proved (in Unknown/newclid_proved_vampire_failed).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 82.603 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 78.479 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 20.715 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 18.926 s (premise-cut version, final round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.236 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.348 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.2 s / 3.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (  10 main;    6 non-degeneracy;    3 order/orientation)
%            Predicates used         : congruent, perpendicular, sameOrientation, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; o = circumcenter o a b c; o3
%            = circumcenter o3 a h b; o1 = circumcenter o1 b h c; o2 = circumcenter o2 c h a ? cong h o1 h o2
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-02 from Unknown/newclid_proved_vampire_failed to Theorems (proved by casc with the full point-only library).
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 109 -> 45.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 45 -> 43.
%          : Premises: 2026-12-04 (final round) premises not used by the portfolio proof of the cut version removed: 43 -> 40.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 40 -> 19.
fof(examples_complete2_unsolved2_complete_003_6_gdd_full_21_40_27_gex,conjecture,
    ! [A,O2,H,O3,B,O,C,O1] :
      ( ( congruent(A,O2,H,O2)
        & congruent(A,O3,H,O3)
        & congruent(B,O,A,O)
        & congruent(C,O,B,O)
        & congruent(C,O1,H,O1)
        & congruent(C,O2,H,O2)
        & congruent(H,O1,B,O1)
        & congruent(H,O3,B,O3)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,H)
        & sameOrientation(A,O,O3,B,O3,O)
        & sameOrientation(A,O2,O3,H,O3,O2)
        & sameOrientation(B,O,O1,C,O1,O)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,H)
        & not_equal(C,H) )
     => ( congruent(H,O1,H,O2) ) ) ).
