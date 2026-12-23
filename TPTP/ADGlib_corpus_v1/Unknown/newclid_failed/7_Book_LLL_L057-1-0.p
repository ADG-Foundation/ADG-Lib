%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L057-1-0 (original name: 7_Book/LLL/L057-1-0.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L057-1-0
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[BD,BA] = \angle[BA,BC]$; $F$ is the midpoint of $CD$; $E$ is the foot of the
%            perpendicular from $D$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$
%            are not collinear, $A$, $B$, $F$ are not collinear, \ldots (33 in all). Then $EF \parallel BC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L057-1-0.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   36 (   3 main;   33 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., midpoint, foot, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; ON_ALINE D B A A B C; FOOT E D A B; MIDPOINT F C D
%          : JGEX goal: SHOW: PARALLEL E F B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_lll_l057_1_0,conjecture,
    ! [B,D,A,C,F,E] :
      ( ( fullAngle(B,D,B,A) = fullAngle(B,A,B,C)
        & midpoint(F,C,D)
        & foot(E,D,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,F)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,E,F)
        & not_collinear(D,E,F)
        & not_equal(E,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( parallel(E,F,B,C) ) ) ).
