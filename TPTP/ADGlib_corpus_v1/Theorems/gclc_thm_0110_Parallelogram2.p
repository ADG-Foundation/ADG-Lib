%------------------------------------------------------------------------------
% File     : gclc_thm_0110_Parallelogram2 (original name: thm_0110_Parallelogram2.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Parallelogram Theorem 2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \parallel BC$; $DC \parallel AB$; $E$, $A$, $C$ are collinear; $E$, $B$, $D$ are
%            collinear. Non-degeneracy: $A$, $B$, $E$ are not collinear, $A$, $D$, $E$ are not collinear,
%            $A \neq C$, \ldots (9 in all). Then $E$ is the midpoint of $AC$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0110_Parallelogram2.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.997 s, urr 15.744 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.292 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.55 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.283 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.495 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.596 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.545 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            7.3 s / 7.1 s; 24 / 48 cores: 0.4 s / 0.2 s; tuned 24-strategy portfolio, 24 cores: 0.2 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   13 (   4 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, collinear, not_collinear, not_equal, midpoint
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 80 20; point C 97.60 51.50; line ab A B; line bc B C;
%            parallel p A bc; parallel q C ab; intersec D p q; line ac A C; line bd B D; intersec E ac bd
%          : Translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 22 -> 14; proved
%            again with the full ADGlib (48.517 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 14 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 11.
fof(gclc_thm_0110_parallelogram2,conjecture,
    ! [D,A,B,C,E] :
      ( ( parallel(D,A,B,C)
        & parallel(D,C,A,B)
        & collinear(E,A,C)
        & collinear(E,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,D,E)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,A)
        & not_equal(A,B) )
     => ( midpoint(E,A,C) ) ) ).
