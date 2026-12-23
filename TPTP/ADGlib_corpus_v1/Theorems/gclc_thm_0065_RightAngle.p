%------------------------------------------------------------------------------
% File     : gclc_thm_0065_RightAngle (original name: thm_0065_RightAngle.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Right Angle over Circle Diameter
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the midpoint of $AB$; $OC = OA$. Non-degeneracy: $A \neq B$, $A \neq O$,
%            $A \neq C$, \ldots (4 in all). Then $AC \perp CB$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0065_RightAngle.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.567 s, urr 2.295 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.249 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.753 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.677 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.385 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.341 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.334 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            96.3 s / 57.5 s; 24 / 48 cores: 1.3 s / 1.3 s; tuned 24-strategy portfolio, 24 cores: 0.5 s.
% Syntax   : Number of points        :    4
%            Number of premises      :    6 (   2 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, not_equal, perpendicular
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 55; point B 90 55; midpoint O A B; circle k O A; oncircle C O A
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 11 -> 7. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 7 -> 6.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
fof(gclc_thm_0065_rightangle,conjecture,
    ! [O,A,B,C] :
      ( ( midpoint(O,A,B)
        & congruent(O,C,O,A)
        & not_equal(A,B)
        & not_equal(A,O)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( perpendicular(A,C,C,B) ) ) ).
