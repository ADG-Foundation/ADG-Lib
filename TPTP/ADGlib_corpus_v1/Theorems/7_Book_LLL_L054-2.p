%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L054-2 (original name: 7_Book/LLL/L054-2.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L054-2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $C$, $D$, $A$ are collinear; $EB = AD$; $C$, $E$, $B$ are collinear; $B$,
%            $F$, $A$ are collinear; $E$, $F$, $D$ are collinear; $GB = BE$; $C$, $G$, $B$ are collinear.
%            Non-degeneracy: $A$, $B$, $D$ are not collinear, $F \neq D$, $A \neq C$, \ldots (5 in all). Order
%            and orientation: $BEF$ and $DGE$ have the same orientation; \ldots (2 in all). Then $DF = FE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L054-2.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 33.879 s, urr 39.973 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 16.049 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 9.579 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 8.406 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 6.043 s (premise-cut version, final round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.083 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.092 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 7.4 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   8 main;    5 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, collinear, sameOrientation, sameBetweenness, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ON_BLINE C A B; ON_LINE D A C; EQDISTANCE E B A D;
%            ON_LINE E B C; ON_LINE F A B; ON_LINE F D E; EQDISTANCE G B B E; ON_LINE G B C
%          : JGEX goal: SHOW: EQDISTANCE D F F E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 32 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 2026-11-17 proved again on the current axioms with full ADGlib (-s -11 -urr
%            full) in 17.997 s; cut 28 -> 27 not proved again, premises kept; 19 axioms used..
%          : Premises: 2026-12-04 other premises not used by the 24-strategy portfolio proof removed: 28 -> 27.
%          : Premises: 2026-12-04 (final round) premises not used by the portfolio proof of the cut version removed: 27 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 15.
fof(c_7_book_lll_l054_2,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( congruent(C,A,C,B)
        & collinear(C,D,A)
        & congruent(E,B,A,D)
        & collinear(C,E,B)
        & collinear(B,F,A)
        & collinear(E,F,D)
        & congruent(G,B,B,E)
        & collinear(C,G,B)
        & sameOrientation(B,E,F,D,G,E)
        & sameBetweenness(C,A,D,C,B,G)
        & not_collinear(A,B,D)
        & not_equal(F,D)
        & not_equal(A,C)
        & not_equal(C,D)
        & not_equal(C,G) )
     => ( congruent(D,F,F,E) ) ) ).
