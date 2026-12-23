%------------------------------------------------------------------------------
% File     : Other_Auxiliary_ye_aux_iso_perp_take_mid (original name: Other/Auxiliary/ye_aux/iso_perp_take_mid.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/Auxiliary/ye_aux/iso_perp_take_mid
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD \perp BD$; $DA = DB$; $AE \perp CE$; $EA = EC$; $F$ is the midpoint of $CB$; $G$
%            is the midpoint of $BA$; $H$ is the midpoint of $AC$. Non-degeneracy: $A \neq D$, $A \neq E$,
%            $B \neq C$, \ldots (5 in all). Order and orientation: $BFH$ and $BHG$ have the same orientation;
%            \ldots (3 in all). Then $DF = FE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/Auxiliary/ye_aux/iso_perp_take_mid.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 18.792 s, urr 37.457 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 44.483 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 43.282 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 23.707 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 10.847 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.939 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.050 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.0 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   15 (   7 main;    5 non-degeneracy;    3 order/orientation)
%            Predicates used         : perpendicular, congruent, midpoint, not_equal, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; ON_TLINE A D B D; ON_BLINE D A B;
%            ON_TLINE A E C E; ON_BLINE E A C; MIDPOINT F C B; LINE D F; LINE F E; MIDPOINT G B A;
%            MIDPOINT H A C
%          : JGEX goal: SHOW: EQDISTANCE D F F E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-11-12 added sameOrientation(A,B,H,D,H,E): configuration fact read off JGEX's
%            drawing; without it the goal is false in some diagram (numerical check, conj_check_1111)
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 93 -> 37
%          : Rerun: 2026-11-17 premises cut 37 -> 35.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 35 -> 34.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 34 -> 15.
fof(other_auxiliary_ye_aux_iso_perp_take_mid,conjecture,
    ! [A,D,B,E,C,F,G,H] :
      ( ( perpendicular(A,D,B,D)
        & congruent(D,A,D,B)
        & perpendicular(A,E,C,E)
        & congruent(E,A,E,C)
        & midpoint(F,C,B)
        & midpoint(G,B,A)
        & midpoint(H,A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,E)
        & sameOrientation(B,F,H,B,H,G)
        & sameOrientation(D,F,G,E,H,F)
        & sameOrientation(C,F,G,C,G,H) )
     => ( congruent(D,F,F,E) ) ) ).
