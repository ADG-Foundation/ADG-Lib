%------------------------------------------------------------------------------
% File     : gclc_thm_0070_Altitude (original name: thm_0070_Altitude.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Altitude Center Exists Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $H$, $C$, $C_1$ are collinear; $H$, $B$, $B_1$ are collinear; $A_1$ is the foot of
%            the perpendicular from $A$ to $BC$; $B_1$ is the foot of the perpendicular from $B$ to $AC$;
%            $C_1$ is the foot of the perpendicular from $C$ to $AB$. Non-degeneracy: $B \neq C$, $A \neq C$,
%            $A \neq B$, \ldots (9 in all). Then $A$, $H$, $A_1$ are collinear.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0070_Altitude.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.228 s, urr 3.837 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.678 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.737 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.598 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.342 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.341 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.443 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 1.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            9.6 s / 9.6 s; 24 / 48 cores: 0.8 s / 0.6 s; tuned 24-strategy portfolio, 24 cores: 0.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   5 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, foot, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 80 20; point C 60 70; line bc B C; line ab A B;
%            line ac A C; foot A_1 A bc; foot B_1 B ac; foot C_1 C ab; line ha A A_1; line hb B B_1;
%            line hc C C_1; intersec H hc hb
%          : Translated automatically.
%          : Rerun: 2026-11-17 all 15 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 14.
fof(gclc_thm_0070_altitude,conjecture,
    ! [H,C,C_1,B,B_1,A_1,A] :
      ( ( collinear(H,C,C_1)
        & collinear(H,B,B_1)
        & foot(A_1,A,B,C)
        & foot(B_1,B,A,C)
        & foot(C_1,C,A,B)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(C,C_1)
        & not_equal(B,B_1)
        & not_equal(A,A_1)
        & not_equal(A,H)
        & not_equal(B,H)
        & not_equal(C,H) )
     => ( collinear(A,H,A_1) ) ) ).
