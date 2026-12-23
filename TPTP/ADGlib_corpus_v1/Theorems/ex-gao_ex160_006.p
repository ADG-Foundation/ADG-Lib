%------------------------------------------------------------------------------
% File     : ex-gao_ex160_006 (original name: ex-gao/ex160/006.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/006
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $BA$; $E$ is the midpoint of $CB$; $F$ is the midpoint of
%            $AC$; $DG \parallel BF$; $FG \parallel AB$. Non-degeneracy: $A \neq B$, $A \neq C$, $B \neq C$,
%            \ldots (8 in all). Order and orientation: $ADG$ and $BEF$ have the same orientation. Then
%            $AG \parallel BC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/006.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 57.805 s, urr 59.354 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 16.357 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 18.089 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 39.83 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 12.329 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 18.536 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.417 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 14.1 s / 10.2 s; tuned 24-strategy portfolio, 24 cores: 4.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   5 main;    8 non-degeneracy;    1 order/orientation)
%            Predicates used         : midpoint, parallel, not_equal, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; MIDPOINT D B A; MIDPOINT E C B;
%            MIDPOINT F A C; LINE A E; LINE C D; LINE B F; ON_PLINE D G B F; ON_PLINE D G B F;
%            ON_PLINE F G A B; LINE G A
%          : JGEX goal: SHOW: PARALLEL A G B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 61 -> 25
%          : Rerun: 2026-11-17 all 25 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 25 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 13.
fof(ex_gao_ex160_006,conjecture,
    ! [D,B,A,E,C,F,G] :
      ( ( midpoint(D,B,A)
        & midpoint(E,C,B)
        & midpoint(F,A,C)
        & parallel(D,G,B,F)
        & parallel(F,G,A,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(F,G)
        & sameOrientation(A,D,G,B,E,F)
        & not_equal(A,G) )
     => ( parallel(A,G,B,C) ) ) ).
