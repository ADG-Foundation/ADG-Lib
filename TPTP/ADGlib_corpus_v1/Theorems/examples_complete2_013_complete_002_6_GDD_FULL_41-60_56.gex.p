%------------------------------------------------------------------------------
% File     : examples_complete2_013_complete_002_6_GDD_FULL_41-60_56.gex (original name: examples/complete2/013/complete_002_6_GDD_FULL_41-60_56.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_41-60_56 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABM$; $D$, $A$, $B$ are collinear; $O$, $D$, $M$ are
%            collinear; $\angle[AB,AM] = \angle[BM,AB]$; $EM \parallel AO$; $AE \perp AO$. Non-degeneracy:
%            $A$, $B$, $M$ are not collinear, $D$, $E$, $M$ are not collinear, $A \neq D$, \ldots (9 in all).
%            Then $EM = DM$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/013/complete_002_6_GDD_FULL_41-60_56.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 12.306 s, urr 2.961 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.457 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.521 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.189 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.510 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.461 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.399 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            59.1 s / 58.7 s; 24 / 48 cores: 13.6 s / 11.4 s; tuned 24-strategy portfolio, 24 cores: 7.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, fullAngle = ..., parallel, perpendicular,
%                                      not_collinear, not_equal, congruent
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: m a b = iso_triangle m a b; o = circle o a b m; d = on_line d m o, on_line d a
%            b; e = on_tline e a a o, on_pline e m a o ? cong m e m d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 premises cut 18 -> 16.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 11.
fof(examples_complete2_013_complete_002_6_gdd_full_41_60_56_gex,conjecture,
    ! [O,A,B,M,D,E] :
      ( ( circumcenter(O,A,B,M)
        & collinear(D,A,B)
        & collinear(O,D,M)
        & fullAngle(A,B,A,M) = fullAngle(B,M,A,B)
        & parallel(E,M,A,O)
        & perpendicular(A,E,A,O)
        & not_collinear(A,B,M)
        & not_collinear(D,E,M)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,O)
        & not_equal(A,B)
        & not_equal(A,M)
        & not_equal(B,M)
        & not_equal(E,M) )
     => ( congruent(E,M,D,M) ) ) ).
