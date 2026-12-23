%------------------------------------------------------------------------------
% File     : test_r2const (original name: test_r2const, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Test r2const
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$, $A$, $C$ are collinear; $O$, $B$, $D$ are collinear; $AB = BC$; $AD = CD$;
%            $AB \perp BC$. Non-degeneracy: $A \neq B$, $A \neq D$, $C \neq O$, \ldots (4 in all). Order and
%            orientation: $ABD$ and $AOD$ have the same orientation. Then
%            $\mathit{times(ratio(length(A,B),length(A,O)),ratio(length(A,B),length(A,O)))} = \frac{2}{1}$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry test_r2const
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 49.793 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 8.396 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 10.573 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 9.225 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.081 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.785 s (2026-12-05, after the removal of a redundant premise).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.934 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 36.0 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   10 (   5 main;    4 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, sameOrientation, not_equal,
%                                      times = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b c d = isquare a b c d; o = intersection_ll o a c b d ? r2const a b a o 2/1
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,B,D,B,C,D),
%            not_collinear(A,C,D)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 22 -> 19. Cutting
%            premises makes the conjecture stronger.
%          : Premises: 2026-12-05 the premise congruent(A,C,B,D) removed: it follows from the others; without it, casc proves
%            the conjecture in 29.6 s (found while making the premises illustratable).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 10.
fof(test_r2const,conjecture,
    ! [O,A,C,B,D] :
      ( ( collinear(O,A,C)
        & collinear(O,B,D)
        & congruent(A,B,B,C)
        & congruent(A,D,C,D)
        & perpendicular(A,B,B,C)
        & sameOrientation(A,B,D,A,O,D)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(C,O)
        & not_equal(B,C) )
     => ( times(ratio(length(A,B),length(A,O)),ratio(length(A,B),length(A,O))) = r_2_1 ) ) ).
