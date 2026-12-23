%------------------------------------------------------------------------------
% File     : examples_complete2_011_complete_002_6_GDD_FULL_41-60_43.gex (original name: examples/complete2/011/complete_002_6_GDD_FULL_41-60_43.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_41-60_43 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P$, $A$, $F$ are collinear; $P$, $B$, $E$ are collinear; $BF = AB$; $AB \perp BF$;
%            $AC \perp BC$; $AF \perp BE$. Non-degeneracy: $A$, $B$, $P$ are not collinear, $A \neq F$,
%            $B \neq E$, \ldots (8 in all). Then $\angle[AC,CP] = \angle[CP,BC]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/011/complete_002_6_GDD_FULL_41-60_43.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 9.092 s, urr 24.669 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.367 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.494 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.818 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.513 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.512 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.616 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            114.7 s / 114.0 s; 24 / 48 cores: 9.7 s / 4.9 s; tuned 24-strategy portfolio, 24 cores: 1.2 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, not_collinear, not_equal, fullAngle =
%                                      ...
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: c a b = r_triangle c a b; f e = square f e a b; p = on_line p b e, on_line p a
%            f ? eqangle c a c p c p c b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 premises cut 18 -> 16.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 14.
fof(examples_complete2_011_complete_002_6_gdd_full_41_60_43_gex,conjecture,
    ! [P,A,F,B,E,C] :
      ( ( collinear(P,A,F)
        & collinear(P,B,E)
        & congruent(B,F,A,B)
        & perpendicular(A,B,B,F)
        & perpendicular(A,C,B,C)
        & perpendicular(A,F,B,E)
        & not_collinear(A,B,P)
        & not_equal(A,F)
        & not_equal(B,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(C,P) )
     => ( fullAngle(A,C,C,P) = fullAngle(C,P,B,C) ) ) ).
