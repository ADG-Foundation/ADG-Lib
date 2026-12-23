%------------------------------------------------------------------------------
% File     : gclc_thm_0322_Example122 (original name: thm_0322_Example122.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 122 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_area_method.ax, ADGlib_constants.ax).
% English  : Assume that $\mathit{signedRatio(A,B,O,E)} = 1$; $\mathit{signedRatio(D,C,O,F)} = 1$;
%            $\mathit{signedRatio(A,D,O\_1,E\_1)} = 1$; $\mathit{signedRatio(B,C,O\_1,F\_1)} = 1$.
%            Non-degeneracy: $O \neq E$, $O \neq F$, $O_1 \neq E_1$, \ldots (6 in all). Then
%            $EF \parallel F_1E_1$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0322_Example122.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.846 s (2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.865 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.063 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 28.663 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 8.211 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.398 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 16.025 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.0 s / 2.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            8.1 s / not proved; 24 / 48 cores: 0.7 s / 0.5 s; tuned 24-strategy portfolio, 24 cores: 0.6 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   10 (   4 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : signedRatio = ..., not_equal, parallel
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 40 20; point B 90 20; point C 75 50; point D 55 40; line cd C D;
%            line ab A B; intersec O ab cd; line bc B C; line ad A D; intersec O_1 bc ad; translate E A B O;
%            translate F D C O; translate E_1 A D O_1; translate F_1 B C O_1
%          : Translated automatically.
%          : 2026-11-22: each 'translate X A B C' now as signedRatio(A,B,C,X) = one (was parallel + congruent + parallel).
%          : 2026-11-25 proved as a whole (Vampire casc, 48 cores, full library, 405.481 s on a 48-core server);
%            premises: ground cut (points as constants, each premise a hypothesis) 156 -> 10. Cutting premises
%            makes the conjecture stronger.
%          : 2026-11-25 the ground-cut conjecture (10 premises) proved as a whole on the same server in 0.846 s;
%            moved from Unknown/gclc.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0322_example122,conjecture,
    ! [O,A,B,C,D,O_1,E,F,E_1,F_1] :
      ( ( signedRatio(A,B,O,E) = one
        & signedRatio(D,C,O,F) = one
        & signedRatio(A,D,O_1,E_1) = one
        & signedRatio(B,C,O_1,F_1) = one
        & not_equal(O,E)
        & not_equal(O,F)
        & not_equal(O_1,E_1)
        & not_equal(O_1,F_1)
        & not_equal(E,F)
        & not_equal(E_1,F_1) )
     => ( parallel(E,F,F_1,E_1) ) ) ).
