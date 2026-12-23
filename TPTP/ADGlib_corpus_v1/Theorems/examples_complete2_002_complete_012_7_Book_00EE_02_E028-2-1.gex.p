%------------------------------------------------------------------------------
% File     : examples_complete2_002_complete_012_7_Book_00EE_02_E028-2-1.gex (original name: examples/complete2/002/complete_012_7_Book_00EE_02_E028-2-1.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_02_E028-2-1 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = CE$; $BF = BC$; $BC \parallel FG$; $H$ is the midpoint of $AE$; $I$ is the
%            midpoint of $BG$; $J$ is the midpoint of $AB$; $BF \parallel CG$; $AC \perp CE$; $BC \perp BF$.
%            Non-degeneracy: $B \neq F$, $F \neq G$, $A \neq B$, \ldots (9 in all). Order and orientation:
%            $ACG$ and $BEC$ have the same orientation. Then $HJ \perp IJ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/002/complete_012_7_Book_00EE_02_E028-2-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 8.556 s, urr 2.042 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.624 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.296 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 3.598 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.816 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.361 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.412 s (one run of all 548 Theorems, 2026-12-06).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library a2814fc with cgt_of_pgram moved from ADGlib_GM.ax to ADGlib.ax, 400 s, 48-core server: 2.023 s (reformulated, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.2 s / 3.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 63.8 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   19 (   9 main;    9 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, parallel, not_equal, midpoint, perpendicular,
%                                      sameOrientation
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; e d = square e d a c; f g = square f g c b; h =
%            midpoint h a e; i = midpoint i b g; j = midpoint j a b ? perp h j j i
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 161 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 25 -> 22; proved
%            again with the full ADGlib (5.677 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 22 premises used.
%          : Reformulated: 2026-12-06 square CBFG stated as a parallelogram with a right angle and two equal adjacent sides: congruent(B,F,F,G), congruent(F,G,C,G) replaced by parallel(B,C,F,G), not_collinear(C,B,F), not_equal(B,F), not_equal(F,G); the removed premises follow from the new ones; conversely, the original premises imply the new ones
%            (with ncoll_of_perp): equivalent, both directions checked with Vampire. The Proved lines
%            before the last are for the earlier formulation.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 19.
fof(examples_complete2_002_complete_012_7_book_00ee_02_e028_2_1_gex,conjecture,
    ! [A,C,E,B,F,G,H,I,J] :
      ( ( congruent(A,C,C,E)
        & congruent(B,F,B,C)
        & parallel(B,C,F,G)
        & not_equal(B,F)
        & not_equal(F,G)
        & midpoint(H,A,E)
        & midpoint(I,B,G)
        & midpoint(J,A,B)
        & parallel(B,F,C,G)
        & perpendicular(A,C,C,E)
        & perpendicular(B,C,B,F)
        & sameOrientation(A,C,G,B,E,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,E)
        & not_equal(C,G)
        & not_equal(H,J)
        & not_equal(I,J) )
     => ( perpendicular(H,J,I,J) ) ) ).
