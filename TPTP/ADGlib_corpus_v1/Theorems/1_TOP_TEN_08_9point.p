%------------------------------------------------------------------------------
% File     : 1_TOP_TEN_08_9point (original name: 1_TOP_TEN/08_9point.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 1_TOP_TEN/08_9point
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the midpoint of $BA$; $F$ is the midpoint of $CB$; $G$ is the midpoint of
%            $AC$; $D$ is the foot of the perpendicular from $A$ to $BC$. Non-degeneracy: $D$, $E$, $G$ are
%            not collinear, $E$, $F$, $G$ are not collinear, $D \neq B$, \ldots (7 in all). Then $F$, $D$,
%            $G$, $E$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/1_TOP_TEN/08_9point.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 7.034 s, urr 4.977 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.742 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.543 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.874 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.462 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.462 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.464 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 22.2 s / 128.1 s; tuned 24-strategy portfolio, 24 cores: 51.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   11 (   4 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, foot, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; FOOT D A B C; MIDPOINT E B A; MIDPOINT F C B;
%            MIDPOINT G A C
%          : JGEX goal: SHOW: CYCLIC D G E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 16 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 16 -> 15.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 15 -> 14.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 11.
fof(c_1_top_ten_08_9point,conjecture,
    ! [E,B,A,F,C,G,D] :
      ( ( midpoint(E,B,A)
        & midpoint(F,C,B)
        & midpoint(G,A,C)
        & foot(D,A,B,C)
        & not_collinear(D,E,G)
        & not_collinear(E,F,G)
        & not_equal(D,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(D,F) )
     => ( (concyclic(F,D,G,E)) ) ) ).
