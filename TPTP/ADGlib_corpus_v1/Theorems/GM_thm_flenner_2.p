%------------------------------------------------------------------------------
% File     : GM_thm_flenner_2 (original name: thm_flenner_2.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Flenner, theorem 2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $\angle[BC,BD] = \angle[BD,BA]$; $AD \perp AB$; $DC \perp BC$. Non-degeneracy:
%            $B \neq C$, $B \neq D$, $B \neq A$, \ldots (5 in all). Order and orientation: $A$ and $C$ lie on
%            opposite sides of $BD$. Then $AD = CD$.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_flenner_2
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.3 s, urr 1.242 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.287 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.807 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.199 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.447 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.445 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.343 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 15.1 s / 8.3 s; tuned 24-strategy portfolio, 24 cores: 1.4 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    9 (   3 main;    5 non-degeneracy;    1 order/orientation)
%            Predicates used         : fullAngle = ..., perpendicular, oppositeSides, congruent, not_equal
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof: 9 -> 7.
%          : Rerun: 2026-11-17 all 7 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 7 -> 5.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 5 -> 4.
fof(thm_flenner_2,conjecture,
    ! [A,B,C,D] :
      ( ( fullAngle(B,C,B,D) = fullAngle(B,D,B,A)
        & perpendicular(A,D,A,B)
        & perpendicular(D,C,B,C)
        & oppositeSides(B,D,A,C)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,A)
        & not_equal(A,D)
        & not_equal(D,C) )
     => ( congruent(A,D,C,D) ) ) ).
