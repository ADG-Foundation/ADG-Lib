%------------------------------------------------------------------------------
% File     : gclc_thm_0338_Example138 (original name: thm_0338_Example138.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 138 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OB = OC$; $OA = OC$; $LO \perp AB$; $OL = OA$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $C \neq L$, $O \neq L$, \ldots (6 in all). Then $\angle[CA,CL] = \angle[CL,CB]$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0338_Example138.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.692 s, urr 8.032 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.907 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.969 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 3.505 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.854 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.250 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.628 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            20.0 s / 19.3 s; 24 / 48 cores: 1.9 s / 1.4 s; tuned 24-strategy portfolio, 24 cores: 1.3 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   10 (   4 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 30; point B 90 30; point C 73 85; line c A B; med mc B C;
%            med mb A C; intersec O mc mb; circle k O A; perp l O c; intersec2 L1 L l k
%          : Translated automatically.
%          : Reduced: 2026-11-13 dropped 27 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 13 -> 12; proved
%            again with the full ADGlib (0.440 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 12 -> 10.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 10 -> 7.
fof(gclc_thm_0338_example138,conjecture,
    ! [O,B,C,A,L] :
      ( ( congruent(O,B,O,C)
        & congruent(O,A,O,C)
        & perpendicular(L,O,A,B)
        & congruent(O,L,O,A)
        & not_collinear(A,B,C)
        & not_equal(C,L)
        & not_equal(O,L)
        & not_equal(A,B)
        & not_equal(C,A)
        & not_equal(C,B) )
     => ( fullAngle(C,A,C,L) = fullAngle(C,L,C,B) ) ) ).
