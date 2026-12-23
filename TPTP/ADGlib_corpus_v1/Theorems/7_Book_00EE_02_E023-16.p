%------------------------------------------------------------------------------
% File     : 7_Book_00EE_02_E023-16 (original name: 7_Book/00EE/02/E023-16.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/02/E023-16
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $C$, $E$, $A$ are collinear; $G$, $H$, $E$ are
%            collinear; $D$, $H$, $A$ are collinear; $F$, $I$, $E$ are collinear; $B$, $I$, $A$ are collinear;
%            $F$ is the foot of the perpendicular from $E$ to $CD$; $G$ is the foot of the perpendicular from
%            $E$ to $BC$. Non-degeneracy: $E$, $F$, $G$ are not collinear, $E$, $H$, $I$ are not collinear,
%            $F \neq C$, \ldots (12 in all). Then $GF \parallel HI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/02/E023-16.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 11.498 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.891 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.908 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.792 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.198 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.790 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.889 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 1.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 132.7 s / 132.7 s; tuned 24-strategy portfolio, 24 cores: 32.1 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   21 (   9 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, collinear, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; PARALLELOGRAM A B C D; ON_LINE E A C; FOOT F E C D;
%            FOOT G E B C; ON_LINE H E G; ON_LINE H A D; ON_LINE I E F; ON_LINE I A B
%          : JGEX goal: SHOW: PARALLEL G F H I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 34 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 34 -> 19.
fof(c_7_book_00ee_02_e023_16,conjecture,
    ! [A,B,C,D,E,G,H,F,I] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & collinear(C,E,A)
        & collinear(G,H,E)
        & collinear(D,H,A)
        & collinear(F,I,E)
        & collinear(B,I,A)
        & foot(F,E,C,D)
        & foot(G,E,B,C)
        & not_collinear(E,F,G)
        & not_collinear(E,H,I)
        & not_equal(F,C)
        & not_equal(H,A)
        & not_equal(I,A)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(C,G)
        & not_equal(G,F)
        & not_equal(H,I) )
     => ( parallel(G,F,H,I) ) ) ).
