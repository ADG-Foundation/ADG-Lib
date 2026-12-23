%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved1_complete_006_7_Book_LLL_L046-17.gex (original name: examples/complete2/unsolved1/complete_006_7_Book_LLL_L046-17.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_LLL_L046-17 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $B$ are collinear; $F$, $A$, $C$ are collinear; $G$, $B$, $C$ are
%            collinear; $AC = BC$; $D$ is the midpoint of $AB$; $AC \perp BC$; $AC \perp EF$; $BC \perp EG$.
%            Non-degeneracy: $C$, $D$, $E$ are not collinear, $D$, $F$, $G$ are not collinear, $A \neq C$,
%            \ldots (8 in all). Then $DG = DF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved1/complete_006_7_Book_LLL_L046-17.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 55.148 s, urr 28.273 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.447 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 14.583 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 9.186 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 8.794 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.291 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.292 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 116.1 s / not proved; tuned 24-strategy portfolio, 24 cores: 62.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   8 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: c a b = risos c a b; d = midpoint d b a; e = on_line e a b; f = foot f e a c;
%            g = foot g e b c ? cong d f d g
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 120
%            most used axioms: 61 -> 37; proved again with the 120 most used ADGlib axioms (37.498 s). Cutting
%            premises makes the conjecture stronger.
%          : 2026-11-19: premises cut from 37 to 31, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 31 -> 29.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 29 -> 28.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 28 -> 16.
fof(examples_complete2_unsolved1_complete_006_7_book_lll_l046_17_gex,conjecture,
    ! [E,A,B,F,C,G,D] :
      ( ( collinear(E,A,B)
        & collinear(F,A,C)
        & collinear(G,B,C)
        & congruent(A,C,B,C)
        & midpoint(D,A,B)
        & perpendicular(A,C,B,C)
        & perpendicular(A,C,E,F)
        & perpendicular(B,C,E,G)
        & not_collinear(C,D,E)
        & not_collinear(D,F,G)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(E,F)
        & not_equal(E,G) )
     => ( congruent(D,G,D,F) ) ) ).
