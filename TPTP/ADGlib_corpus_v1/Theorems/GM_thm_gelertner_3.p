%------------------------------------------------------------------------------
% File     : GM_thm_gelertner_3 (original name: thm_gelertner_3.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Gelernter, theorem 3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $ABC$ is a triangle; $BM = MC$; the angle $MEC$ is right; the angle $BDM$ is right.
%            Order and orientation: $M$ lies strictly between $B$ and $C$; \ldots (3 in all). Then $BD = EC$.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_gelertner_3
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 8.66 s, urr 7.06 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.718 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.772 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.418 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.296 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.463 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.310 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 44.0 s.
% Syntax   : Number of points        :    6
%            Number of premises      :    7 (   4 main;    0 non-degeneracy;    3 order/orientation)
%            Predicates used         : triangleNdg, between, congruent, rightAngle
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature.
%          : Premises: 2026-11-16 all 7 premises are used by Vampire's proof.
%          : Rerun: 2026-11-17 all 7 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(thm_gelertner_3,conjecture,
    ![A,B,C,D,E,M] :
      ( ( triangleNdg(A,B,C)
        & between(B,M,C)
        & congruent(B,M,M,C)
        & between(A,D,M)
        & between(D,M,E)
        & rightAngle(M,E,C)
        & rightAngle(B,D,M) )
     => congruent(B,D,E,C) ) ).
