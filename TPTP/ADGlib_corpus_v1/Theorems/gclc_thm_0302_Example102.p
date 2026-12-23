%------------------------------------------------------------------------------
% File     : gclc_thm_0302_Example102 (original name: thm_0302_Example102.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 102 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OB = OC$; $OA = OB$; $DB = DC$; $D$, $A$, $B$ are collinear; $EA \perp AO$;
%            $EC \perp CO$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A \neq O$, $A \neq D$, \ldots (9
%            in all). Then $DE \parallel BC$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0302_Example102.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 24.296 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 11.322 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.715 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 11.694 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 10.053 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.836 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.955 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 6.0 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, perpendicular, not_collinear, not_equal, parallel
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 35 25; point B 90 25; point C 58 68; med ma B C; med mc A B;
%            intersec O ma mc; line a B C; intersec H ma a; line c A B; intersec D ma c; line ao A O;
%            line co C O; perp pa A ao; perp pc C co; intersec E pa pc
%          : Translated automatically.
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of the steps of Newclid's
%            proof: 61 -> 22. (Some steps were proved with draft axioms; the cut problem itself is proved with
%            the current axioms.)
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 22 -> 21.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 21 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 14.
fof(gclc_thm_0302_example102,conjecture,
    ! [O,B,C,A,D,E] :
      ( ( congruent(O,B,O,C)
        & congruent(O,A,O,B)
        & congruent(D,B,D,C)
        & collinear(D,A,B)
        & perpendicular(E,A,A,O)
        & perpendicular(E,C,C,O)
        & not_collinear(A,B,C)
        & not_equal(A,O)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(C,O)
        & not_equal(C,E)
        & not_equal(D,E)
        & not_equal(B,C) )
     => ( parallel(D,E,B,C) ) ) ).
