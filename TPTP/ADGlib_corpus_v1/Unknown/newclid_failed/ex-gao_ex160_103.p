%------------------------------------------------------------------------------
% File     : ex-gao_ex160_103 (original name: ex-gao/ex160/103.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/103
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $X$, $E$, $B$ are collinear; $A$, $E$, $C$ are collinear; $X$, $G$, $B$ are
%            collinear; $D$, $G$, $A$ are collinear; $A$ is the foot of the perpendicular from $C$ to $BY$;
%            $D$ is the foot of the perpendicular from $A$ to $BC$; $F$ is the foot of the perpendicular from
%            $E$ to $BC$; $\angle[BC,BX] = \angle[BX,BA]$. Non-degeneracy: $B$, $C$, $X$ are not collinear,
%            $B$, $C$, $Y$ are not collinear, $B$, $C$, $A$ are not collinear, \ldots (109 in all). Then
%            $FG = FE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/103.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  117 (   8 main;  109 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, foot, not_collinear, not_equal, congruent, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT B C X Y A E D G F; FOOT A C B Y; ON_LINE E B X; ON_LINE E C A;
%            FOOT D A B C; ON_LINE G B X; ON_LINE G A D; FOOT F E B C
%          : JGEX goal: SHOW: EQDISTANCE F G F E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-12-21 added fullAngle(B,C,B,X) = fullAngle(B,X,B,A): BX bisects angle CBA; the
%            premise was missing; without it the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_103,conjecture,
    ! [X,E,B,A,C,G,D,Y,F] :
      ( ( collinear(X,E,B)
        & collinear(A,E,C)
        & collinear(X,G,B)
        & collinear(D,G,A)
        & foot(A,C,B,Y)
        & foot(D,A,B,C)
        & foot(F,E,B,C)
        & not_collinear(B,C,X)
        & not_collinear(B,C,Y)
        & not_collinear(B,C,A)
        & not_collinear(B,C,E)
        & not_collinear(B,C,G)
        & not_collinear(B,X,Y)
        & not_collinear(B,X,A)
        & not_collinear(B,X,D)
        & not_collinear(B,X,F)
        & not_collinear(B,Y,E)
        & not_collinear(B,Y,D)
        & not_collinear(B,Y,G)
        & not_collinear(B,Y,F)
        & not_collinear(B,A,E)
        & not_collinear(B,A,D)
        & not_collinear(B,A,G)
        & not_collinear(B,A,F)
        & not_collinear(B,E,D)
        & not_collinear(B,E,F)
        & not_collinear(B,D,G)
        & not_collinear(B,G,F)
        & not_collinear(C,X,Y)
        & not_collinear(C,X,A)
        & not_collinear(C,X,E)
        & not_collinear(C,X,D)
        & not_collinear(C,X,G)
        & not_collinear(C,X,F)
        & not_collinear(C,Y,A)
        & not_collinear(C,Y,E)
        & not_collinear(C,Y,D)
        & not_collinear(C,Y,G)
        & not_collinear(C,Y,F)
        & not_collinear(C,A,D)
        & not_collinear(C,A,G)
        & not_collinear(C,A,F)
        & not_collinear(C,E,D)
        & not_collinear(C,E,G)
        & not_collinear(C,E,F)
        & not_collinear(C,D,G)
        & not_collinear(C,G,F)
        & not_collinear(X,Y,A)
        & not_collinear(X,Y,E)
        & not_collinear(X,Y,D)
        & not_collinear(X,Y,G)
        & not_collinear(X,Y,F)
        & not_collinear(X,A,E)
        & not_collinear(X,A,D)
        & not_collinear(X,A,G)
        & not_collinear(X,A,F)
        & not_collinear(X,E,D)
        & not_collinear(X,E,F)
        & not_collinear(X,D,G)
        & not_collinear(X,D,F)
        & not_collinear(X,G,F)
        & not_collinear(Y,A,E)
        & not_collinear(Y,A,D)
        & not_collinear(Y,A,G)
        & not_collinear(Y,A,F)
        & not_collinear(Y,E,D)
        & not_collinear(Y,E,G)
        & not_collinear(Y,E,F)
        & not_collinear(Y,D,G)
        & not_collinear(Y,D,F)
        & not_collinear(Y,G,F)
        & not_collinear(A,E,D)
        & not_collinear(A,E,G)
        & not_collinear(A,E,F)
        & not_collinear(A,D,F)
        & not_collinear(A,G,F)
        & not_collinear(E,D,G)
        & not_collinear(E,D,F)
        & not_collinear(E,G,F)
        & not_collinear(D,G,F)
        & not_equal(A,B)
        & not_equal(E,B)
        & not_equal(E,C)
        & not_equal(D,B)
        & not_equal(G,B)
        & not_equal(G,A)
        & not_equal(F,B)
        & not_equal(B,C)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(C,A)
        & not_equal(C,D)
        & not_equal(C,G)
        & not_equal(C,F)
        & not_equal(X,Y)
        & not_equal(X,A)
        & not_equal(X,E)
        & not_equal(X,D)
        & not_equal(X,G)
        & not_equal(X,F)
        & not_equal(Y,A)
        & not_equal(Y,E)
        & not_equal(Y,D)
        & not_equal(Y,G)
        & not_equal(Y,F)
        & not_equal(A,E)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(E,D)
        & not_equal(E,G)
        & not_equal(E,F)
        & not_equal(D,G)
        & not_equal(D,F)
        & not_equal(G,F)
        & fullAngle(B,C,B,X) = fullAngle(B,X,B,A) )
     => ( congruent(F,G,F,E) ) ) ).
