%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E022-7 (original name: 7_Book/00EE/01/E022-7.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E022-7
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $AD = BC$; $D$, $E$, $C$ are collinear;
%            $EF \parallel AD$; $B$, $F$, $A$ are collinear; $F$, $G$, $D$ are collinear; $E$, $G$, $A$ are
%            collinear; $E$, $H$, $B$ are collinear; $F$, $H$, $C$ are collinear. Non-degeneracy: $A \neq B$,
%            $A \neq D$, $A \neq E$, \ldots (8 in all). Order and orientation: $ADF$ and $DEF$ have the same
%            orientation; \ldots (3 in all). Then $GH \parallel AB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E022-7.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 112.473 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.419 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 9.68 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 33.199 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 9.674 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 16.660 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.229 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 5.9 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   21 (  10 main;    8 non-degeneracy;    3 order/orientation)
%            Predicates used         : parallel, congruent, collinear, sameOrientation, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; PARALLELOGRAM A B C D; ON_LINE E C D;
%            ON_PLINE E F A D; ON_LINE F A B; ON_LINE G D F; ON_LINE G A E; ON_LINE H B E; ON_LINE H C F
%          : JGEX goal: SHOW: PARALLEL G H A B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-18: premises cut from 93 to 35, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 35 -> 21.
fof(c_7_book_00ee_01_e022_7,conjecture,
    ! [A,B,C,D,E,F,G,H] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & congruent(A,D,B,C)
        & collinear(D,E,C)
        & parallel(E,F,A,D)
        & collinear(B,F,A)
        & collinear(F,G,D)
        & collinear(E,G,A)
        & collinear(E,H,B)
        & collinear(F,H,C)
        & sameOrientation(A,D,F,D,E,F)
        & sameOrientation(A,D,G,E,F,G)
        & sameOrientation(B,C,H,E,F,H)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(G,H) )
     => ( parallel(G,H,A,B) ) ) ).
