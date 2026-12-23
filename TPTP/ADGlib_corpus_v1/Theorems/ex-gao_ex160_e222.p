%------------------------------------------------------------------------------
% File     : ex-gao_ex160_e222 (original name: ex-gao/ex160/e222.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/e222
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $AC = BC$; $B$, $D$, $A$ are collinear; $AC = BD$; $E$ is the midpoint
%            of $BA$; $C$, $F$, $A$ are collinear; $CF = CE$. Non-degeneracy: $A \neq C$, $B \neq C$,
%            $C \neq F$, \ldots (4 in all). Order and orientation: $CDE$ and $CFD$ have the same orientation.
%            Then $CF \perp DF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/e222.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 75.519 s, urr 102.955 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 6.339 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.803 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.423 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.797 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.745 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.732 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 1.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 44.2 s; tuned 24-strategy portfolio, 24 cores: 12.3 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   12 (   7 main;    4 non-degeneracy;    1 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, midpoint, not_equal, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; R_TRIANGLE C A B; EQDISTANCE A C B C; ON_LINE D A B;
%            EQDISTANCE A C B D; MIDPOINT E B A; CIRCLE C E; ON_LINE F A C; ON_CIRCLE F C E; LINE F D
%          : JGEX goal: SHOW: PERPENDICULAR C F D F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 39 -> 23
%          : Rerun: 2026-11-17 premises cut 23 -> 22.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 22 -> 20.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 20 -> 19.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 10.
fof(ex_gao_ex160_e222,conjecture,
    ! [C,A,B,D,E,F] :
      ( ( perpendicular(C,A,C,B)
        & congruent(A,C,B,C)
        & collinear(B,D,A)
        & congruent(A,C,B,D)
        & midpoint(E,B,A)
        & collinear(C,F,A)
        & congruent(C,F,C,E)
        & not_equal(A,C)
        & not_equal(B,C)
        & sameOrientation(C,D,E,C,F,D)
        & not_equal(C,F)
        & not_equal(D,F) )
     => ( perpendicular(C,F,D,F) ) ) ).
