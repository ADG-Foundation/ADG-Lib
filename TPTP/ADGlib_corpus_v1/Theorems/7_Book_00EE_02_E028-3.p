%------------------------------------------------------------------------------
% File     : 7_Book_00EE_02_E028-3 (original name: 7_Book/00EE/02/E028-3.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/02/E028-3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $AC = CB$; $D$ is the midpoint of $BA$; $C$, $E$, $B$ are collinear;
%            $F$ is the circumcenter of $DBE$; $E$, $G$, $A$ are collinear; $FG = FB$. Non-degeneracy: $B$,
%            $D$, $E$ are not collinear, $G \neq A$, $A \neq C$, \ldots (8 in all). Then $CG \perp AE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/02/E028-3.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 51.529 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 15.430 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 16.584 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 15.853 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.040 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.031 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.985 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 34.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   7 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, midpoint, collinear, circumcenter, not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; R_TRIANGLE C A B; EQDISTANCE A C C B; MIDPOINT D B A;
%            ON_LINE E B C; CIRCLE F D B E; LINE A E; ON_LINE G A E; ON_CIRCLE G F B; LINE C G
%          : JGEX goal: SHOW: PERPENDICULAR C G A E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%          : Reduced: 2026-11-14 premises cut to those used in Vampire's proofs of Newclid's proof steps
%            (chain) plus Newclid's dependencies: 64 -> 34
%          : Rerun: 2026-11-17 premises cut 34 -> 27.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 27 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 14.
fof(c_7_book_00ee_02_e028_3,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( perpendicular(C,A,C,B)
        & congruent(A,C,C,B)
        & midpoint(D,B,A)
        & collinear(C,E,B)
        & circumcenter(F,D,B,E)
        & collinear(E,G,A)
        & congruent(F,G,F,B)
        & not_collinear(B,D,E)
        & not_equal(G,A)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,G)
        & not_equal(D,G)
        & not_equal(E,G)
        & not_equal(A,E) )
     => ( perpendicular(C,G,A,E) ) ) ).
