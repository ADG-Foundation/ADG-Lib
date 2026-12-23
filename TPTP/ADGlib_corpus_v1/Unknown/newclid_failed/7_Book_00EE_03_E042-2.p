%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E042-2 (original name: 7_Book/00EE/03/E042-2.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E042-2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DA = DB$; $DA = AB$; $EA = EC$; $EA = AC$; $F$ is the midpoint of $BD$; $G$ is the
%            midpoint of $CB$; $H$ is the midpoint of $EC$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots (81 in all). Order and
%            orientation: $ABE$ and $ADC$ have the same orientation; \ldots (6 in all). Then $FG = GH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E042-2.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   94 (   7 main;   81 non-degeneracy;    6 order/orientation)
%            Predicates used         : congruent, midpoint, not_collinear, not_equal, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; EQ_TRIANGLE D A B; EQ_TRIANGLE E A C;
%            MIDPOINT F B D; MIDPOINT G C B; MIDPOINT H E C; LINE F G; LINE H G
%          : JGEX goal: SHOW: EQDISTANCE F G G H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Added: 2026-11-13 orientation premises from the diagram: sameOrientation facts that Newclid's
%            proof checks numerically (sameclock), and those JGEX's GDD prover reads off its drawing in
%            triangle congruence/similarity steps; each holds in JGEX's drawing.
%          : Fixed: 2026-12-21 added sameOrientation(D,A,B,A,E,C): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_03_e042_2,conjecture,
    ! [D,A,B,E,C,F,G,H] :
      ( ( congruent(D,A,D,B)
        & congruent(D,A,A,B)
        & congruent(E,A,E,C)
        & congruent(E,A,A,C)
        & midpoint(F,B,D)
        & midpoint(G,C,B)
        & midpoint(H,E,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,H)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,D,H)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,H)
        & not_collinear(A,F,G)
        & not_collinear(A,F,H)
        & not_collinear(A,G,H)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,H)
        & not_collinear(B,D,E)
        & not_collinear(B,D,G)
        & not_collinear(B,D,H)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,H)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,G,H)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,H)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,G,H)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,H)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(D,G,H)
        & not_collinear(E,F,G)
        & not_collinear(E,F,H)
        & not_collinear(E,G,H)
        & not_collinear(F,G,H)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(G,H) 
        & sameOrientation(A,B,E,A,D,C)
        & sameOrientation(B,C,D,B,G,F)
        & sameOrientation(A,B,F,A,F,D)
        & sameOrientation(B,C,E,C,H,G)
        & sameOrientation(A,C,H,A,H,E)
        & sameOrientation(D,A,B,A,E,C))
     => ( congruent(F,G,G,H) ) ) ).
