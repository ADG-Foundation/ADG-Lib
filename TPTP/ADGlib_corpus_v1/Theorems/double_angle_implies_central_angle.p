%------------------------------------------------------------------------------
% File     : double_angle_implies_central_angle (original name: double_angle_implies_central_angle, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Double angle implies central angle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $Y$, $B$, $O$ are collinear; $CO = AO$; $\angle[AC,BC] = \angle[AO,OX]$;
%            $\angle[AO,OX] = \angle[OX,OY]$. Non-degeneracy: $B$, $C$, $O$ are not collinear, $A \neq C$,
%            $O \neq Y$, \ldots (6 in all). Then $BO = AO$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry double_angle_implies_central_angle
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.196 s, urr 1.634 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.498 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.645 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.412 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.495 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.394 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.394 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 24.2 s / 16.4 s; tuned 24-strategy portfolio, 24 cores: 2.0 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   10 (   4 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a o x = triangle a o x; c = eqdistance c o o a; y = angle_mirror y a o x; b =
%            on_aline b c a x o a, on_line b o y ? cong o b o a
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 premises cut 11 -> 10.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 10 -> 7.
fof(double_angle_implies_central_angle,conjecture,
    ! [Y,B,O,C,A,X] :
      ( ( collinear(Y,B,O)
        & congruent(C,O,A,O)
        & fullAngle(A,C,B,C) = fullAngle(A,O,O,X)
        & fullAngle(A,O,O,X) = fullAngle(O,X,O,Y)
        & not_collinear(B,C,O)
        & not_equal(A,C)
        & not_equal(O,Y)
        & not_equal(B,C)
        & not_equal(A,O)
        & not_equal(O,X) )
     => ( congruent(B,O,A,O) ) ) ).
