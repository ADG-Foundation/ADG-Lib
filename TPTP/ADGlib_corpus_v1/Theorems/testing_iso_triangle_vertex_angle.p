%------------------------------------------------------------------------------
% File     : testing_iso_triangle_vertex_angle (original name: testing_iso_triangle_vertex_angle, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Testing iso triangle vertex angle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,BC] = \angle[BC,AC]$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $A \neq B$, $B \neq C$, \ldots (4 in all). Then $AC = AB$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry testing_iso_triangle_vertex_angle
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.232 s, urr 0.308 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.235 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.11 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.447 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.242 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.241 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.240 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            100.5 s / 100.8 s; 24 / 48 cores: 8.6 s / 5.2 s; tuned 24-strategy portfolio, 24 cores: 0.5 s.
% Syntax   : Number of points        :    3
%            Number of premises      :    5 (   1 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., not_collinear, congruent, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: b = free b; c = free c; a = iso_triangle_vertex_angle a b c ? cong a b a c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 2 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(testing_iso_triangle_vertex_angle,conjecture,
    ! [A,B,C] :
      ( ( fullAngle(A,B,B,C) = fullAngle(B,C,A,C)
        & not_collinear(A,B,C)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(A,C) )
     => ( congruent(A,C,A,B) ) ) ).
