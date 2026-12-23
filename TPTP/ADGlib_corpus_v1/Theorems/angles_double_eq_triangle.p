%------------------------------------------------------------------------------
% File     : angles_double_eq_triangle (original name: angles_double_eq_triangle, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Angles double eq triangle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = BC$; $AC = BC$; $AD = AB$; $BC = BD$; $\angle[AB,AC] = 120^\circ$.
%            Non-degeneracy: $A \neq B$, $C \neq D$, $A \neq C$, \ldots (4 in all). Then
%            $\angle[AD,AB] = 120^\circ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry angles_double_eq_triangle
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: not proved (in Unknown/newclid_proved_vampire_failed).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.970 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.688 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.227 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.447 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.395 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.495 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.2 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            6.6 s / 6.5 s; 24 / 48 cores: 0.9 s / 0.4 s; tuned 24-strategy portfolio, 24 cores: 0.6 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    9 (   5 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, fullAngle = ..., not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: b c = segment b c; a = eq_triangle a b c; d = eqdistance d a a b, eqdistance d
%            b b c ? aconst d a a b 2pi/3
%          : Newclid diagram seed: 0
%          : 2026-11-28: premise $\angle[AB,AC] = 120^\circ$ added. Newclid's eq_triangle takes either
%            intersection of two circles, so the orientation of ABC is left open; the goal holds for one
%            orientation only (numerical validation).
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-02 from Unknown/newclid_proved_vampire_failed to Theorems (proved by casc with the full point-only library).
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 16 -> 11.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 11 -> 7.
fof(angles_double_eq_triangle,conjecture,
    ! [A,B,C,D] :
      ( ( congruent(A,B,B,C)
        & congruent(A,C,B,C)
        & congruent(A,D,A,B)
        & congruent(B,C,B,D)
        & fullAngle(A,B,A,C) = deg_120
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(A,C)
        & not_equal(A,D) )
     => ( fullAngle(A,D,A,B) = deg_120 ) ) ).
