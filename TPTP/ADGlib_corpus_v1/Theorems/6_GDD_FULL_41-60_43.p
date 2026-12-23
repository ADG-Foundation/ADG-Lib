%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_43 (original name: 6_GDD_FULL/41-60/43.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/43
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $AB \perp BF$; $AB = BF$; $AF \perp BE$; $E$, $P$, $B$ are collinear;
%            $F$, $P$, $A$ are collinear. Non-degeneracy: $B$, $C$, $P$ are not collinear, $P \neq A$,
%            $A \neq B$, \ldots (9 in all). Then $\angle[CA,CP] = \angle[CP,CB]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/43.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 6.891 s, urr 2.87 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.110 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.094 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.162 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.903 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.563 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.798 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            157.8 s / 157.6 s; 24 / 48 cores: 10.6 s / 7.0 s; tuned 24-strategy portfolio, 24 cores: 1.2 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, not_collinear, not_equal, fullAngle =
%                                      ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C F E P; R_TRIANGLE C A B; SQUARE A B F E; LINE B E; LINE A F;
%            ON_LINE P B E; ON_LINE P A F; LINE P C
%          : JGEX goal: SHOW: EQANGLE A C P P C B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-13 premises not used in Vampire's proof (urr, 36.2 s) dropped: 44 -> 23
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 23 -> 19; proved
%            again with the full ADGlib (1.591 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 19 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 19 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 13.
fof(c_6_gdd_full_41_60_43,conjecture,
    ! [C,A,B,F,E,P] :
      ( ( perpendicular(C,A,C,B)
        & perpendicular(A,B,B,F)
        & congruent(A,B,B,F)
        & perpendicular(A,F,B,E)
        & collinear(E,P,B)
        & collinear(F,P,A)
        & not_collinear(B,C,P)
        & not_equal(P,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(B,F)
        & not_equal(B,E)
        & not_equal(C,B)
        & not_equal(C,P) )
     => ( fullAngle(C,A,C,P) = fullAngle(C,P,C,B) ) ) ).
