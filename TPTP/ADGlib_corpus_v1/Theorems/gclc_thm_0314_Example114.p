%------------------------------------------------------------------------------
% File     : gclc_thm_0314_Example114 (original name: thm_0314_Example114.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 114 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the midpoint of $AB$; $OF = OA$; $DA \perp AB$; $DF \perp FO$; $EB \perp AB$;
%            $EF \perp FO$. Non-degeneracy: $A$, $F$, $D$ are not collinear, $A \neq B$, $B \neq F$, \ldots (8
%            in all). Then $\frac{OA}{DF} = \frac{EF}{OA}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0314_Example114.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 54.613 s, urr 731.995 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 56.597 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 89.951 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 120.732 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.691 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.172 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.898 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 2.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 17.4 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, perpendicular, not_collinear, not_equal, ratio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 45; point B 90 45; midpoint O A B; circle k O A; oncircle F O A;
%            line ab A B; line f F O; perp de F f; perp ad A ab; perp be B ab; intersec D ad de;
%            intersec E be de
%          : Translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 39 -> 17. Cutting premises makes the conjecture stronger.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 13.
fof(gclc_thm_0314_example114,conjecture,
    ! [O,A,B,F,D,E] :
      ( ( midpoint(O,A,B)
        & congruent(O,F,O,A)
        & perpendicular(D,A,A,B)
        & perpendicular(D,F,F,O)
        & perpendicular(E,B,A,B)
        & perpendicular(E,F,F,O)
        & not_collinear(A,F,D)
        & not_equal(A,B)
        & not_equal(B,F)
        & not_equal(B,E)
        & not_equal(O,F)
        & not_equal(F,D)
        & not_equal(F,E)
        & not_equal(D,A) )
     => ( ratio(length(O,A),length(D,F)) = ratio(length(E,F),length(O,A)) ) ) ).
