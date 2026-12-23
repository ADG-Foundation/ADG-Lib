%------------------------------------------------------------------------------
% File     : examples_complete2_012_complete_002_6_GDD_FULL_01-20_04.gex (original name: examples/complete2/012/complete_002_6_GDD_FULL_01-20_04.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_01-20_04 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $O$, $J$, $M$ are collinear; $JO = JM$; $J$ is the
%            midpoint of $QS$; $Q$ is the midpoint of $BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $J \neq M$, $B \neq Q$, \ldots (7 in all). Then $BC \perp MS$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/012/complete_002_6_GDD_FULL_01-20_04.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.189 s, urr 14.041 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.737 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.504 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.573 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.666 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.606 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.606 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 54.8 s / 22.5 s; tuned 24-strategy portfolio, 24 cores: 2.8 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   12 (   5 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, midpoint, not_collinear, not_equal,
%                                      perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; d = on_circle d o a; q = midpoint
%            q c b; s = midpoint s a d; j = midpoint j s q; m = mirror m o j; i = on_line i a d, on_line i b c
%            ? perp s m b c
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

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 11.
fof(examples_complete2_012_complete_002_6_gdd_full_01_20_04_gex,conjecture,
    ! [O,A,B,C,J,M,Q,S] :
      ( ( circumcenter(O,A,B,C)
        & collinear(O,J,M)
        & congruent(J,O,J,M)
        & midpoint(J,Q,S)
        & midpoint(Q,B,C)
        & not_collinear(A,B,C)
        & not_equal(J,M)
        & not_equal(B,Q)
        & not_equal(M,O)
        & not_equal(M,S)
        & not_equal(O,Q)
        & not_equal(B,C) )
     => ( perpendicular(B,C,M,S) ) ) ).
