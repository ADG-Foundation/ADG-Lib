%------------------------------------------------------------------------------
% File     : examples_complete2_003_complete_013_7_Book_00EE_11_E077-38.gex (original name: examples/complete2/003/complete_013_7_Book_00EE_11_E077-38.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_11_E077-38 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = BD$; $CD = BD$; $DF = AD$; $\angle[BC,BF] = \angle[BF,BE]$; $BD \perp BE$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A \neq F$, $B \neq D$, \ldots (8 in all). Then
%            $\angle[AB,AF] = \angle[AF,AC]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/003/complete_013_7_Book_00EE_11_E077-38.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.365 s, urr 12.341 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.996 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.449 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.365 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.007 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.954 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.850 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 11.2 s / 6.6 s; tuned 24-strategy portfolio, 24 cores: 3.2 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   5 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, fullAngle = ..., perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = circumcenter d a b c; e = lc_tangent e b d; f =
%            angle_bisector f e b c, on_circle f d a; g = foot g f b c; h = foot h f b e ? eqangle b a a f f a
%            a c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 2 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 premises cut 14 -> 12.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 12 -> 9.
fof(examples_complete2_003_complete_013_7_book_00ee_11_e077_38_gex,conjecture,
    ! [A,D,B,C,F,E] :
      ( ( congruent(A,D,B,D)
        & congruent(C,D,B,D)
        & congruent(D,F,A,D)
        & fullAngle(B,C,B,F) = fullAngle(B,F,B,E)
        & perpendicular(B,D,B,E)
        & not_collinear(A,B,C)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(A,B)
        & not_equal(A,C) )
     => ( fullAngle(A,B,A,F) = fullAngle(A,F,A,C) ) ) ).
