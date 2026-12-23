%------------------------------------------------------------------------------
% File     : gclc_thm_0291_Example91 (original name: thm_0291_Example91.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 91 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the midpoint of $CD$; $OE = OC$; $AC \perp CD$; $AE \perp OE$; $F$, $D$, $E$
%            are collinear; $FC \perp CD$. Non-degeneracy: $E$, $A$, $F$ are not collinear, $C \neq D$,
%            $D \neq E$, \ldots (7 in all). Then $AF = AE$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0291_Example91.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.167 s, urr 2.261 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.011 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.861 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.528 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.647 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.751 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.738 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 117.1 s / 109.2 s; tuned 24-strategy portfolio, 24 cores: 4.9 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   6 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, perpendicular, collinear, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point C 20 30; point D 70 30; line cd C D; midpoint O C D; circle k O C;
%            oncircle E O C; line oe O E; perp ab E oe; perp ac C cd; intersec A ac ab; intersec B ab cd;
%            line de D E; intersec F de ac
%          : Translated automatically.
%          : Reduced: 2026-11-13 dropped 40 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 17 -> 16; proved
%            again with the full ADGlib (1.100 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 16 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 12.
fof(gclc_thm_0291_example91,conjecture,
    ! [O,C,D,E,A,F] :
      ( ( midpoint(O,C,D)
        & congruent(O,E,O,C)
        & perpendicular(A,C,C,D)
        & perpendicular(A,E,O,E)
        & collinear(F,D,E)
        & perpendicular(F,C,C,D)
        & not_collinear(E,A,F)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(C,A)
        & not_equal(C,F)
        & not_equal(O,E)
        & not_equal(A,E) )
     => ( congruent(A,F,A,E) ) ) ).
