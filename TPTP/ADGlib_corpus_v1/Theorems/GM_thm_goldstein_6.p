%------------------------------------------------------------------------------
% File     : GM_thm_goldstein_6 (original name: thm_goldstein_6.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Goldstein, theorem 6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $ABCD$ is a square; $E$ is the midpoint of $AB$; $F$ is the midpoint of $BC$; $G$ is
%            the midpoint of $DC$; $H$ is the midpoint of $DA$. Then triangles $EFG$ and $EHG$ are congruent.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_goldstein_6
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 736.754 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 103.020 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 473.689 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 90.708 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 43.065 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 34.467 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 34.629 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.0 s / 3.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :    5 (   5 main;    0 non-degeneracy;    0 order/orientation)
%            Predicates used         : square, midpoint, congruentTriangles
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature (pilot version).
%          : Proved: 2026-11-16 in parts (not as a whole, nor with top-N axioms): every step of the original
%            GM file is proved; GM_thm_goldstein_6_needed_axioms.p is the whole problem with only the needed
%            axioms.
%          : Premises: 2026-11-16 all 5 premises are used by Vampire's proof with the needed axioms.
%          : Moved from Unknown/vampire_proved_in_parts on 2026-11-21 (proved as a whole with its own axioms); premises 5 -> 5.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gm_thm_goldstein_6,conjecture,
    ! [A,B,C,D,E,F,G,H] :
      ( ( square(A,B,C,D)
        & midpoint(E,A,B)
        & midpoint(F,B,C)
        & midpoint(G,D,C)
        & midpoint(H,D,A) )
     => ( congruentTriangles(E,F,G,E,H,G) ) ) ).
