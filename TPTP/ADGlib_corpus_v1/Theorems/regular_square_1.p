%------------------------------------------------------------------------------
% File     : regular_square_1 (original name: two_goals_cong_aconst, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Two goals cong aconst (part 1 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = BC$; $AB = CD$; $D$, $A$, $B$, $C$ are concyclic; $AB \perp BC$.
%            Non-degeneracy: $A \neq B$, $A \neq D$, $B \neq C$, \ldots (4 in all). Then $AD \perp AB$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry two_goals_cong_aconst
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.641 s, urr 2.263 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.605 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.653 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.644 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.482 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.445 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.494 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            18.1 s / 18.5 s; 24 / 48 cores: 1.3 s / 1.0 s; tuned 24-strategy portfolio, 24 cores: 0.5 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    8 (   4 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, concyclic, perpendicular, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid dataset examples.txt: Larger problems previously part of examples, they were developed to
%            check individual features of the engine or try olympiad problems. Now part of the regression
%            tests.
%          : Newclid statement: a b = segment a b; c = on_tline c b a b, eqdistance c b a b; d = on_circum d a
%            b c, eqdistance d c a b ? cong a b d a; aconst d a a b 1pi/2
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 1 of 2: the goal of regular_square (a conjunction of 2 atoms) split into single atoms
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 11 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 11 -> 8.
fof(regular_square_1,conjecture,
    ! [A,B,C,D] :
      ( ( congruent(A,B,B,C)
        & congruent(A,B,C,D)
        & concyclic(D,A,B,C)
        & perpendicular(A,B,B,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D) )
     => ( perpendicular(A,D,A,B) ) ) ).
