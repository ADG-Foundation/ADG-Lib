%------------------------------------------------------------------------------
% File     : miquel_theorem_angles_2 (original name: miquel_theorem_angles, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Miquel theorem angles (part 2 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C1$, $A$, $B$ are collinear; $C$, $A$, $B1$ are collinear; $C$, $A1$, $B$ are
%            collinear; $M$, $A$, $B1$, $C1$ are concyclic; $M$, $A1$, $B$, $C1$ are concyclic.
%            Non-degeneracy: $A$, $B1$, $C1$ are not collinear, $B$, $A1$, $C1$ are not collinear, $A \neq C$,
%            \ldots (9 in all). Then $\angle[AC,B1M] = \angle[BC,A1M]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry miquel_theorem_angles
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.286 s, urr 0.566 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.296 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.291 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.28 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.444 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.392 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.442 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            5.4 s / 5.9 s; 24 / 48 cores: 0.2 s / 0.2 s; tuned 24-strategy portfolio, 24 cores: 0.2 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   5 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, concyclic, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c = triangle a b c; a1 = on_line a1 b c; b1 = on_line b1 a c; c1 = on_line
%            c1 a b; m = on_circum m a b1 c1, on_circum m b a1 c1 ? eqangle a1 m b c b1 m a c; eqangle a1 m b
%            c c1 m a b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 2 of 2: the goal of miquel_theorem_angles (a conjunction of 2 atoms) split into single
%            atoms
%          : Rerun: 2026-11-17 all 21 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 14.
fof(miquel_theorem_angles_2,conjecture,
    ! [C1,A,B,C,B1,A1,M] :
      ( ( collinear(C1,A,B)
        & collinear(C,A,B1)
        & collinear(C,A1,B)
        & concyclic(M,A,B1,C1)
        & concyclic(M,A1,B,C1)
        & not_collinear(A,B1,C1)
        & not_collinear(B,A1,C1)
        & not_equal(A,C)
        & not_equal(A,M)
        & not_equal(B,C)
        & not_equal(B,M)
        & not_equal(M,A1)
        & not_equal(M,B1)
        & not_equal(M,C1) )
     => ( fullAngle(A,C,B1,M) = fullAngle(B,C,A1,M) ) ) ).
