%------------------------------------------------------------------------------
% File     : gclc_thm_0269_Example69 (original name: thm_0269_Example69.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 69 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DC \parallel AB$; $DA \parallel BC$; $A_1$ is the midpoint of $AB$; $C_1$ is the
%            midpoint of $CD$; $O$, $A$, $C$ are collinear; $O$, $B$, $D$ are collinear. Non-degeneracy: $A$,
%            $D$, $O$ are not collinear, $C$, $D$, $O$ are not collinear, $A \neq C$, \ldots (11 in all). Then
%            $A_1$, $C_1$, $O$ are collinear.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0269_Example69.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 10.608 s, urr 91.646 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.500 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.516 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 3.345 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.645 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.636 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.636 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            161.5 s / 20.7 s; 24 / 48 cores: 1.9 s / 1.5 s; tuned 24-strategy portfolio, 24 cores: 2.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   6 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, midpoint, collinear, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 90 20; point C 110 70; line ab A B; line bc B C;
%            parallel cd C ab; parallel ad A bc; intersec D cd ad; midpoint A_1 A B; midpoint B_1 B C;
%            midpoint C_1 C D; midpoint D_1 D A; line ac A C; line bd B D; intersec O ac bd
%          : Translated automatically.
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of the steps of Newclid's
%            proof: 120 -> 28. (Step 22 was proved with draft axioms; the cut problem itself is proved with
%            the current axioms.)
%          : Rerun: 2026-11-17 2026-11-17 proved again on the current axioms with full ADGlib (-s -11 -urr
%            full) in 24.640 s; cut 28 -> 20 not proved again, premises kept; 26 axioms used..
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 28 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 17.
fof(gclc_thm_0269_example69,conjecture,
    ! [D,C,A,B,A_1,C_1,O] :
      ( ( parallel(D,C,A,B)
        & parallel(D,A,B,C)
        & midpoint(A_1,A,B)
        & midpoint(C_1,C,D)
        & collinear(O,A,C)
        & collinear(O,B,D)
        & not_collinear(A,D,O)
        & not_collinear(C,D,O)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(C,D)
        & not_equal(A_1,O)
        & not_equal(C_1,O) )
     => ( collinear(A_1,C_1,O) ) ) ).
