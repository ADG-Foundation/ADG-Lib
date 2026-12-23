%------------------------------------------------------------------------------
% File     : examples_complete2_007_complete_012_7_Book_00EE_02_E028-2.gex (original name: examples/complete2/007/complete_012_7_Book_00EE_02_E028-2.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_02_E028-2 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = CD$; $BG = BC$; $FG = CF$; $FG \parallel BC$; $AC \perp CD$; $CF \perp FG$.
%            Non-degeneracy: $A \neq C$, $B \neq C$, $C \neq D$, \ldots (7 in all). Order and orientation:
%            $ACF$ and $BDC$ have the same orientation. Then $AF \perp BD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/007/complete_012_7_Book_00EE_02_E028-2.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.27 s, urr 1.314 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.571 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.094 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.121 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.951 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.970 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.002 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 1.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 127.4 s; tuned 24-strategy portfolio, 24 cores: 6.0 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   6 main;    7 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, parallel, perpendicular, sameOrientation, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d e = square d e a c; g f = square g f c b ? perp d b
%            f a
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 14 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 11.
fof(examples_complete2_007_complete_012_7_book_00ee_02_e028_2_gex,conjecture,
    ! [A,C,D,B,G,F] :
      ( ( congruent(A,C,C,D)
        & congruent(B,G,B,C)
        & congruent(F,G,C,F)
        & parallel(F,G,B,C)
        & perpendicular(A,C,C,D)
        & perpendicular(C,F,F,G)
        & sameOrientation(A,C,F,B,D,C)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(F,G)
        & not_equal(A,F)
        & not_equal(B,D) )
     => ( perpendicular(A,F,B,D) ) ) ).
