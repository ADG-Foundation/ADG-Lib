%------------------------------------------------------------------------------
% File     : gclc_thm_0304_Example104 (original name: thm_0304_Example104.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 104 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = AC$; $OB = OC$; $OB = OA$; $OE = OB$; $D$, $B$, $C$ are collinear; $D$, $A$,
%            $E$ are collinear. Non-degeneracy: $B$, $A$, $E$ are not collinear, $C$, $A$, $E$ are not
%            collinear, $B \neq C$, \ldots (6 in all). Then $\frac{BE}{ED} = \frac{EA}{CE}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0304_Example104.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 20.958 s, urr 72.535 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 31.664 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 36.544 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 27.572 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 10.492 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.729 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.959 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 1.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   6 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal, ratio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point B 20 30; point C 90 30; circle kb B C; med m B C; intersec2 A A1 m kb;
%            med n B A; intersec O m n; circle k O B; oncircle E O B; line ae A E; line bc B C;
%            intersec D bc ae
%          : Translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 62 -> 31. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 31 -> 22.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 12.
fof(gclc_thm_0304_example104,conjecture,
    ! [A,B,C,O,E,D] :
      ( ( congruent(A,B,A,C)
        & congruent(O,B,O,C)
        & congruent(O,B,O,A)
        & congruent(O,E,O,B)
        & collinear(D,B,C)
        & collinear(D,A,E)
        & not_collinear(B,A,E)
        & not_collinear(C,A,E)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(B,D)
        & not_equal(E,D) )
     => ( ratio(length(B,E),length(E,D)) = ratio(length(E,A),length(C,E)) ) ) ).
