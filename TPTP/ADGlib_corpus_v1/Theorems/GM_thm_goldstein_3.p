%------------------------------------------------------------------------------
% File     : GM_thm_goldstein_3 (original name: thm_goldstein_3.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Goldstein, theorem 3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $TURS$ is a quadrilateral; $UR = TS$; $\angle[ST,SR] = \angle[RS,RU]$.
%            Non-degeneracy: $S \neq T$, $S \neq R$, $R \neq U$, \ldots (4 in all). Order and orientation: $T$
%            and $U$ lie on the same side of $SR$. Then $\angle[TS,TU] = \angle[UT,UR]$.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_goldstein_3
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 79.48 s, urr 50.531 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.731 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.824 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.781 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.494 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.496 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.486 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.2 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 15.2 s / 9.2 s; tuned 24-strategy portfolio, 24 cores: 1.4 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    8 (   3 main;    4 non-degeneracy;    1 order/orientation)
%            Predicates used         : quadrilateral, congruent, fullAngle = ..., sameSide, not_equal
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature (pilot version).
%          : Premises: 2026-11-16 all 4 premises are used by Vampire's proof.
%          : Rerun: 2026-11-17 all 4 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(thm_goldstein_3,conjecture,
    ![T,U,R,S] :
      ( ( quadrilateral(T,U,R,S)
        & congruent(U,R,T,S)
        & fullAngle(S,T,S,R) = fullAngle(R,S,R,U)
        & sameSide(S,R,T,U)
        & not_equal(S,T)
        & not_equal(S,R)
        & not_equal(R,U)
        & not_equal(T,U) )
     => fullAngle(T,S,T,U) = fullAngle(U,T,U,R) ) ).
