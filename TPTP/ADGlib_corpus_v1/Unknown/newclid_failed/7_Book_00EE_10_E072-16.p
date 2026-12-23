%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E072-16 (original name: 7_Book/00EE/10/E072-16.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E072-16
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $AB = CD$; $AD = BC$; $D$, $E$, $C$ are
%            collinear; $D$, $F$, $A$ are collinear; $AE = CF$; $E$, $G$, $A$ are collinear; $F$, $G$, $C$ are
%            collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$,
%            $B$, $E$ are not collinear, \ldots (52 in all). Then $\angle[GA,GB] = \angle[GB,GC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E072-16.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   61 (   9 main;   52 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, congruent, collinear, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; PARALLELOGRAM A B C D; ON_LINE E C D; LINE A E;
%            ON_LINE F A D; EQDISTANCE A E C F; LINE F C; ON_LINE G A E; ON_LINE G C F; LINE G B
%          : JGEX goal: SHOW: EQANGLE A G B B G C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_10_e072_16,conjecture,
    ! [A,B,C,D,E,F,G] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & congruent(A,B,C,D)
        & congruent(A,D,B,C)
        & collinear(D,E,C)
        & collinear(D,F,A)
        & congruent(A,E,C,F)
        & collinear(E,G,A)
        & collinear(F,G,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,G)
        & not_collinear(A,E,F)
        & not_collinear(A,F,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(E,C)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(G,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( fullAngle(G,A,G,B) = fullAngle(G,B,G,C) ) ) ).
