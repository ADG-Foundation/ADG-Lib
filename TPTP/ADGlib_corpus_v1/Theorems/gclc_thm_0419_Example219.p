%------------------------------------------------------------------------------
% File     : gclc_thm_0419_Example219 (original name: thm_0419_Example219.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 219 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OA = OB$; $OA = OC$; $\angle[CA,CU] = \angle[CU,CB]$; $P$, $C$, $O$ are collinear;
%            $PC = PU$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $C \neq O$, $C \neq U$, \ldots (8 in
%            all). Then $PU \perp AB$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0419_Example219.gcl
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 5.707 s (2026-11-25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.217 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.263 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.131 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.312 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.363 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.633 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 39.2 s / 13.1 s; tuned 24-strategy portfolio, 24 cores: 2.6 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   13 (   5 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, fullAngle = ..., collinear, not_collinear, not_equal,
%                                      perpendicular
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 30; point B 90 30; point C 75 85; med mc A B; med mb A C;
%            intersec O mc mb; circle k O A; bis s_c A C B; line c A B; intersec U s_c c; line p C O;
%            med m C U; intersec P p m
%          : Translated automatically.
%          : Added: 2026-11-14 GCLC's bis is the internal angle bisector; the full-angle equation alone also
%            fits the external one. sameOrientation(B,A,X,B,X,C) selects the internal bisector of angle ABC
%            for a point X on it, and points on one bisector are collinear (, 2026-11-14).
%          : 2026-11-25 proved as a whole (Vampire casc, 48 cores, full library, 7.254 s on a 48-core server);
%            premises: ground cut (points as constants, each premise a hypothesis) 40 -> 14. Cutting premises
%            makes the conjecture stronger.
%          : 2026-11-25 the ground-cut conjecture (14 premises) proved as a whole on the same server in 5.707 s;
%            moved from Unknown/gclc.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 14 -> 13.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 9.
fof(gclc_thm_0419_example219,conjecture,
    ! [O,A,B,C,U,P] :
      ( ( congruent(O,A,O,B)
        & congruent(O,A,O,C)
        & fullAngle(C,A,C,U) = fullAngle(C,U,C,B)
        & collinear(P,C,O)
        & congruent(P,C,P,U)
        & not_collinear(A,B,C)
        & not_equal(C,O)
        & not_equal(C,U)
        & not_equal(C,P)
        & not_equal(C,A)
        & not_equal(C,B)
        & not_equal(P,U)
        & not_equal(A,B) )
     => ( perpendicular(P,U,A,B) ) ) ).
