%------------------------------------------------------------------------------
% File     : gclc_thm_0301_Example101 (original name: thm_0301_Example101.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 101 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC \perp BC$; $AE = AB$; $EA \perp AB$; $FE \parallel AB$; $FB \perp AB$; $P$, $A$,
%            $F$ are collinear; $P$, $B$, $E$ are collinear. Non-degeneracy: $C$, $B$, $A$ are not collinear,
%            $B$, $A$, $F$ are not collinear, $C \neq P$, \ldots (11 in all). Then
%            $\angle[CA,CP] = \angle[CP,CB]$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0301_Example101.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 21.516 s, urr 39.969 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.410 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.179 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 8.066 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.174 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.511 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.326 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            118.0 s / 128.6 s; 24 / 48 cores: 12.1 s / 9.2 s; tuned 24-strategy portfolio, 24 cores: 3.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   18 (   7 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, parallel, collinear, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point C 40 30; point B 65 30; line bc B C; perp pc C bc; online A pc;
%            line c A B; perp f B c; perp e A c; circle k A B; intersec2 E E_1 k e; perp ef E e;
%            intersec F ef f; line af A F; line be B E; intersec P af be
%          : Translated automatically.
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of the steps of Newclid's
%            proof: 62 -> 26. (Some steps were proved with draft axioms; the cut problem itself is proved with
%            the current axioms.)
%          : Rerun: 2026-11-17 premises cut 26 -> 23.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 23 -> 20.
%          : Premises: 2026-12-04 other premises not used by the 24-strategy portfolio proof removed: 20 -> 19; points no longer occurring removed: E_1.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 15.
fof(gclc_thm_0301_example101,conjecture,
    ! [A,C,B,E,F,P] :
      ( ( perpendicular(A,C,B,C)
        & congruent(A,E,A,B)
        & perpendicular(E,A,A,B)
        & parallel(F,E,A,B)
        & perpendicular(F,B,A,B)
        & collinear(P,A,F)
        & collinear(P,B,E)
        & not_collinear(C,B,A)
        & not_collinear(B,A,F)
        & not_equal(C,P)
        & not_equal(B,A)
        & not_equal(B,P)
        & not_equal(A,E)
        & not_equal(A,P)
        & not_equal(E,F)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(F,B) )
     => ( fullAngle(C,A,C,P) = fullAngle(C,P,C,B) ) ) ).
