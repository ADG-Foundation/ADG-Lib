%------------------------------------------------------------------------------
% File     : ninepoints_2 (original name: ninepoints, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Ninepoints (part 2 of 3)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F3$, $A$, $B$ are collinear; $F2$, $A$, $C$ are collinear; $F1$, $B$, $C$ are
%            collinear; $N$ is the midpoint of $BC$; $AB \perp CF3$; $AC \perp BF2$; $AF1 \perp BC$.
%            Non-degeneracy: $A$, $F1$, $F3$ are not collinear, $B$, $F2$, $F3$ are not collinear, $F1$, $F2$,
%            $F3$ are not collinear, \ldots (13 in all). Then $N$, $F1$, $F2$, $F3$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry ninepoints
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 71.053 s, urr 213.089 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.797 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 19.644 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 19.127 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 6.842 s (premise-cut version, final round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.743 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.922 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 82.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   20 (   7 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, midpoint, perpendicular, not_collinear, not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c = triangle a b c; m = midpoint m a b; n = midpoint n b c; p = midpoint p
%            a c; f1 = foot f1 a b c; f2 = foot f2 b a c; f3 = foot f3 c a b ? cyclic m n p f1 f2 f3
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 2 of 3: the goal of ninepoints (a conjunction of 3 atoms) split into single atoms
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 61.651 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 118 -> 54. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 71.053 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 54 -> 39.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 39 -> 33.
%          : Premises: 2026-12-04 other premises not used by the 24-strategy portfolio proof removed: 33 -> 32; points no longer occurring removed: M.
%          : Premises: 2026-12-04 (final round) premises not used by the portfolio proof of the cut version removed: 32 -> 30.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 19.
fof(ninepoints_2,conjecture,
    ! [F3,A,B,F2,C,F1,N] :
      ( ( collinear(F3,A,B)
        & collinear(F2,A,C)
        & collinear(F1,B,C)
        & midpoint(N,B,C)
        & perpendicular(A,B,C,F3)
        & perpendicular(A,C,B,F2)
        & perpendicular(A,F1,B,C)
        & not_collinear(A,F1,F3)
        & not_collinear(B,F2,F3)
        & not_collinear(F1,F2,F3)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(A,F1)
        & not_equal(B,N)
        & not_equal(C,F1)
        & not_equal(C,F2)
        & not_equal(C,F3)
        & not_equal(N,F1)
        & not_equal(B,F2) )
     => ( concyclic(N,F1,F2,F3) ) ) ).
