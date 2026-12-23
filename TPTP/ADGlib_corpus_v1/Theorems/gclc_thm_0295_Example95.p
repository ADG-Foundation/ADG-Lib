%------------------------------------------------------------------------------
% File     : gclc_thm_0295_Example95 (original name: thm_0295_Example95.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 95 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $M$, $O$, $D$ are collinear; $OA = OM$; $AD \perp OD$; $EM \parallel AO$;
%            $EA \perp AO$. Non-degeneracy: $D$, $M$, $E$ are not collinear, $O \neq D$, $D \neq A$, \ldots (6
%            in all). Then $ME = MD$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0295_Example95.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: not proved (in Unknown/gclc).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.582 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.482 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.818 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.052 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.850 s (2026-12-05, after removing an unused quantified point).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.952 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 71.6 s / 40.8 s; tuned 24-strategy portfolio, 24 cores: 5.8 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   11 (   5 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, parallel, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point D 50 33; point O 50 55; line d O D; online M O D; circle k O M;
%            perp a D d; intersec2 B A k a; line p A O; perp q A p; parallel r M p; intersec E r q
%          : Translated automatically.
%          : Moved: 2026-12-02 from Unknown/gclc to Theorems (proved by casc with the full point-only library).
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 40 -> 15.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 15 -> 14.
%          : 2026-12-05: point B, no longer occurring after the premise cut, removed from the quantifier.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 11.
fof(gclc_thm_0295_example95,conjecture,
    ! [M,O,D,A,E] :
      ( ( collinear(M,O,D)
        & congruent(O,A,O,M)
        & perpendicular(A,D,O,D)
        & parallel(E,M,A,O)
        & perpendicular(E,A,A,O)
        & not_collinear(D,M,E)
        & not_equal(O,D)
        & not_equal(D,A)
        & not_equal(O,A)
        & not_equal(M,E)
        & not_equal(A,E) )
     => ( congruent(M,E,M,D) ) ) ).
