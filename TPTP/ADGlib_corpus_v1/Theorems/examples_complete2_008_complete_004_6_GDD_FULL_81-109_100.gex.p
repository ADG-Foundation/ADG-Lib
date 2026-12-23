%------------------------------------------------------------------------------
% File     : examples_complete2_008_complete_004_6_GDD_FULL_81-109_100.gex (original name: examples/complete2/008/complete_004_6_GDD_FULL_81-109_100.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_81-109_100 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $E$, $B$, $C$ are collinear; $E$, $B$, $D$ are
%            collinear; $AC = AB$; $AC = BC$; $BC = BE$; $DE = BE$; $AB \perp DF$. Non-degeneracy: $B$, $E$,
%            $F$ are not collinear, $A \neq B$, $A \neq F$, \ldots (6 in all). Then $AC \perp CF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/008/complete_004_6_GDD_FULL_81-109_100.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 4.456 s, urr 3.243 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.678 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.121 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.607 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.349 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.309 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.588 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 8.3 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   8 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a c = segment a c; b = eq_triangle b c a; e = mirror e c b; d = mirror d b e;
%            f = foot f d a b ? perp a c c f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 2 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 21 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 13.
fof(examples_complete2_008_complete_004_6_gdd_full_81_109_100_gex,conjecture,
    ! [F,A,B,E,C,D] :
      ( ( collinear(F,A,B)
        & collinear(E,B,C)
        & collinear(E,B,D)
        & congruent(A,C,A,B)
        & congruent(A,C,B,C)
        & congruent(B,C,B,E)
        & congruent(D,E,B,E)
        & perpendicular(A,B,D,F)
        & not_collinear(B,E,F)
        & not_equal(A,B)
        & not_equal(A,F)
        & not_equal(D,F)
        & not_equal(C,F)
        & not_equal(A,C) )
     => ( perpendicular(A,C,C,F) ) ) ).
