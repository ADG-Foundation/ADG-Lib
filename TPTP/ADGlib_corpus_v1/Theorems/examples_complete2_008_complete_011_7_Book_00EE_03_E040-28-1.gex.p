%------------------------------------------------------------------------------
% File     : examples_complete2_008_complete_011_7_Book_00EE_03_E040-28-1.gex (original name: examples/complete2/008/complete_011_7_Book_00EE_03_E040-28-1.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_03_E040-28-1 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the circumcenter of $ABD$; $F$, $A$, $C$ are collinear; $D$, $B$, $C$ are
%            collinear; $AE = EF$; $\angle[AB,AC] = \angle[BC,AB]$. Non-degeneracy: $A$, $B$, $D$ are not
%            collinear, $A$, $D$, $F$ are not collinear, $A \neq C$, \ldots (6 in all). Then
%            $DF \parallel AB$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/008/complete_011_7_Book_00EE_03_E040-28-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.575 s, urr 84.88 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.386 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.569 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.566 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.393 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.340 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.292 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            199.8 s / not proved; 24 / 48 cores: 14.8 s / 3.5 s; tuned 24-strategy portfolio, 24 cores: 2.1 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   5 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., not_collinear,
%                                      not_equal, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: c a b = iso_triangle c a b; d = on_line d b c; e = circle e a b d; f =
%            on_circle f e a, on_line f a c ? para a b f d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 2026-11-17 proved again on the current axioms with full ADGlib (-s -11 -urr
%            full) in 11.576 s; cut 17 -> 14 not proved again, premises kept; 19 axioms used..
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 17 -> 15.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 15 -> 14.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 9.
fof(examples_complete2_008_complete_011_7_book_00ee_03_e040_28_1_gex,conjecture,
    ! [E,A,B,D,F,C] :
      ( ( circumcenter(E,A,B,D)
        & collinear(F,A,C)
        & collinear(D,B,C)
        & congruent(A,E,E,F)
        & fullAngle(A,B,A,C) = fullAngle(B,C,A,B)
        & not_collinear(A,B,D)
        & not_collinear(A,D,F)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(D,F) )
     => ( parallel(D,F,A,B) ) ) ).
