%------------------------------------------------------------------------------
% File     : GM_thm_flenner_1 (original name: thm_flenner_1.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Flenner, theorem 1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $AC = CB$; $D$ is the midpoint of $AC$; $E$ is the midpoint of $BC$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $E \neq C$, $E \neq D$, \ldots (5 in all). Then
%            $\angle[EC,ED] = \angle[AB,AC]$.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_flenner_1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.18 s, urr 1.77 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.557 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.781 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.831 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.442 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.342 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.546 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            5.1 s / 5.0 s; 24 / 48 cores: 0.4 s / 0.2 s; tuned 24-strategy portfolio, 24 cores: 0.2 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    8 (   3 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : not_collinear, isoscelesStrict, midpoint, fullAngle = ...,
%                                      not_equal
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature.
%          : Premises: 2026-11-16 all 4 premises are used by Vampire's proof.
%          : Rerun: 2026-11-17 all 4 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(thm_flenner_1,conjecture,
    ![A,B,C,D,E] :
      ( ( not_collinear(A,B,C)
        & isoscelesStrict(A,C,B)
        & midpoint(D,A,C)
        & midpoint(E,B,C)
        & not_equal(E,C)
        & not_equal(E,D)
        & not_equal(A,B)
        & not_equal(A,C) )
     => fullAngle(E,C,E,D) = fullAngle(A,B,A,C) ) ).
