%------------------------------------------------------------------------------
% File     : 7_Book_00EE_06_E051-25 (original name: 7_Book/00EE/06/E051-25.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/06/E051-25
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DB \perp AC$; $EC \perp AB$; $D$, $F$, $B$ are collinear; $E$, $F$, $C$ are
%            collinear; $G$ is the circumcenter of $BCA$; $G$, $H$, $A$ are collinear; $GH = GA$; $C$, $I$,
%            $B$ are collinear; $H$, $I$, $F$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $H \neq A$, $C \neq E$, \ldots (6 in all). Order and orientation: $BCF$ and $BHC$ have the same
%            orientation; \ldots (2 in all). Then $FI = IH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/06/E051-25.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 36.635 s, urr 43.605 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 45.009 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 39.875 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 92.314 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 13.643 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.935 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.030 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.2 s / 4.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 17.6 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   9 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : perpendicular, collinear, circumcenter, congruent, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; TRIANGLE A B C; FOOT D B A C; FOOT E C A B;
%            ON_LINE F B D; ON_LINE F C E; CIRCUMCENTER G B C A; INTERSECTION_LC H A G G A; ON_LINE I B C;
%            ON_LINE I F H
%          : JGEX goal: SHOW: EQDISTANCE F I I H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-19: premises cut from 33 to 31, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 31 -> 15.
fof(c_7_book_00ee_06_e051_25,conjecture,
    ! [D,B,A,C,E,F,G,H,I] :
      ( ( perpendicular(D,B,A,C)
        & perpendicular(E,C,A,B)
        & collinear(D,F,B)
        & collinear(E,F,C)
        & circumcenter(G,B,C,A)
        & collinear(G,H,A)
        & congruent(G,H,G,A)
        & collinear(C,I,B)
        & collinear(H,I,F)
        & sameOrientation(B,C,F,B,H,C)
        & sameOrientation(B,H,I,C,F,I)
        & not_collinear(A,B,C)
        & not_equal(H,A)
        & not_equal(C,E)
        & not_equal(B,D)
        & not_equal(A,C)
        & not_equal(A,B) )
     => ( congruent(F,I,I,H) ) ) ).
