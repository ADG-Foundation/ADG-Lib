%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved1_complete_003_6_GDD_FULL_more_E023-14.gex (original name: examples/complete2/unsolved1/complete_003_6_GDD_FULL_more_E023-14.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_more_E023-14 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $C$ are collinear; $F$, $B$, $C$ are collinear;
%            $\angle[AD,DE] = \angle[DE,CD]$; $\angle[BD,DF] = \angle[DF,CD]$; $D$ is the midpoint of $AB$.
%            Non-degeneracy: $A$, $C$, $D$ are not collinear, $B$, $C$, $D$ are not collinear, $A$, $E$, $F$
%            are not collinear, \ldots (13 in all). Order and orientation: $E$ lies between $A$ and $C$
%            exactly when $F$ lies between $B$ and $C$. Then $AB \parallel EF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved1/complete_003_6_GDD_FULL_more_E023-14.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 10.715 s, urr 202.64 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.210 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.445 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 3.579 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.053 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.054 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.093 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 8.7 s / 4.8 s; tuned 24-strategy portfolio, 24 cores: 2.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   19 (   5 main;   13 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., midpoint, sameBetweenness, not_collinear,
%                                      not_equal, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = midpoint d b a; e = angle_bisector e c d a,
%            on_line e a c; f = angle_bisector f c d b, on_line f c b ? para e f a b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 39 -> 19; proved
%            again with the full ADGlib (31.164 s). Cutting premises makes the conjecture stronger.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 15.
fof(examples_complete2_unsolved1_complete_003_6_gdd_full_more_e023_14_gex,conjecture,
    ! [E,A,C,F,B,D] :
      ( ( collinear(E,A,C)
        & collinear(F,B,C)
        & fullAngle(A,D,D,E) = fullAngle(D,E,C,D)
        & fullAngle(B,D,D,F) = fullAngle(D,F,C,D)
        & midpoint(D,A,B)
        & sameBetweenness(A,E,C,B,F,C)
        & not_collinear(A,C,D)
        & not_collinear(B,C,D)
        & not_collinear(A,E,F)
        & not_equal(A,B)
        & not_equal(B,F)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(A,D)
        & not_equal(C,D)
        & not_equal(B,D)
        & not_equal(E,F) )
     => ( parallel(A,B,E,F) ) ) ).
