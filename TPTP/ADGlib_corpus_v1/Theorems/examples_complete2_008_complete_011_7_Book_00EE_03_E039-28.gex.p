%------------------------------------------------------------------------------
% File     : examples_complete2_008_complete_011_7_Book_00EE_03_E039-28.gex (original name: examples/complete2/008/complete_011_7_Book_00EE_03_E039-28.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_03_E039-28 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $B$, $E$ are collinear; $E$, $C$, $D$ are collinear; $AB = AF$; $AD = AB$;
%            $BC = CD$; $CD = CE$. Non-degeneracy: $B \neq E$, $C \neq D$, $A \neq B$, \ldots (5 in all). Then
%            $F$, $A$, $D$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/008/complete_011_7_Book_00EE_03_E039-28.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 5.304 s, urr 6.265 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.171 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.19 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.22 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.853 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.363 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.955 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 49.6 s / 31.6 s; tuned 24-strategy portfolio, 24 cores: 0.9 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   6 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_circle c a b; d = on_circle d a b, on_circle d c b;
%            e = mirror e d c; f = on_circle f a b, on_line f b e ? coll d a f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 14 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 11.
fof(examples_complete2_008_complete_011_7_book_00ee_03_e039_28_gex,conjecture,
    ! [F,B,E,C,D,A] :
      ( ( collinear(F,B,E)
        & collinear(E,C,D)
        & congruent(A,B,A,F)
        & congruent(A,D,A,B)
        & congruent(B,C,C,D)
        & congruent(C,D,C,E)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(A,B)
        & not_equal(B,D)
        & not_equal(B,F) )
     => ( collinear(F,A,D) ) ) ).
