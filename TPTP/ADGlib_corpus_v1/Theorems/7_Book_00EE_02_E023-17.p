%------------------------------------------------------------------------------
% File     : 7_Book_00EE_02_E023-17 (original name: 7_Book/00EE/02/E023-17.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/02/E023-17
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$ is the circumcenter of $ACB$; $E$, $G$, $B$ are collinear; $FG = FB$; $D$, $H$,
%            $A$ are collinear; $FH = FA$; $D$ is the foot of the perpendicular from $A$ to $BC$; $E$ is the
%            foot of the perpendicular from $B$ to $AC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$,
%            $D$, $E$ are not collinear, $B$, $G$, $H$ are not collinear, \ldots (10 in all). Then
%            $DE \parallel GH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/02/E023-17.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 202.38 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.694 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 11.091 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 19.575 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.358 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.312 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.257 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 88.5 s / not proved; tuned 24-strategy portfolio, 24 cores: 52.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, foot, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; FOOT D A B C; FOOT E B A C;
%            CIRCUMCENTER F A C B; INTERSECTION_LC G B E F B; INTERSECTION_LC H A D F A
%          : JGEX goal: SHOW: PARALLEL D E G H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-18: premises cut from 33 to 30, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 15.
fof(c_7_book_00ee_02_e023_17,conjecture,
    ! [F,A,C,B,E,G,D,H] :
      ( ( circumcenter(F,A,C,B)
        & collinear(E,G,B)
        & congruent(F,G,F,B)
        & collinear(D,H,A)
        & congruent(F,H,F,A)
        & foot(D,A,B,C)
        & foot(E,B,A,C)
        & not_collinear(A,B,C)
        & not_collinear(A,D,E)
        & not_collinear(B,G,H)
        & not_equal(D,B)
        & not_equal(H,A)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(D,E)
        & not_equal(G,H) )
     => ( parallel(D,E,G,H) ) ) ).
