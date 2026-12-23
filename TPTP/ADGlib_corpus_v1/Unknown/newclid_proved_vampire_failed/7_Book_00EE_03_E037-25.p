%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E037-25 (original name: 7_Book/00EE/03/E037-25.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E037-25
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $CD \perp AB$; $CD = CA$; $CE = CD$; $C$, $E$, $D$ are
%            collinear; $B$, $F$, $A$ are collinear; $D$, $G$, $C$ are collinear; $CF = CG$; $CH = CE$; $F$,
%            $H$, $E$ are collinear; $G$, $I$, $B$ are collinear; $CI = CA$. Non-degeneracy: $A$, $B$, $D$
%            are not collinear, $A$, $B$, $E$ are not collinear, $A$, $B$, $G$ are not collinear, \ldots (110
%            in all). Order and orientation: $CFG$ and $CFG$ have the same orientation; \ldots (4 in all).
%            Then $EH \perp BI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E037-25.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  126 (  12 main;  110 non-degeneracy;    4 order/orientation)
%            Predicates used         : midpoint, perpendicular, congruent, collinear, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; LINE A B; MIDPOINT C B A; ON_TLINE C D A B;
%            CIRCLE C A; ON_CIRCLE D C A; ON_CIRCLE E C D; ON_LINE E D C; ON_LINE F A B; ON_LINE G C D;
%            EQDISTANCE C F C G; LINE E F; LINE B G; ON_CIRCLE H C E; ON_LINE H E F; ON_LINE I B G;
%            ON_CIRCLE I C A
%          : JGEX goal: SHOW: PERPENDICULAR E H B I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-12-21 added sameOrientation(C,B,D,C,F,G): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_03_e037_25,conjecture,
    ! [C,B,A,D,E,F,G,H,I] :
      ( ( midpoint(C,B,A)
        & perpendicular(C,D,A,B)
        & congruent(C,D,C,A)
        & congruent(C,E,C,D)
        & collinear(C,E,D)
        & collinear(B,F,A)
        & collinear(D,G,C)
        & congruent(C,F,C,G)
        & congruent(C,H,C,E)
        & collinear(F,H,E)
        & collinear(G,I,B)
        & congruent(C,I,C,A)
        & sameOrientation(C,F,G,C,F,G)
        & sameOrientation(C,D,H,C,D,H)
        & sameOrientation(C,E,H,C,E,H)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,B,I)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,G)
        & not_collinear(A,C,H)
        & not_collinear(A,C,I)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,D,H)
        & not_collinear(A,D,I)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,H)
        & not_collinear(A,E,I)
        & not_collinear(A,F,G)
        & not_collinear(A,F,H)
        & not_collinear(A,F,I)
        & not_collinear(A,G,H)
        & not_collinear(A,G,I)
        & not_collinear(A,H,I)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,G)
        & not_collinear(B,C,H)
        & not_collinear(B,C,I)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,H)
        & not_collinear(B,D,I)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,H)
        & not_collinear(B,E,I)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,F,I)
        & not_collinear(B,G,H)
        & not_collinear(B,H,I)
        & not_collinear(C,D,F)
        & not_collinear(C,D,H)
        & not_collinear(C,D,I)
        & not_collinear(C,E,F)
        & not_collinear(C,E,H)
        & not_collinear(C,E,I)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,F,I)
        & not_collinear(C,G,H)
        & not_collinear(C,G,I)
        & not_collinear(C,H,I)
        & not_collinear(D,E,F)
        & not_collinear(D,E,H)
        & not_collinear(D,E,I)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(D,F,I)
        & not_collinear(D,G,H)
        & not_collinear(D,G,I)
        & not_collinear(D,H,I)
        & not_collinear(E,F,G)
        & not_collinear(E,F,I)
        & not_collinear(E,G,H)
        & not_collinear(E,G,I)
        & not_collinear(E,H,I)
        & not_collinear(F,G,H)
        & not_collinear(F,G,I)
        & not_collinear(F,H,I)
        & not_collinear(G,H,I)
        & not_equal(E,D)
        & not_equal(F,A)
        & not_equal(G,C)
        & not_equal(H,E)
        & not_equal(I,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(A,I)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,H)
        & not_equal(C,I)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(D,I)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,I)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(F,I)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(H,I)
        & sameOrientation(C,B,D,C,F,G) )
     => ( perpendicular(E,H,B,I) ) ) ).
