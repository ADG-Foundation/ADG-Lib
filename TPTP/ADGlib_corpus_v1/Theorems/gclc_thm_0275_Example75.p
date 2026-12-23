%------------------------------------------------------------------------------
% File     : gclc_thm_0275_Example75 (original name: thm_0275_Example75.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 75 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OB = OA$; $C$, $A$, $B$ are collinear; $EC \perp OC$; $EB \perp OB$; $DC \perp OC$;
%            $DA \perp OA$. Non-degeneracy: $A$, $O$, $D$ are not collinear, $A \neq O$, $A \neq C$, \ldots
%            (11 in all). Then $C$ is the midpoint of $DE$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0275_Example75.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 196.908 s, urr 30.718 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 36.609 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.643 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 19.392 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 7.564 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.429 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.488 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 48.5 s / 42.1 s; tuned 24-strategy portfolio, 24 cores: 5.5 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   17 (   6 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, perpendicular, not_collinear, not_equal, midpoint
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 40; point O 50 40; oncircle B O A; circle k O A; online C A B;
%            line oc O C; perp p C oc; line ob O B; line oa O A; perp q B ob; perp r A oa; intersec E p q;
%            intersec D p r
%          : Translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 39 -> 21. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 21 -> 20.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 20 -> 19.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 16.
fof(gclc_thm_0275_example75,conjecture,
    ! [O,B,A,C,E,D] :
      ( ( congruent(O,B,O,A)
        & collinear(C,A,B)
        & perpendicular(E,C,O,C)
        & perpendicular(E,B,O,B)
        & perpendicular(D,C,O,C)
        & perpendicular(D,A,O,A)
        & not_collinear(A,O,D)
        & not_equal(A,O)
        & not_equal(A,C)
        & not_equal(O,B)
        & not_equal(O,C)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(C,D)
        & not_equal(E,D)
        & not_equal(D,A) )
     => ( midpoint(C,D,E) ) ) ).
