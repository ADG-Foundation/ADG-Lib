%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L043-6-1 (original name: 7_Book/LLL/L043-6-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L043-6-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CB \perp BA$; $CB = BA$; $DA \perp AB$; $DA = AB$; $E$ is the midpoint of $AD$; $F$,
%            $G$, $A$ are collinear; $D$, $G$, $B$ are collinear; $F$ is the foot of the perpendicular from
%            $A$ to $BE$. Non-degeneracy: $A \neq B$, $A \neq D$, $A \neq F$, \ldots (5 in all). Order and
%            orientation: $ABC$ and $ACD$ have the same orientation; \ldots (3 in all). Then $C$, $E$, $G$ are
%            collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L043-6-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 55.771 s, urr 33.228 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 24.363 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 35.054 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.766 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.095 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.111 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.645 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 74.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   8 main;    5 non-degeneracy;    3 order/orientation)
%            Predicates used         : perpendicular, congruent, midpoint, collinear, sameOrientation, foot,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; NSQUARE C B A; PSQUARE D A B; MIDPOINT E A D;
%            FOOT F A B E; INTERSECTION_LL G A F B D
%          : JGEX goal: SHOW: COLLINEAR E G C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 34 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 29 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 29 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 16.
fof(c_7_book_lll_l043_6_1,conjecture,
    ! [C,B,A,D,E,F,G] :
      ( ( perpendicular(C,B,B,A)
        & congruent(C,B,B,A)
        & perpendicular(D,A,A,B)
        & congruent(D,A,A,B)
        & midpoint(E,A,D)
        & collinear(F,G,A)
        & collinear(D,G,B)
        & sameOrientation(A,B,C,A,C,D)
        & sameOrientation(A,C,E,B,D,E)
        & sameOrientation(A,D,G,C,G,D)
        & foot(F,A,B,E)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,E) )
     => ( collinear(C,E,G) ) ) ).
