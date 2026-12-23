%------------------------------------------------------------------------------
% File     : GM_thm_gelertner_4 (original name: thm_gelertner_4.p) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Gelernter, theorem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_GM.ax).
% English  : Assume that $ABCD$ is a quadrilateral; $E$ is the midpoint of $AB$; $F$ is the midpoint of $AC$;
%            $G$ is the midpoint of $CD$; $H$ is the midpoint of $BD$. Non-degeneracy: $E$, $F$, $G$ are not
%            collinear. Then $EFGH$ is a parallelogram.
%
% Refs     : [JN26] Janicic, Narboux, Geometry Machine Revisited, Annals of Mathematics and Artificial
%            Intelligence, 2026.
% Source   : [JN26] theorem thm_gelertner_4
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 17.001 s, urr 30.369 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.696 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.839 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.681 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.545 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.546 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.494 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.5 s / 0.5 s; 24 / 48 cores: 0.7 s / 0.5 s; tuned 24-strategy portfolio, 24 cores: 0.6 s.
% Syntax   : Number of points        :    8
%            Number of premises      :    6 (   5 main;    1 non-degeneracy;    0 order/orientation)
%            Predicates used         : quadrilateral, midpoint, not_collinear, parallelogram
%
% Comments : Source: GM.
%          : Geometry Machine conjecture in the ADGlib signature.
%          : Premises: 2026-11-16 all 6 premises are used by Vampire's proof.
%          : Rerun: 2026-11-17 all 6 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(thm_gelertner_4,conjecture,
    ![A,B,C,D,E,F,G,H] :
      ( ( quadrilateral(A,B,C,D)
        & midpoint(E,A,B)
        & midpoint(F,A,C)
        & midpoint(G,C,D)
        & midpoint(H,B,D)
        & not_collinear(E,F,G) )
     => parallelogram(E,F,G,H) ) ).
