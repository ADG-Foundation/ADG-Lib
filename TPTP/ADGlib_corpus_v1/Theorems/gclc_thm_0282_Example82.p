%------------------------------------------------------------------------------
% File     : gclc_thm_0282_Example82 (original name: thm_0282_Example82.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 82 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$ is the midpoint of $AB$; $G$ is the foot of the perpendicular from $F$ to $PQ$;
%            $P$ is the foot of the perpendicular from $A$ to $BC$; $Q$ is the foot of the perpendicular from
%            $B$ to $AC$. Non-degeneracy: $F$, $Q$, $G$ are not collinear, $B \neq C$, $A \neq C$, \ldots (9
%            in all). Then $G$ is the midpoint of $QP$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0282_Example82.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 21.701 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 13.166 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 19.499 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 32.996 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 7.537 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.651 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.746 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            21.1 s / 21.0 s; 24 / 48 cores: 1.3 s / 0.7 s; tuned 24-strategy portfolio, 24 cores: 0.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   4 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, foot, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 90 20; point C 70 70; midpoint F A B; line ab A B;
%            line ac A C; line bc B C; foot P A bc; foot Q B ac; line pq P Q; foot G F pq
%          : Translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 56 -> 23. Cutting premises makes the conjecture stronger.
%          : 2026-11-18: premises cut from 23 to 18, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 18 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 13.
fof(gclc_thm_0282_example82,conjecture,
    ! [F,A,B,G,P,Q,C] :
      ( ( midpoint(F,A,B)
        & foot(G,F,P,Q)
        & foot(P,A,B,C)
        & foot(Q,B,A,C)
        & not_collinear(F,Q,G)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(P,Q)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(P,G) )
     => ( midpoint(G,Q,P) ) ) ).
