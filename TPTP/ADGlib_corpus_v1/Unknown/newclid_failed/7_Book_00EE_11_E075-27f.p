%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E075-27f (original name: 7_Book/00EE/11/E075-27f.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E075-27f
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $E$, $C$ are collinear; $E$, $F$, $B$ are collinear; $C$, $F$, $A$ are
%            collinear; $E$, $G$, $A$ are collinear; $C$, $G$, $B$ are collinear; $D$ is the foot of the
%            perpendicular from $C$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $E$
%            are not collinear, $A$, $B$, $F$ are not collinear, \ldots (50 in all). Then
%            $\angle[DF,DC] = \angle[DC,DG]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E075-27f.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   56 (   6 main;   50 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, foot, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; FOOT D C A B; ON_LINE E C D; LINE A E;
%            LINE B E; ON_LINE F B E; ON_LINE F A C; ON_LINE G A E; ON_LINE G B C; LINE F D; LINE D G
%          : JGEX goal: SHOW: EQANGLE F D C C D G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_11_e075_27f,conjecture,
    ! [D,E,C,F,B,A,G] :
      ( ( collinear(D,E,C)
        & collinear(E,F,B)
        & collinear(C,F,A)
        & collinear(E,G,A)
        & collinear(C,G,B)
        & foot(D,C,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,E,F)
        & not_collinear(A,F,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,F,G)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(D,A)
        & not_equal(E,C)
        & not_equal(F,B)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(G,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( fullAngle(D,F,D,C) = fullAngle(D,C,D,G) ) ) ).
