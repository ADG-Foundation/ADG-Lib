%------------------------------------------------------------------------------
% File     : 7_Book_LLL_yL198-2 (original name: 7_Book/LLL/yL198-2.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/yL198-2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA = CB$; $DC \parallel AB$; $E$ is the midpoint of $CD$; $F$ is the midpoint of
%            $BC$; $H$ is the midpoint of $DA$. Non-degeneracy: $BF \nparallel AH$, $A$, $B$, $F$ are not
%            collinear, $A \neq B$, \ldots (7 in all). Order and orientation: $CEF$ and $DHE$ have the same
%            orientation; \ldots (2 in all). Then $HE = EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/yL198-2.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 22.796 s, urr 5.492 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 25.201 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 17.045 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 16.244 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 17.357 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 19.095 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 22.603 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.5 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 49.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   5 main;    7 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, parallel, midpoint, sameOrientation, not_parallel,
%                                      sameBetweenness, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J; EQDISTANCE D A C B; ON_PLINE D C A B;
%            MIDPOINT E C D; MIDPOINT F B C; MIDPOINT G A B; MIDPOINT H D A; ON_LINE I A B; ON_PLINE I E B C;
%            ON_LINE J A B; ON_PLINE J E A D
%          : JGEX goal: SHOW: EQDISTANCE H E E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 136 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 29 -> 25; proved
%            again with the full ADGlib (3.078 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 25 premises used.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 25 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 14.
fof(c_7_book_lll_yl198_2,conjecture,
    ! [D,A,C,B,E,F,H] :
      ( ( congruent(D,A,C,B)
        & parallel(D,C,A,B)
        & midpoint(E,C,D)
        & midpoint(F,B,C)
        & midpoint(H,D,A)
        & sameOrientation(C,E,F,D,H,E)
        & not_parallel(B,F,A,H)
        & sameBetweenness(B,F,C,A,H,D)
        & not_collinear(A,B,F)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(F,H) )
     => ( congruent(H,E,E,F) ) ) ).
