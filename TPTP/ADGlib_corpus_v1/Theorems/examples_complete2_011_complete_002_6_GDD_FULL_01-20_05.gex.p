%------------------------------------------------------------------------------
% File     : examples_complete2_011_complete_002_6_GDD_FULL_01-20_05.gex (original name: examples/complete2/011/complete_002_6_GDD_FULL_01-20_05.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_01-20_05 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB1 = B1H$; $AC1 = BC1$; $A1B = A1H$; $A1C = A1H$; $BC1 = C1H$; $CO = BO$;
%            $AH \perp BC$. Non-degeneracy: $A \neq H$, $A \neq B1$, $A \neq C1$, \ldots (8 in all). Then
%            $A1O \perp B1C1$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/011/complete_002_6_GDD_FULL_01-20_05.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.481 s, urr 11.13 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.618 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.178 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.119 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.689 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.803 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.699 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 1.6 s / 1.3 s; tuned 24-strategy portfolio, 24 cores: 1.5 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   15 (   7 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; o = circumcenter o a b c; c1
%            = circumcenter c1 a b h; b1 = circumcenter b1 a h c; a1 = circumcenter a1 b h c ? perp a1 o b1 c1
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 19 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 15.
fof(examples_complete2_011_complete_002_6_gdd_full_01_20_05_gex,conjecture,
    ! [A,B1,H,C1,B,A1,C,O] :
      ( ( congruent(A,B1,B1,H)
        & congruent(A,C1,B,C1)
        & congruent(A1,B,A1,H)
        & congruent(A1,C,A1,H)
        & congruent(B,C1,C1,H)
        & congruent(C,O,B,O)
        & perpendicular(A,H,B,C)
        & not_equal(A,H)
        & not_equal(A,B1)
        & not_equal(A,C1)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(B,A1)
        & not_equal(O,A1)
        & not_equal(B1,C1) )
     => ( perpendicular(A1,O,B1,C1) ) ) ).
