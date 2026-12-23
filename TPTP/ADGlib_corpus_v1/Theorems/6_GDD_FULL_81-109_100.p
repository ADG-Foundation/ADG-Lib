%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_100 (original name: 6_GDD_FULL/81-109/100.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/100
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $CA = AB$; $BD \parallel CB$; $\frac{BD}{CB} = \frac{2}{1}$; $E$ is the
%            midpoint of $BD$; $F$ is the foot of the perpendicular from $D$ to $AB$. Non-degeneracy: $B$,
%            $E$, $F$ are not collinear, $F \neq A$, $A \neq B$, \ldots (8 in all). Then $AC \perp CF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/100.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 9.366 s, urr 129.922 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.215 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.944 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.8 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.360 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.312 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.307 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 133.0 s; tuned 24-strategy portfolio, 24 cores: 17.9 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, parallel, ratio = ..., midpoint, foot, not_collinear, not_equal,
%                                      perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; EQ_TRIANGLE C A B; PRATIO D B C B 2 1; MIDPOINT E B D;
%            FOOT F D A B
%          : JGEX goal: SHOW: PERPENDICULAR A C C F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-14 premises not used in Vampire's proof (casc, 11.428 s) dropped: 36 -> 20
%          : Premises: 2026-11-16 all 20 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 20 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 20 -> 19.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 19 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 13.
fof(c_6_gdd_full_81_109_100,conjecture,
    ! [C,A,B,D,E,F] :
      ( ( congruent(C,A,C,B)
        & congruent(C,A,A,B)
        & parallel(B,D,C,B)
        & ratio(length(B,D),length(C,B)) = r_2_1
        & midpoint(E,B,D)
        & foot(F,D,A,B)
        & not_collinear(B,E,F)
        & not_equal(F,A)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,F)
        & not_equal(D,F)
        & not_equal(A,C) )
     => ( perpendicular(A,C,C,F) ) ) ).
