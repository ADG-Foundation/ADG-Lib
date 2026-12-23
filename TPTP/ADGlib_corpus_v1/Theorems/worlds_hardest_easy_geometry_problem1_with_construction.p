%------------------------------------------------------------------------------
% File     : worlds_hardest_easy_geometry_problem1_with_construction (original name: worlds_hardest_easy_geometry_problem1_with_construction, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Worlds hardest easy geometry problem1 with construction
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AO] = 70^\circ$; $\angle[AB,BO] = 120^\circ$; $\angle[AO,AC] = 10^\circ$;
%            $\angle[BO,BC] = 160^\circ$. Non-degeneracy: $A \neq B$, $A \neq O$, $B \neq O$, \ldots (5 in
%            all). Then $\angle[AC,BC] = 20^\circ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry
%            worlds_hardest_easy_geometry_problem1_with_construction
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.141 s, urr 2.559 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.738 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.563 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.152 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.294 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.294 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.293 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.3 s / 0.2 s; 24 / 48 cores: 0.3 s / 0.2 s; tuned 24-strategy portfolio, 24 cores: 0.2 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    9 (   4 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b = segment a b; o = s_angle b a o 70o, s_angle a b o 120o; c = s_angle o a
%            c 10o, s_angle o b c 160o; d = on_line d o b, on_line d c a; e = on_line e o a, on_line e c b; f
%            = on_pline f d a b, on_line f b c; g = on_line g f a, on_line g d b ? aconst c a c b 1pi/9
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 4 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(worlds_hardest_easy_geometry_problem1_with_construction,conjecture,
    ! [A,B,O,C] :
      ( ( fullAngle(A,B,A,O) = deg_70
        & fullAngle(A,B,B,O) = deg_120
        & fullAngle(A,O,A,C) = deg_10
        & fullAngle(B,O,B,C) = deg_160
        & not_equal(A,B)
        & not_equal(A,O)
        & not_equal(B,O)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( fullAngle(A,C,B,C) = deg_20 ) ) ).
