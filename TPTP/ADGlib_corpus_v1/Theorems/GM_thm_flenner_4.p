%------------------------------------------------------------------------------
% File     : GM_thm_flenner_4 (original name: thm_flenner_4.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Flenner, theorem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $\angle[AB,AC] = \angle[EF,ED]$; $FG = CF$; $DG = BC$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $A \neq B$, $A \neq C$, \ldots (5 in all). Order and orientation: $B$, $G$,
%            $C$, $D$ lie on a line in this order; \ldots (3 in all). Then triangles $ABC$ and $EDG$ are
%            congruent.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_flenner_4
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 36.957 s, urr 7.485 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.922 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.383 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 13.867 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.677 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.881 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.831 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.8 s / 3.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    7
%            Number of premises      :   11 (   3 main;    5 non-degeneracy;    3 order/orientation)
%            Predicates used         : not_collinear, between_4, between, fullAngle = ..., congruent,
%                                      congruentTriangles, not_equal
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

fof(thm_flenner_4,conjecture,
    ![A,B,C,D,E,F,G] :
      ( ( not_collinear(A,B,C)
        & between_4(B,G,C,D)
        & between(E,F,G)
        & between(A,F,C)
        & fullAngle(A,B,A,C) = fullAngle(E,F,E,D)
        & congruent(F,G,C,F)
        & congruent(D,G,B,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(E,F)
        & not_equal(E,D) )
     => congruentTriangles(A,B,C,E,D,G) ) ).
