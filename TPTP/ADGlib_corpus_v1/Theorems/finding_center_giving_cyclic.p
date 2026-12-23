%------------------------------------------------------------------------------
% File     : finding_center_giving_cyclic (original name: finding_center_giving_cyclic, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Finding center giving cyclic
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BO = AO$; $CO = DO$; $D$, $A$, $B$, $C$ are concyclic. Non-degeneracy:
%            $AB \nparallel CD$, $A$, $B$, $C$ are not collinear, $A \neq D$, \ldots (7 in all). Then
%            $CO = AO$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry finding_center_giving_cyclic
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.303 s, urr 0.465 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.210 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.151 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.316 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.343 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.343 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.231 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.1 s / 0.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            1.1 s / 1.1 s; 24 / 48 cores: 0.3 s / 0.2 s; tuned 24-strategy portfolio, 24 cores: 0.2 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   10 (   3 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, concyclic, not_parallel, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c = triangle a b c; d = on_circum d a b c; o = iso_triangle_vertex o a b,
%            iso_triangle_vertex o c d ? cong o a o c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 12 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 12 -> 10.
fof(finding_center_giving_cyclic,conjecture,
    ! [B,O,A,C,D] :
      ( ( congruent(B,O,A,O)
        & congruent(C,O,D,O)
        & concyclic(D,A,B,C)
        & not_parallel(A,B,C,D)
        & not_collinear(A,B,C)
        & not_equal(A,D)
        & not_equal(A,O)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,O) )
     => ( congruent(C,O,A,O) ) ) ).
