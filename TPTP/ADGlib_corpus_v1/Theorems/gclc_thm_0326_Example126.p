%------------------------------------------------------------------------------
% File     : gclc_thm_0326_Example126 (original name: thm_0326_Example126.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 126 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OB = OC$; $OA = OB$; $B_1C \perp OC$; $B_1B \parallel AC$; $C_1B \perp OB$;
%            $C_1C \parallel AB$. Non-degeneracy: $B$, $C$, $A$ are not collinear, $B$, $C$, $B_1$ are not
%            collinear, $B \neq O$, \ldots (10 in all). Then $\frac{BC}{BC_1} = \frac{B_1C}{BC}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0326_Example126.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 17.462 s, urr 70.402 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.571 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.872 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.252 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.001 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.228 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.221 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 121.8 s / 97.8 s; tuned 24-strategy portfolio, 24 cores: 4.4 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   16 (   6 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, parallel, not_collinear, not_equal, ratio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point B 20 50; point C 70 50; point A 60 105; med ma B C; med mc A B;
%            intersec O ma mc; circle k O B; line oc O C; line ob O B; perp pc C oc; perp pb B ob; line c A B;
%            line b A C; parallel rb B b; parallel rc C c; intersec B_1 pc rb; intersec C_1 pb rc
%          : Translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 41 -> 15. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 15 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 13.
fof(gclc_thm_0326_example126,conjecture,
    ! [O,B,C,A,B_1,C_1] :
      ( ( congruent(O,B,O,C)
        & congruent(O,A,O,B)
        & perpendicular(B_1,C,O,C)
        & parallel(B_1,B,A,C)
        & perpendicular(C_1,B,O,B)
        & parallel(C_1,C,A,B)
        & not_collinear(B,C,A)
        & not_collinear(B,C,B_1)
        & not_equal(B,O)
        & not_equal(B,C_1)
        & not_equal(C,A)
        & not_equal(C,O)
        & not_equal(C,C_1)
        & not_equal(B_1,C)
        & not_equal(B_1,B)
        & not_equal(A,B) )
     => ( ratio(length(B,C),length(B,C_1)) = ratio(length(B_1,C),length(B,C)) ) ) ).
