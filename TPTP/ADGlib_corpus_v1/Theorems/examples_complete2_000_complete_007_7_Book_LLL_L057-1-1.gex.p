%------------------------------------------------------------------------------
% File     : examples_complete2_000_complete_007_7_Book_LLL_L057-1-1.gex (original name: examples/complete2/000/complete_007_7_Book_LLL_L057-1-1.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_LLL_L057-1-1 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AM = CM$; $\angle[AB,BC] = \angle[BC,BD]$; $E$ is the midpoint of $AD$; $M$ is the
%            midpoint of $AB$. Non-degeneracy: $A \neq B$, $A \neq D$, $A \neq M$, \ldots (7 in all). Then
%            $CE \parallel BD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/000/complete_007_7_Book_LLL_L057-1-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.683 s, urr 1.749 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.429 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.555 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.502 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.445 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.496 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.488 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            107.3 s / 106.4 s; 24 / 48 cores: 6.8 s / 2.8 s; tuned 24-strategy portfolio, 24 cores: 1.0 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   4 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, fullAngle = ..., midpoint, not_equal, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; m = midpoint m a b; c = on_circle c m a; d = angle_mirror d
%            a b c; e = midpoint e a d; f = on_line f b d, on_line f a c ? para c e b d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 13 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 11.
fof(examples_complete2_000_complete_007_7_book_lll_l057_1_1_gex,conjecture,
    ! [A,M,C,B,D,E] :
      ( ( congruent(A,M,C,M)
        & fullAngle(A,B,B,C) = fullAngle(B,C,B,D)
        & midpoint(E,A,D)
        & midpoint(M,A,B)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,M)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,E)
        & not_equal(E,M) )
     => ( parallel(C,E,B,D) ) ) ).
