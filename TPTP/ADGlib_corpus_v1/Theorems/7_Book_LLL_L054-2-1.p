%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L054-2-1 (original name: 7_Book/LLL/L054-2-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L054-2-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $C$, $D$, $A$ are collinear; $EB = AD$; $C$, $E$, $B$ are collinear; $B$,
%            $F$, $A$ are collinear; $E$, $F$, $D$ are collinear; $C$, $G$, $B$ are collinear;
%            $GD \parallel AB$. Non-degeneracy: $B$, $D$, $G$ are not collinear, $F \neq D$, $A \neq B$,
%            \ldots (5 in all). Order and orientation: $BEF$ and $DGE$ have the same orientation. Then
%            $DF = FE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L054-2-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 115.408 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 44.338 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 44.469 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 95.157 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 46.558 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 20.513 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 20.639 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 81.8 s / 148.5 s; tuned 24-strategy portfolio, 24 cores: 6.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   8 main;    5 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, collinear, parallel, sameOrientation, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ON_BLINE C A B; ON_LINE D A C; EQDISTANCE E B A D;
%            ON_LINE E B C; ON_LINE F A B; ON_LINE F D E; ON_LINE G B C; ON_PLINE G D A B
%          : JGEX goal: SHOW: EQDISTANCE D F F E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-12 dropped 30 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : 2026-11-19: premises cut from 31 to 30, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 30 -> 29.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 29 -> 27.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 15 -> 14.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 27 -> 15.
fof(c_7_book_lll_l054_2_1,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( congruent(C,A,C,B)
        & collinear(C,D,A)
        & congruent(E,B,A,D)
        & collinear(C,E,B)
        & collinear(B,F,A)
        & collinear(E,F,D)
        & collinear(C,G,B)
        & parallel(G,D,A,B)
        & sameOrientation(B,E,F,D,G,E)
        & not_collinear(B,D,G)
        & not_equal(F,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(D,G) )
     => ( congruent(D,F,F,E) ) ) ).
