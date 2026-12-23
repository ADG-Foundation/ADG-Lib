%------------------------------------------------------------------------------
% File     : ex-gao_ex160_104 (original name: ex-gao/ex160/104.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/104
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $X$, $D$, $A$ are collinear; $B$, $D$, $C$ are collinear; $X$, $F$, $A$ are
%            collinear; $E$, $F$, $B$ are collinear; $B$, $G$, $C$ are collinear; $GF \parallel AC$; $B$ is
%            the foot of the perpendicular from $C$ to $AY$; $E$ is the foot of the perpendicular from $B$ to
%            $AC$; $\angle[AC,AX] = \angle[AX,AB]$. Non-degeneracy: $A$, $C$, $X$ are not collinear, $A$,
%            $C$, $Y$ are not collinear, $A$, $C$, $B$ are not collinear, \ldots (109 in all). Then
%            $BD = CG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/104.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  118 (   9 main;  109 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, parallel, foot, not_collinear, not_equal, congruent,
%                                      fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A C X Y B D E F G; FOOT B C A Y; ON_LINE D A X; ON_LINE D C B;
%            FOOT E B A C; ON_LINE F A X; ON_LINE F B E; ON_LINE G C B; ON_PLINE G F A C
%          : JGEX goal: SHOW: EQDISTANCE B D C G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-12-21 added fullAngle(A,C,A,X) = fullAngle(A,X,A,B): AX bisects angle CAB; the
%            premise was missing; without it the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_104,conjecture,
    ! [X,D,A,B,C,F,E,G,Y] :
      ( ( collinear(X,D,A)
        & collinear(B,D,C)
        & collinear(X,F,A)
        & collinear(E,F,B)
        & collinear(B,G,C)
        & parallel(G,F,A,C)
        & foot(B,C,A,Y)
        & foot(E,B,A,C)
        & not_collinear(A,C,X)
        & not_collinear(A,C,Y)
        & not_collinear(A,C,B)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,X,Y)
        & not_collinear(A,X,B)
        & not_collinear(A,X,E)
        & not_collinear(A,X,G)
        & not_collinear(A,Y,D)
        & not_collinear(A,Y,E)
        & not_collinear(A,Y,F)
        & not_collinear(A,Y,G)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,G)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,F,G)
        & not_collinear(C,X,Y)
        & not_collinear(C,X,B)
        & not_collinear(C,X,D)
        & not_collinear(C,X,E)
        & not_collinear(C,X,F)
        & not_collinear(C,X,G)
        & not_collinear(C,Y,B)
        & not_collinear(C,Y,D)
        & not_collinear(C,Y,E)
        & not_collinear(C,Y,F)
        & not_collinear(C,Y,G)
        & not_collinear(C,B,E)
        & not_collinear(C,B,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,F,G)
        & not_collinear(X,Y,B)
        & not_collinear(X,Y,D)
        & not_collinear(X,Y,E)
        & not_collinear(X,Y,F)
        & not_collinear(X,Y,G)
        & not_collinear(X,B,D)
        & not_collinear(X,B,E)
        & not_collinear(X,B,F)
        & not_collinear(X,B,G)
        & not_collinear(X,D,E)
        & not_collinear(X,D,G)
        & not_collinear(X,E,F)
        & not_collinear(X,E,G)
        & not_collinear(X,F,G)
        & not_collinear(Y,B,D)
        & not_collinear(Y,B,E)
        & not_collinear(Y,B,F)
        & not_collinear(Y,B,G)
        & not_collinear(Y,D,E)
        & not_collinear(Y,D,F)
        & not_collinear(Y,D,G)
        & not_collinear(Y,E,F)
        & not_collinear(Y,E,G)
        & not_collinear(Y,F,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(B,A)
        & not_equal(D,A)
        & not_equal(D,C)
        & not_equal(E,A)
        & not_equal(F,A)
        & not_equal(F,B)
        & not_equal(G,C)
        & not_equal(A,C)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(A,G)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(C,B)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(X,Y)
        & not_equal(X,B)
        & not_equal(X,D)
        & not_equal(X,E)
        & not_equal(X,F)
        & not_equal(X,G)
        & not_equal(Y,B)
        & not_equal(Y,D)
        & not_equal(Y,E)
        & not_equal(Y,F)
        & not_equal(Y,G)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G)
        & fullAngle(A,C,A,X) = fullAngle(A,X,A,B) )
     => ( congruent(B,D,C,G) ) ) ).
