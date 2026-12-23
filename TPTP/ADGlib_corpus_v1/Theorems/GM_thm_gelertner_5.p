%------------------------------------------------------------------------------
% File     : GM_thm_gelertner_5 (original name: thm_gelertner_5.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Gelernter, theorem 5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $ABCD$ is a quadrilateral; $AD \parallel BC$; $E$ is the midpoint of $AC$; $F$ is the
%            midpoint of $BD$. Non-degeneracy: $A \neq D$, $B \neq C$. Order and orientation: $E$ lies
%            strictly between $M$ and $F$; \ldots (2 in all). Then $MB = MA$.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_gelertner_5
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.437 s, urr 179.255 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.903 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.941 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.383 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.919 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.869 s (2026-12-05, after removing an unused quantified point).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.870 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.7 s / 2.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 6.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :    8 (   4 main;    2 non-degeneracy;    2 order/orientation)
%            Predicates used         : quadrilateral, parallel, midpoint, between, not_equal, congruent
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature.
%          : Premises: 2026-11-16 all 10 premises are used by Vampire's proof.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 10 -> 9.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 9 -> 7.
%          : 2026-12-05: point K, no longer occurring after the premise cut, removed from the quantifier.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(thm_gelertner_5,conjecture,
    ! [A,B,C,D,E,F,M] :
      ( ( quadrilateral(A,B,C,D)
         & parallel(A,D,B,C)
         & midpoint(E,A,C)
         & midpoint(F,B,D)
         & between(M,E,F)
         & between(A,M,B)
         & not_equal(A,D)
         & not_equal(B,C) )
     => ( congruent(M,B,M,A) ) ) ).
