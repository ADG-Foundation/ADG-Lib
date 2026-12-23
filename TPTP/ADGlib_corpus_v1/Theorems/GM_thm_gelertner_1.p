%------------------------------------------------------------------------------
% File     : GM_thm_gelertner_1 (original name: thm_gelertner_1.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Gelernter, theorem 1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $\angle[BA,BD] = \angle[BD,BC]$; $AD \perp AB$; $DC \perp BC$. Non-degeneracy:
%            $A \neq B$, $A \neq D$, $B$, $C$, $D$ are not collinear, \ldots (6 in all). Then $AD = CD$.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_gelertner_1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.188 s, urr 1.935 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.113 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.504 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.195 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.394 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.341 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.341 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            51.9 s / 52.0 s; 24 / 48 cores: 3.3 s / 2.2 s; tuned 24-strategy portfolio, 24 cores: 1.1 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    9 (   3 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., perpendicular, not_equal, not_collinear, congruent
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature (pilot version).
%          : Premises: 2026-11-16 cut to those used by Vampire's proof: 24 -> 7.
%          : Rerun: 2026-11-17 all 7 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 7 -> 6.
fof(thm_gelertner_1,conjecture,
    ! [A,B,C,D] :
      ( ( fullAngle(B,A,B,D) = fullAngle(B,D,B,C)
        & perpendicular(A,D,A,B)
        & perpendicular(D,C,B,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_collinear(B,C,D)
        & not_equal(B,D)
        & not_equal(B,C)
        & not_equal(D,C) )
     => ( congruent(A,D,C,D) ) ) ).
