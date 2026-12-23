%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_70 (original name: 6_GDD_FULL/61-80/70.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/70
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the midpoint of $BA$; $A$, $A1$, $P$ are collinear; $OA1 = OA$; $B$, $B1$, $P$
%            are collinear; $OB1 = OA$; $O1$ is the circumcenter of $PA1B1$. Non-degeneracy: $P$, $A1$, $B1$
%            are not collinear, $A \neq B$, $A \neq O$, \ldots (8 in all). Then $OA1 \perp A1O1$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/70.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.119 s, urr 210.158 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.284 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.405 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.517 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.594 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.379 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.494 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            115.9 s / 115.5 s; 24 / 48 cores: 14.0 s / 6.7 s; tuned 24-strategy portfolio, 24 cores: 15.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, collinear, congruent, circumcenter, not_collinear, not_equal,
%                                      perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT P A B O A1 B1 O1; TRIANGLE P A B; MIDPOINT O B A; CIRCLE O A;
%            ON_LINE A1 P A; ON_CIRCLE A1 O A; ON_LINE B1 P B; ON_CIRCLE B1 O A; CIRCLE O1 P A1 B1
%          : JGEX goal: SHOW: PERPENDICULAR O A1 A1 O1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 23 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 23 -> 21.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 21 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 12.
fof(c_6_gdd_full_61_80_70,conjecture,
    ! [O,B,A,A1,P,B1,O1] :
      ( ( midpoint(O,B,A)
        & collinear(A,A1,P)
        & congruent(O,A1,O,A)
        & collinear(B,B1,P)
        & congruent(O,B1,O,A)
        & circumcenter(O1,P,A1,B1)
        & not_collinear(P,A1,B1)
        & not_equal(A,B)
        & not_equal(A,O)
        & not_equal(A,A1)
        & not_equal(B,A1)
        & not_equal(B,B1)
        & not_equal(O,A1)
        & not_equal(A1,O1) )
     => ( perpendicular(O,A1,A1,O1) ) ) ).
