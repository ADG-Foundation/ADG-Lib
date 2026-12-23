%------------------------------------------------------------------------------
% File     : tangents_to_circle (original name: tangents_to_circle, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Tangents to circle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BO = AO$; $AC \perp AO$; $BC \perp BO$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A \neq O$, $B \neq O$, \ldots (5 in all). Then $AC = BC$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry tangents_to_circle
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.741 s, urr 5.404 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.524 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.712 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.6 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.445 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.333 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.446 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            116.7 s / 119.1 s; 24 / 48 cores: 5.6 s / 2.4 s; tuned 24-strategy portfolio, 24 cores: 0.9 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    8 (   3 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: o a = segment o a; b = eqdistance b o a o; c = on_tline c b o b, on_tline c a
%            o a ? cong c b a c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 2 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 7 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 7 -> 6.
fof(tangents_to_circle,conjecture,
    ! [B,O,A,C] :
      ( ( congruent(B,O,A,O)
        & perpendicular(A,C,A,O)
        & perpendicular(B,C,B,O)
        & not_collinear(A,B,C)
        & not_equal(A,O)
        & not_equal(B,O)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( congruent(A,C,B,C) ) ) ).
