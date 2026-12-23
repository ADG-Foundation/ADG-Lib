%------------------------------------------------------------------------------
% File     : examples_complete2_000_complete_007_7_Book_LLL_L194-2.gex (original name: examples/complete2/000/complete_007_7_Book_LLL_L194-2.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_LLL_L194-2 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $B$ are collinear; $E$, $C$, $D$ are collinear; $AC = BC$; $AD = BD$.
%            Non-degeneracy: $A \neq B$, $A \neq E$, $B \neq E$, \ldots (4 in all). Order and orientation:
%            $ACD$ and $BDC$ have the same orientation. Then $AE = BE$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/000/complete_007_7_Book_LLL_L194-2.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 23.524 s, urr 20.216 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.023 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 12.206 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.672 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.561 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.511 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.039 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            118.6 s / 122.0 s; 24 / 48 cores: 12.2 s / 4.8 s; tuned 24-strategy portfolio, 24 cores: 1.5 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    9 (   4 main;    4 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, sameOrientation, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_bline c a b; d = on_bline d a b; e = on_line e c d,
%            on_line e a b ? cong a e e b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 23 -> 16. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 16 premises used.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 16 -> 14.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 9.
fof(examples_complete2_000_complete_007_7_book_lll_l194_2_gex_needed_axioms,conjecture,
    ! [E,A,B,C,D] :
      ( ( collinear(E,A,B)
        & collinear(E,C,D)
        & congruent(A,C,B,C)
        & congruent(A,D,B,D)
        & sameOrientation(A,C,D,B,D,C)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(B,E)
        & not_equal(C,E) )
     => ( congruent(A,E,B,E) ) ) ).
