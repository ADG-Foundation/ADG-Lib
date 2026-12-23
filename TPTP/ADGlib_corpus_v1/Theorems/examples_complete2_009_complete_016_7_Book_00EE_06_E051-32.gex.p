%------------------------------------------------------------------------------
% File     : examples_complete2_009_complete_016_7_Book_00EE_06_E051-32.gex (original name: examples/complete2/009/complete_016_7_Book_00EE_06_E051-32.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_06_E051-32 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = BD$; $AC = AE$; $AC = CE$; $AD = AB$; $BC = CF$; $BF = BC$. Non-degeneracy:
%            $D \neq E$, $C \neq F$. Order and orientation: $ABC$ and $ADE$ have the same orientation; \ldots
%            (3 in all). Then $DE \parallel CF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/009/complete_016_7_Book_00EE_06_E051-32.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 134.675 s, urr 103.655 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 62.262 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 97.812 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 19.213 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.030 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.306 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.042 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 3.9 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   6 main;    2 non-degeneracy;    3 order/orientation)
%            Predicates used         : congruent, sameOrientation, parallel, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = eq_triangle d a b; e = eq_triangle e a c; f =
%            eq_triangle f c b ? para e d c f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-11-12 added sameOrientation(A,B,D,A,C,E), sameOrientation(A,B,D,C,B,F): the three
%            equilateral triangles are erected with the same rotation sense, as in Newclid's diagram (seed 0);
%            then E-D = w(C-B) = -(F-C); without it the goal is false in some diagram
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 44 -> 19; proved
%            again with the full ADGlib (36.646 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 19 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 9.
fof(examples_complete2_009_complete_016_7_book_00ee_06_e051_32_gex,conjecture,
    ! [A,B,D,C,E,F] :
      ( ( congruent(A,B,B,D)
        & congruent(A,C,A,E)
        & congruent(A,C,C,E)
        & congruent(A,D,A,B)
        & congruent(B,C,C,F)
        & congruent(B,F,B,C)
        & sameOrientation(A,B,C,A,D,E)
        & sameOrientation(A,B,D,A,C,E)
        & sameOrientation(A,B,D,C,B,F)
        & not_equal(D,E)
        & not_equal(C,F) )
     => ( parallel(D,E,C,F) ) ) ).
