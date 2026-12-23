%------------------------------------------------------------------------------
% File     : GM_thm_goldstein_1 (original name: thm_goldstein_1.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Goldstein, theorem 1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $ABCD$ is a quadrilateral; $AB = AD$; $CB = CD$. Order and orientation: $C$ lies
%            strictly between $A$ and $E$. Then $BE = DE$.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_goldstein_1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 79.886 s, urr 256.946 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.873 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.95 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.402 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.638 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.801 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.790 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 7.9 s / 3.6 s; tuned 24-strategy portfolio, 24 cores: 1.6 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    4 (   3 main;    0 non-degeneracy;    1 order/orientation)
%            Predicates used         : quadrilateral, between, congruent
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature (pilot version).
%          : Premises: 2026-11-16 all 5 premises are used by Vampire's proof.
%          : Rerun: 2026-11-17 all 5 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 5 -> 4.
fof(thm_goldstein_1,conjecture,
    ! [A,B,C,D,E] :
      ( ( quadrilateral(A,B,C,D)
        & between(A,C,E)
        & congruent(A,B,A,D)
        & congruent(C,B,C,D) )
     => congruent(B,E,D,E) ) ).
