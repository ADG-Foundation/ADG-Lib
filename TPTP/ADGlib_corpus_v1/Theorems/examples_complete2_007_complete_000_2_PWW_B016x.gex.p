%------------------------------------------------------------------------------
% File     : examples_complete2_007_complete_000_2_PWW_B016x.gex (original name: examples/complete2/007/complete_000_2_PWW_B016x.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 2_PWW_B016x (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DG = AE$; $D$ is the midpoint of $BC$; $E$ is the midpoint of $AC$; $F$ is the
%            midpoint of $AB$; $DG \parallel AE$. Non-degeneracy: $A \neq E$, $D \neq F$, $D \neq G$. Order
%            and orientation: $ACF$ and $BFG$ have the same orientation; \ldots (2 in all). Then $BG = CF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/007/complete_000_2_PWW_B016x.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 39.338 s, urr 192.594 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 18.200 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 39.964 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.871 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 10.325 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 10.250 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 10.337 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.0 s / 4.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    7
%            Number of premises      :   10 (   5 main;    3 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, midpoint, parallel, not_equal, sameOrientation
%
% Comments : Moved from Unknown/vampire_proved_in_parts on 2026-11-21 (proved as a whole).
%          : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = midpoint d b c; e = midpoint e c a; f = midpoint f
%            b a; g = parallelogram g d a e ? cong c f g b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,C,F,B,F,G),
%            sameOrientation(A,B,C,A,F,E), not_equal(C,E), sameside(D,F,G,F,A,B)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 25 -> 23. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those the Vampire proof of the whole conjecture uses: 23 -> 22.
%          : Axioms used (2026-11-21 proof): cong_length, diff_perm, length_cong, len_perm, line_on,
%            line_sym, line_unique, mid_perm, midpoint_fun_midpoint, diff_of_ncoll_1, diff_of_ncoll_2, diff_of_ncoll_3,
%            nonzero_length, parallel_dirn, midline_para, thales_1_1,
%            coll_of_dir, ratio_denom_cancel, cgd_of_asa,
%            mid_ratio_half, simd_prop_5,
%            r54_definition_of_midpoint, r55_midpoint_cong_properties, r56_midpoint_coll_properties,
%            simd_of_sas, cgd_prop_2,
%            dir_of_coll3_2, ratio_inv, ratio_swap_means, ncoll_of_sor_1, sym_contri_1,
%            ncoll_perm_2, sor_perm_1, sor_perm_2, sor_perm_3,
%            sor_perm_4
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 22 -> 21.
%          : Premises: 2026-12-04 other premises not used by the 24-strategy portfolio proof removed: 21 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 10.
fof(examples_complete2_007_complete_000_2_pww_b016x_gex_needed_axioms,conjecture,
    ! [D,G,A,E,B,C,F] :
      ( ( congruent(D,G,A,E)
        & midpoint(D,B,C)
        & midpoint(E,A,C)
        & midpoint(F,A,B)
        & parallel(D,G,A,E)
        & not_equal(A,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & sameOrientation(A,C,F,B,F,G)
        & sameOrientation(A,B,C,A,F,E) )
     => ( congruent(B,G,C,F) ) ) ).
