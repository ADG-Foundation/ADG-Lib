%------------------------------------------------------------------------------
% File     : gclc_thm_0297_Example97 (original name: thm_0297_Example97.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 97 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the midpoint of $BC$; $OG = OB$; $OA = OB$; $AB = AG$; $EA \perp BC$; $E$,
%            $B$, $G$ are collinear. Non-degeneracy: $B$, $A$, $E$ are not collinear, $B \neq G$, $B \neq C$,
%            \ldots (5 in all). Then $AE = BE$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0297_Example97.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.453 s, urr 8.047 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.192 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.291 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.921 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.443 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.395 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.442 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 74.6 s / 49.1 s; tuned 24-strategy portfolio, 24 cores: 1.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   11 (   6 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, perpendicular, collinear, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point B 10 50; point C 90 50; midpoint O B C; circle k O B; oncircle G O B;
%            med m B G; intersec2 A A_1 k m; line b B C; perp d A b; line g B G; line c A C; intersec E d g;
%            intersec D d b; intersec F g c
%          : Translated automatically.
%          : Reduced: 2026-11-13 dropped 98 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 22 -> 20; proved
%            again with the full ADGlib (6.453 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 20 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 10.
fof(gclc_thm_0297_example97,conjecture,
    ! [O,B,C,G,A,E] :
      ( ( midpoint(O,B,C)
        & congruent(O,G,O,B)
        & congruent(O,A,O,B)
        & congruent(A,B,A,G)
        & perpendicular(E,A,B,C)
        & collinear(E,B,G)
        & not_collinear(B,A,E)
        & not_equal(B,G)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(E,A) )
     => ( congruent(A,E,B,E) ) ) ).
