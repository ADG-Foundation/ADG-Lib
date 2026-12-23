%------------------------------------------------------------------------------
% File     : two_perps_at_point_are_collinear (original name: two_perps_at_point_are_collinear, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Two perps at point are collinear
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \perp AO$; $AB \perp AO1$. Non-degeneracy: $A \neq O$, $A \neq O1$, $A \neq B$.
%            Then $O1$, $A$, $O$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry two_perps_at_point_are_collinear
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.18 s, urr 0.195 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.169 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.172 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.27 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.129 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.292 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.293 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.2 s / 0.2 s; 24 / 48 cores: 0.1 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.1 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    5 (   2 main;    3 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, not_equal, collinear
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: o a = segment o a; b = on_tline b a a o; o1 = on_tline o1 a a b ? coll o1 a o
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 4 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(two_perps_at_point_are_collinear,conjecture,
    ! [A,B,O,O1] :
      ( ( perpendicular(A,B,A,O)
        & perpendicular(A,B,A,O1)
        & not_equal(A,O)
        & not_equal(A,O1)
        & not_equal(A,B) )
     => ( collinear(O1,A,O) ) ) ).
