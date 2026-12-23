%------------------------------------------------------------------------------
% File     : gclc_thm_0229_Example29 (original name: thm_0229_Example29.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 29 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OB = OC$; $OA = OC$; $PB \perp BC$; $PA = PB$; $QA = QC$; $QC \perp BC$.
%            Non-degeneracy: $B$, $C$, $A$ are not collinear, $B$, $A$, $O$ are not collinear, $B$, $A$, $P$
%            are not collinear, \ldots (6 in all). Then $\frac{QC}{OB} = \frac{OB}{PB}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0229_Example29.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 325.986 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 108.475 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 154.677 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 60.123 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 9.575 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.455 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.518 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 21.1 s / 15.4 s; tuned 24-strategy portfolio, 24 cores: 12.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   6 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, not_collinear, not_equal, ratio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point B 20 20; point C 70 20; point A 55 60; med ma B C; med mb A C;
%            intersec O ma mb; line bc B C; perp p B bc; med mc A B; intersec P p mc; perp q C bc;
%            intersec Q mb q
%          : Translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 41 -> 20. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 20 -> 19.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 12.
fof(gclc_thm_0229_example29,conjecture,
    ! [O,B,C,A,P,Q] :
      ( ( congruent(O,B,O,C)
        & congruent(O,A,O,C)
        & perpendicular(P,B,B,C)
        & congruent(P,A,P,B)
        & congruent(Q,A,Q,C)
        & perpendicular(Q,C,B,C)
        & not_collinear(B,C,A)
        & not_collinear(B,A,O)
        & not_collinear(B,A,P)
        & not_equal(B,C)
        & not_equal(B,P)
        & not_equal(C,Q) )
     => ( ratio(length(Q,C),length(O,B)) = ratio(length(O,B),length(P,B)) ) ) ).
