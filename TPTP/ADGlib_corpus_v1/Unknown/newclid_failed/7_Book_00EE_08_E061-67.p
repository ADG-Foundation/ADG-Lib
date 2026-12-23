%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E061-67 (original name: 7_Book/00EE/08/E061-67.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E061-67
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $F$, $A$ are collinear; $E$, $F$, $B$ are collinear; $G$ is the circumcenter of
%            $ABC$; $C$, $H$, $A$ are collinear; $CG = CH$; $C$, $I$, $B$ are collinear; $CF = CI$; $D$ is the
%            foot of the perpendicular from $A$ to $BC$; $E$ is the foot of the perpendicular from $B$ to
%            $AC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$,
%            $E$ are not collinear, \ldots (110 in all). Order and orientation: $C$ lies between $I$ and $B$
%            exactly when $C$ lies between $D$ and $B$; \ldots (2 in all). Then $CG = HI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E061-67.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  121 (   9 main;  110 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, circumcenter, congruent, foot, not_collinear, not_equal, sameBetweenness, not_between
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; TRIANGLE A B C; FOOT D A B C; FOOT E B A C;
%            ON_LINE F A D; ON_LINE F B E; CIRCLE G A B C; LINE E D; ON_LINE H A C; EQDISTANCE C G C H;
%            ON_LINE I B C; EQDISTANCE C F C I; LINE H I; LINE C G
%          : JGEX goal: SHOW: EQDISTANCE C G H I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-28: added sameBetweenness(I,C,B,D,C,B) & not_between(H,C,A) (H on the ray CA; I on the
%            ray CB exactly when the foot D is): a configuration left to JGEX's drawing (numerical
%            validation).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_08_e061_67,conjecture,
    ! [D,F,A,E,B,G,C,H,I] :
      ( ( collinear(D,F,A)
        & collinear(E,F,B)
        & (circumcenter(G,A,B,C))
        & collinear(C,H,A)
        & congruent(C,G,C,H)
        & collinear(C,I,B)
        & congruent(C,F,C,I)
        & foot(D,A,B,C)
        & foot(E,B,A,C)
        & sameBetweenness(I,C,B,D,C,B)
        & not_between(H,C,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,B,I)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,I)
        & not_collinear(A,D,E)
        & not_collinear(A,D,G)
        & not_collinear(A,D,H)
        & not_collinear(A,D,I)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,I)
        & not_collinear(A,F,G)
        & not_collinear(A,F,H)
        & not_collinear(A,F,I)
        & not_collinear(A,G,H)
        & not_collinear(A,G,I)
        & not_collinear(A,H,I)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,C,H)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,H)
        & not_collinear(B,E,G)
        & not_collinear(B,E,H)
        & not_collinear(B,E,I)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,F,I)
        & not_collinear(B,G,H)
        & not_collinear(B,G,I)
        & not_collinear(B,H,I)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,H)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,E,I)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,F,I)
        & not_collinear(C,G,H)
        & not_collinear(C,G,I)
        & not_collinear(C,H,I)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,H)
        & not_collinear(D,E,I)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(D,F,I)
        & not_collinear(D,G,H)
        & not_collinear(D,G,I)
        & not_collinear(D,H,I)
        & not_collinear(E,F,G)
        & not_collinear(E,F,H)
        & not_collinear(E,F,I)
        & not_collinear(E,G,H)
        & not_collinear(E,G,I)
        & not_collinear(E,H,I)
        & not_collinear(F,G,H)
        & not_collinear(F,G,I)
        & not_collinear(F,H,I)
        & not_collinear(G,H,I)
        & not_equal(D,B)
        & not_equal(E,A)
        & not_equal(F,A)
        & not_equal(F,B)
        & not_equal(H,A)
        & not_equal(I,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,G)
        & not_equal(A,I)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(C,I)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(D,I)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(E,I)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(F,I)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(H,I) )
     => ( congruent(C,G,H,I) ) ) ).
