%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved1_complete_007_7_Book_LLL_L057-3-1.gex (original name: examples/complete2/unsolved1/complete_007_7_Book_LLL_L057-3-1.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_LLL_L057-3-1 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $C$ are collinear; $F$, $B$, $E$ are collinear; $AC = AD$; $AC = BC$;
%            $EF = BE$; $E$ is the midpoint of $AC$. Non-degeneracy: $B \neq F$. Order and orientation: $BCD$
%            and $BCE$ have the same orientation. Then $BF = BD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved1/complete_007_7_Book_LLL_L057-3-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 8.487 s, urr 1.309 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.240 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 9.254 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.906 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.075 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.127 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.125 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 5.5 s.
% Syntax   : Number of points        :    6
%            Number of premises      :    8 (   6 main;    1 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, sameOrientation, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_bline c a b; e = midpoint e a c; f = mirror f b e; d
%            = on_circle d a c, on_line d a c ? cong f b b d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 19 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 19 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 8.
fof(examples_complete2_unsolved1_complete_007_7_book_lll_l057_3_1_gex,conjecture,
    ! [D,A,C,F,B,E] :
      ( ( collinear(D,A,C)
        & collinear(F,B,E)
        & congruent(A,C,A,D)
        & congruent(A,C,B,C)
        & congruent(E,F,B,E)
        & midpoint(E,A,C)
        & sameOrientation(B,C,D,B,C,E)
        & not_equal(B,F) )
     => ( congruent(B,F,B,D) ) ) ).
