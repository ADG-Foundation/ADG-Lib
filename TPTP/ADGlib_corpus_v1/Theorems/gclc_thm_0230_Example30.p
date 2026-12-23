%------------------------------------------------------------------------------
% File     : gclc_thm_0230_Example30 (original name: thm_0230_Example30.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 30 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA \perp BC$; $OA = OB$; $OA = OC$. Non-degeneracy: $C$, $B$, $A$ are not collinear,
%            $C \neq O$, $D \neq A$, \ldots (7 in all). Then
%            $\angle[AO,AD] = \mathit{plus(fullAngle(B,A,B,C),fullAngle(C,A,C,B))}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0230_Example30.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.438 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.802 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.854 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.074 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.497 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.496 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.443 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            107.1 s / 107.1 s; 24 / 48 cores: 6.2 s / 3.5 s; tuned 24-strategy portfolio, 24 cores: 1.3 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   10 (   3 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point C 20 30; point B 110 30; point A 90 95; line ab A B; line ac A C;
%            line bc B C; foot D A bc; med ma A B; med mb A C; intersec O ma mb
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%          : Reduced: 2026-11-14 premises cut to those used by Vampire's proof (casc): 23 -> 13
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 13 -> 8.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 8 -> 7.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 7 -> 5.
fof(gclc_thm_0230_example30,conjecture,
    ! [D,B,C,A,O] :
      ( ( perpendicular(D,A,B,C)
        & congruent(O,A,O,B)
        & congruent(O,A,O,C)
        & not_collinear(C,B,A)
        & not_equal(C,O)
        & not_equal(D,A)
        & not_equal(B,C)
        & not_equal(A,O)
        & not_equal(B,A)
        & not_equal(C,A) )
     => ( fullAngle(A,O,A,D) = plus(fullAngle(B,A,B,C),fullAngle(C,A,C,B)) ) ) ).
