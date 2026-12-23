%------------------------------------------------------------------------------
% File     : gclc_thm_0120_CircumscribedCircle (original name: thm_0120_CircumscribedCircle.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Circumscribed Circle Exists Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OC = OB$; $OA = OC$; $M$ is the midpoint of $AB$. Non-degeneracy: $A \neq B$,
%            $A \neq O$, $A \neq M$, \ldots (4 in all). Then $OM \perp AB$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0120_CircumscribedCircle.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.624 s, urr 45.709 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.182 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.219 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.389 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.291 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.345 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.294 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.2 s / 0.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            116.7 s / 9.3 s; 24 / 48 cores: 3.0 s / 0.7 s; tuned 24-strategy portfolio, 24 cores: 0.3 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    7 (   3 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, midpoint, not_equal, perpendicular
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 30 20; point B 70 20; point C 60 80; med b A C; med a C B;
%            intersec O a b; midpoint M A B
%          : Translated automatically.
%          : Reduced: 2026-11-13 dropped 13 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 9 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 9 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 9 -> 7.
fof(gclc_thm_0120_circumscribedcircle,conjecture,
    ! [O,C,B,A,M] :
      ( ( congruent(O,C,O,B)
        & congruent(O,A,O,C)
        & midpoint(M,A,B)
        & not_equal(A,B)
        & not_equal(A,O)
        & not_equal(A,M)
        & not_equal(O,M) )
     => ( perpendicular(O,M,A,B) ) ) ).
