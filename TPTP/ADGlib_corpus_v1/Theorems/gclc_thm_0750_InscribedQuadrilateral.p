%------------------------------------------------------------------------------
% File     : gclc_thm_0750_InscribedQuadrilateral (original name: thm_0750_InscribedQuadrilateral.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Quadrilateral Inscribed in Circle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OA = OB$; $OC = OA$; $OD = OA$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $A$, $B$, $D$ are not collinear, $A \neq O$, \ldots (7 in all). Then
%            $\angle[CA,CB] = \angle[DA,DB]$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0750_InscribedQuadrilateral.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.556 s, urr 0.235 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.339 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.562 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.426 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.444 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.495 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.496 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            17.0 s / 16.8 s; 24 / 48 cores: 1.2 s / 0.7 s; tuned 24-strategy portfolio, 24 cores: 0.6 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   10 (   3 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 40 20; point B 70 20; point X 56 45; line ax A X; med m A B;
%            intersec O ax m; circle k O A; oncircle C O A; oncircle D O A
%          : Translated automatically.
%          : Rerun: 2026-11-17 all 9 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 9 -> 6.
fof(gclc_thm_0750_inscribedquadrilateral,conjecture,
    ! [O,A,B,C,D] :
      ( ( congruent(O,A,O,B)
        & congruent(O,C,O,A)
        & congruent(O,D,O,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_equal(A,O)
        & not_equal(C,A)
        & not_equal(C,B)
        & not_equal(D,A)
        & not_equal(D,B) )
     => ( fullAngle(C,A,C,B) = fullAngle(D,A,D,B) ) ) ).
