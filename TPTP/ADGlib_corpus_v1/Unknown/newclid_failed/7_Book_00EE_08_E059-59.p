%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E059-59 (original name: 7_Book/00EE/08/E059-59.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E059-59
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AD] = \angle[AD,AC]$; $CE \parallel BD$; $BE \parallel CD$; $E$, $F$, $B$
%            are collinear; $C$, $F$, $A$ are collinear; $E$, $G$, $C$ are collinear; $B$, $G$, $A$ are
%            collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$,
%            $B$, $E$ are not collinear, \ldots (52 in all). Then $BG = CF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E059-59.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   59 (   7 main;   52 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., parallel, collinear, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; ANGLE_BISECTOR D B A C; LINE D C;
%            LINE D B; ON_PLINE C E B D; ON_PLINE B E C D; ON_LINE F B E; ON_LINE F A C; ON_LINE G C E;
%            ON_LINE G A B
%          : JGEX goal: SHOW: EQDISTANCE B G C F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_08_e059_59,conjecture,
    ! [A,B,D,C,E,F,G] :
      ( ( fullAngle(A,B,A,D) = fullAngle(A,D,A,C)
        & parallel(C,E,B,D)
        & parallel(B,E,C,D)
        & collinear(E,F,B)
        & collinear(C,F,A)
        & collinear(E,G,C)
        & collinear(B,G,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,F,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,F,G)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(F,B)
        & not_equal(F,A)
        & not_equal(G,C)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( congruent(B,G,C,F) ) ) ).
