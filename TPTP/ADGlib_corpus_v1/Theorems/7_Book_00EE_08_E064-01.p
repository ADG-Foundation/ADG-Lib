%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E064-01 (original name: 7_Book/00EE/08/E064-01.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E064-01
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $AC = CB$; $D$ is the midpoint of $BC$; $E$, $F$, $C$ are collinear;
%            $B$, $F$, $A$ are collinear; $BG = BC$; $GC \perp AB$; $E$ is the foot of the perpendicular from
%            $C$ to $AD$. Non-degeneracy: $A \neq B$, $A \neq C$, $A \neq D$, \ldots (9 in all). Order and
%            orientation: $BCF$ and $BFG$ have the same orientation; \ldots (2 in all). Then
%            $\angle[AD,DC] = \angle[BD,DF]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E064-01.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 21.728 s, urr 50.152 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 45.530 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 79.559 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 81.721 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 29.238 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 19.997 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 28.480 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 2.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 80.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   19 (   8 main;    9 non-degeneracy;    2 order/orientation)
%            Predicates used         : perpendicular, congruent, midpoint, collinear, foot, not_equal,
%                                      sameOrientation, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; R_TRIANGLE C A B; EQDISTANCE A C C B; MIDPOINT D B C;
%            FOOT E C A D; ON_LINE F C E; ON_LINE F A B; SYM G C A B
%          : JGEX goal: SHOW: EQANGLE A D D C B D D F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 65 -> 32
%          : Rerun: 2026-11-17 premises cut 32 -> 31.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 31 -> 29.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 29 -> 27.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 27 -> 17.
fof(c_7_book_00ee_08_e064_01,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( perpendicular(C,A,C,B)
        & congruent(A,C,C,B)
        & midpoint(D,B,C)
        & collinear(E,F,C)
        & collinear(B,F,A)
        & congruent(B,G,B,C)
        & perpendicular(G,C,A,B)
        & foot(E,C,A,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,E)
        & not_equal(C,G)
        & not_equal(D,F)
        & sameOrientation(B,C,F,B,F,G)
        & sameOrientation(A,B,D,C,G,D)
        & not_equal(D,C)
        & not_equal(B,D) )
     => ( fullAngle(A,D,D,C) = fullAngle(B,D,D,F) ) ) ).
