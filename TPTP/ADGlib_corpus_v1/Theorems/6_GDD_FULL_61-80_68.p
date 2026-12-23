%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_68 (original name: 6_GDD_FULL/61-80/68.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/68
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $PA \perp PB$; $AD = AP$; $A$, $E$, $D$ are collinear; $AI = AP$; $BI = BP$; $I$,
%            $F$, $D$ are collinear; $BF = BP$; $B$, $G$, $F$ are collinear. Non-degeneracy: $E \neq D$,
%            $G \neq F$, $A \neq P$, \ldots (7 in all). Then $GF \perp DE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/68.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.467 s, urr 8.03 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.727 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.07 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.804 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.687 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.646 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            89.4 s / 89.1 s; 24 / 48 cores: 3.8 s / 1.9 s; tuned 24-strategy portfolio, 24 cores: 0.8 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   15 (   8 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B P D E I F G; R_TRIANGLE P A B; CIRCLE A P; CIRCLE B P;
%            ON_CIRCLE D A P; LINE A D; ON_CIRCLE E A D; ON_LINE E D A; ON_CIRCLE I A P; ON_CIRCLE I B P;
%            LINE D I; ON_LINE F D I; ON_CIRCLE F B P; LINE F B; ON_CIRCLE G B F; ON_LINE G F B
%          : JGEX goal: SHOW: PERPENDICULAR G F D E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 20 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 15.
fof(c_6_gdd_full_61_80_68,conjecture,
    ! [P,A,B,D,E,I,F,G] :
      ( ( perpendicular(P,A,P,B)
        & congruent(A,D,A,P)
        & collinear(A,E,D)
        & congruent(A,I,A,P)
        & congruent(B,I,B,P)
        & collinear(I,F,D)
        & congruent(B,F,B,P)
        & collinear(B,G,F)
        & not_equal(E,D)
        & not_equal(G,F)
        & not_equal(A,P)
        & not_equal(B,P)
        & not_equal(P,I)
        & not_equal(D,I)
        & not_equal(I,F) )
     => ( perpendicular(G,F,D,E) ) ) ).
