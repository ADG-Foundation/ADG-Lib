%------------------------------------------------------------------------------
% File     : 7_Book_00EE_06_E051-23 (original name: 7_Book/00EE/06/E051-23.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/06/E051-23
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the midpoint of $BA$; $F$ is the midpoint of $DA$; $G$ is the midpoint of
%            $BC$; $H$ is the midpoint of $DC$; $G$, $I$, $F$ are collinear; $H$, $I$, $E$ are collinear.
%            Non-degeneracy: $F$, $H$, $I$ are not collinear, $G$, $H$, $I$ are not collinear, $I \neq E$,
%            \ldots (13 in all). Then $FI = IG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/06/E051-23.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: not proved (in Unknown/newclid_proved_vampire_failed).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.320 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.481 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.366 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.544 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.544 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.534 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 13.6 s / 6.1 s; tuned 24-strategy portfolio, 24 cores: 3.1 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   19 (   6 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, collinear, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; LINE A B; LINE C B; ON_LINE D A B; MIDPOINT E B A;
%            MIDPOINT F D A; MIDPOINT G B C; MIDPOINT H D C; LINE C D; LINE F G; LINE H E; ON_LINE I F G;
%            ON_LINE I E H
%          : JGEX goal: SHOW: EQDISTANCE F I I G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Moved: 2026-12-02 from Unknown/newclid_proved_vampire_failed to Theorems (proved by casc with the full point-only library).
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 19.
fof(c_7_book_00ee_06_e051_23,conjecture,
    ! [E,B,A,F,D,G,C,H,I] :
      ( ( midpoint(E,B,A)
        & midpoint(F,D,A)
        & midpoint(G,B,C)
        & midpoint(H,D,C)
        & collinear(G,I,F)
        & collinear(H,I,E)
        & not_collinear(F,H,I)
        & not_collinear(G,H,I)
        & not_equal(I,E)
        & not_equal(A,C)
        & not_equal(E,G)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(E,H)
        & not_equal(F,G) )
     => ( congruent(F,I,I,G) ) ) ).
