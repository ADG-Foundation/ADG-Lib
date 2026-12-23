%------------------------------------------------------------------------------
% File     : gclc_thm_0090_Midpoint (original name: thm_0090_Midpoint.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Triangle median line
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B_1$ is the midpoint of $BC$; $A_1$ is the midpoint of $AC$. Non-degeneracy:
%            $A \neq B$, $A \neq C$, $B \neq C$, \ldots (4 in all). Then $A_1B_1 \parallel AB$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0090_Midpoint.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.228 s, urr 0.294 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.238 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.167 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.243 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.292 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.293 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.292 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            0.8 s / 0.8 s; 24 / 48 cores: 0.1 s / 0.1 s; tuned 24-strategy portfolio, 24 cores: 0.1 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    6 (   2 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, not_equal, parallel
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 10; point B 70 10; point C 35 40; midpoint B_1 B C;
%            midpoint A_1 A C
%          : Translated automatically.
%          : Rerun: 2026-11-17 all 6 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

fof(gclc_thm_0090_midpoint,conjecture,
    ! [B_1,B,C,A_1,A] :
      ( ( midpoint(B_1,B,C)
        & midpoint(A_1,A,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C) 
        & not_equal(A_1,B_1))
     => ( parallel(A_1,B_1,A,B) ) ) ).
