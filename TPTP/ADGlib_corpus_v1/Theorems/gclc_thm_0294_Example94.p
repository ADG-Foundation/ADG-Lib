%------------------------------------------------------------------------------
% File     : gclc_thm_0294_Example94 (original name: thm_0294_Example94.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 94 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OA = OE$; $OB = OE$; $PE \perp OE$; $P$, $A$, $B$ are collinear; $C$, $A$, $E$ are
%            collinear; $D$, $B$, $E$ are collinear; $\angle[PE,PD] = \angle[PD,PA]$; $P$, $C$, $D$ are
%            collinear. Non-degeneracy: $E$, $A$, $B$ are not collinear, $E$, $C$, $D$ are not collinear,
%            $E \neq O$, \ldots (6 in all). Then $ED = EC$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0294_Example94.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 25.15 s, urr 95.476 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.190 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.161 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.333 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.443 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.545 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.394 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 11.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   8 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, collinear, fullAngle = ..., not_collinear,
%                                      not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point E 35 20; point O 35 45; circle k O E; oncircle A O E; oncircle B O E;
%            line ab A B; line oe O E; perp ep E oe; intersec P ep ab; line ae A E; line be B E; bis p E P A;
%            intersec C ae p; intersec D be p
%          : Translated automatically.
%          : Added: 2026-11-14 GCLC's bis is the internal angle bisector; the full-angle equation alone also
%            fits the external one. sameOrientation(B,A,X,B,X,C) selects the internal bisector of angle ABC
%            for a point X on it, and points on one bisector are collinear (, 2026-11-14).
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of the steps of Newclid's
%            proof: 63 -> 30 (the bisector premises kept); the cut problem is proved with the current axioms.
%          : Rerun: 2026-11-17 premises cut 30 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 13.
fof(gclc_thm_0294_example94,conjecture,
    ! [O,A,E,B,P,C,D] :
      ( ( congruent(O,A,O,E)
        & congruent(O,B,O,E)
        & perpendicular(P,E,O,E)
        & collinear(P,A,B)
        & collinear(C,A,E)
        & collinear(D,B,E)
        & fullAngle(P,E,P,D) = fullAngle(P,D,P,A)
        & not_collinear(E,A,B)
        & not_collinear(E,C,D)
        & not_equal(E,O)
        & not_equal(A,P)
        & not_equal(P,D)
        & collinear(P,C,D)
        & not_equal(P,E) )
     => ( congruent(E,D,E,C) ) ) ).
