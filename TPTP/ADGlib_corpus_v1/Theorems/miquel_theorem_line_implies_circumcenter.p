%------------------------------------------------------------------------------
% File     : miquel_theorem_line_implies_circumcenter (original name: miquel_theorem_line_implies_circumcenter, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Miquel theorem line implies circumcenter
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $A$, $B1$ are collinear; $C$, $A1$, $B$ are collinear; $C1$, $A1$, $B1$ are
%            collinear; $M$, $A$, $B1$, $C1$ are concyclic; $M$, $A1$, $B$, $C1$ are concyclic.
%            Non-degeneracy: $A$, $C$, $M$ are not collinear, $A$, $B1$, $C1$ are not collinear, $B$, $A1$,
%            $C1$ are not collinear, \ldots (8 in all). Then $M$, $A$, $B$, $C$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry
%            miquel_theorem_line_implies_circumcenter
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.955 s, urr 3.916 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.029 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.083 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.175 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.545 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.494 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.495 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / 50.6 s; 24 / 48 cores: 17.8 s / 9.9 s; tuned 24-strategy portfolio, 24 cores: 4.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   5 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, concyclic, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c = triangle a b c; a1 = on_line a1 b c; b1 = on_line b1 a c; c1 = on_line
%            c1 a b, on_line c1 b1 a1; m = on_circum m a b1 c1, on_circum m b a1 c1 ? cyclic m a b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 22 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 13.
fof(miquel_theorem_line_implies_circumcenter,conjecture,
    ! [C,A,B1,A1,B,C1,M] :
      ( ( collinear(C,A,B1)
        & collinear(C,A1,B)
        & collinear(C1,A1,B1)
        & concyclic(M,A,B1,C1)
        & concyclic(M,A1,B,C1)
        & not_collinear(A,C,M)
        & not_collinear(A,B1,C1)
        & not_collinear(B,A1,C1)
        & not_collinear(A,B,C)
        & not_equal(B,M)
        & not_equal(M,A1)
        & not_equal(M,B1)
        & not_equal(M,C1) )
     => ( concyclic(M,A,B,C) ) ) ).
