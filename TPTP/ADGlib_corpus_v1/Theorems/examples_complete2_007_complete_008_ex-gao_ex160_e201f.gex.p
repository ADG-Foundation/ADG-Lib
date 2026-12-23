%------------------------------------------------------------------------------
% File     : examples_complete2_007_complete_008_ex-gao_ex160_e201f.gex (original name: examples/complete2/007/complete_008_ex-gao_ex160_e201f.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao_ex160_e201f (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $G$, $A$, $F$ are collinear; $AB = BD$; $AG = BC$; $AB \perp BD$; $AF \perp BC$.
%            Non-degeneracy: $A \neq F$, $A \neq B$, $B \neq C$, \ldots (6 in all). Order and orientation:
%            $ABG$ and $BDC$ have the same orientation. Then $BG \perp CD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/007/complete_008_ex-gao_ex160_e201f.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 23.507 s, urr 1.381 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.540 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.012 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.454 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.065 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.168 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.106 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 17.9 s / 7.2 s; tuned 24-strategy portfolio, 24 cores: 7.3 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   5 main;    6 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, sameOrientation, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d e = square d e a b; f = foot f a b c; g = on_line g
%            a f, eqdistance g a b c ? perp g b c d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 13 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 10.
fof(examples_complete2_007_complete_008_ex_gao_ex160_e201f_gex,conjecture,
    ! [G,A,F,B,D,C] :
      ( ( collinear(G,A,F)
        & congruent(A,B,B,D)
        & congruent(A,G,B,C)
        & perpendicular(A,B,B,D)
        & perpendicular(A,F,B,C)
        & sameOrientation(A,B,G,B,D,C)
        & not_equal(A,F)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,G)
        & not_equal(C,D) )
     => ( perpendicular(B,G,C,D) ) ) ).
