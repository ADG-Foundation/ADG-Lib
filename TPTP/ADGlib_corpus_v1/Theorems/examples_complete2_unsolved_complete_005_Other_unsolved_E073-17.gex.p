%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved_complete_005_Other_unsolved_E073-17.gex (original name: examples/complete2/unsolved/complete_005_Other_unsolved_E073-17.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other_unsolved_E073-17 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P$, $B$, $C$ are collinear; $E$, $B$, $D$ are collinear; $F$, $C$, $D$ are
%            collinear; $AP = DP$; $BO = AO$; $CO = BO$; $CO = FO$; $EO = BO$; $AO \perp AP$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $A$, $B$, $P$ are not collinear, $B$, $C$, $F$ are not
%            collinear, \ldots (8 in all). Order and orientation: $BDP$ and $CDP$ have the same orientation.
%            Then $EF \parallel DP$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved/complete_005_Other_unsolved_E073-17.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 65.424 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 166.465 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 996.353 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 208.039 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 88.972 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 88.760 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 88.968 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.3 s / 3.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 15.8 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   18 (   9 main;    8 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, sameOrientation, not_collinear,
%                                      not_equal, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; o = circumcenter o a b c; p = lc_tangent p a o,
%            on_line p b c; d = on_circle d p a; e = intersection_lc e d o b; f = intersection_lc f d o c ?
%            para e f p d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 2026-11-17 proved again on the current axioms with full ADGlib (-s -11 -urr
%            full) in 36.874 s; cut 100 -> 33 not proved again, premises kept; 32 axioms used..
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 100 -> 32.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 32 -> 31.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 31 -> 16.
fof(examples_complete2_unsolved_complete_005_other_unsolved_e073_17_gex,conjecture,
    ! [P,B,C,E,D,F,A,O] :
      ( ( collinear(P,B,C)
        & collinear(E,B,D)
        & collinear(F,C,D)
        & congruent(A,P,D,P)
        & congruent(B,O,A,O)
        & congruent(C,O,B,O)
        & congruent(C,O,F,O)
        & congruent(E,O,B,O)
        & perpendicular(A,O,A,P)
        & sameOrientation(B,D,P,C,D,P)
        & not_collinear(A,B,C)
        & not_collinear(A,B,P)
        & not_collinear(B,C,F)
        & not_collinear(B,E,F)
        & not_equal(A,O)
        & not_equal(A,P)
        & not_equal(E,F)
        & not_equal(D,P) )
     => ( parallel(E,F,D,P) ) ) ).
