%------------------------------------------------------------------------------
% File     : 7_Book_LLL_yL198-1 (original name: 7_Book/LLL/yL198-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/yL198-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA = CB$; $DC \parallel AB$; $E$ is the midpoint of $CD$; $F$ is the midpoint of
%            $BC$; $H$ is the midpoint of $DA$. Non-degeneracy: $BF \nparallel AH$, $A$, $B$, $F$ are not
%            collinear, $A \neq B$, \ldots (6 in all). Order and orientation: $BCD$ and $CEF$ have the same
%            orientation; \ldots (3 in all). Then $HE = EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/yL198-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 45.3 s, urr 7.244 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 30.558 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 40.906 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 30.41 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 22.961 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.623 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.933 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.7 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 69.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   5 main;    6 non-degeneracy;    3 order/orientation)
%            Predicates used         : congruent, parallel, midpoint, sameOrientation, not_parallel,
%                                      sameBetweenness, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; EQDISTANCE D A C B; ON_PLINE D C A B; MIDPOINT E C D;
%            MIDPOINT F B C; MIDPOINT G A B; MIDPOINT H D A
%          : JGEX goal: SHOW: EQDISTANCE H E E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 62 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 all 28 premises are used by Vampire's proof with the full ADGlib.
%          : Rerun: 2026-11-17 all 28 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 28 -> 27.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 27 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 14.
fof(c_7_book_lll_yl198_1,conjecture,
    ! [D,A,C,B,E,F,H] :
      ( ( congruent(D,A,C,B)
        & parallel(D,C,A,B)
        & midpoint(E,C,D)
        & midpoint(F,B,C)
        & midpoint(H,D,A)
        & sameOrientation(B,C,D,C,E,F)
        & sameOrientation(B,C,D,D,H,E)
        & not_parallel(B,F,A,H)
        & sameBetweenness(B,F,C,A,H,D)
        & not_collinear(A,B,F)
        & not_equal(A,B)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(F,H) )
     => ( congruent(H,E,E,F) ) ) ).
