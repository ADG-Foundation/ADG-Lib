%------------------------------------------------------------------------------
% File     : ex-gao_ex160_e102 (original name: ex-gao/ex160/e102.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/e102
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $D$, $A$ are collinear; $B$, $E$, $A$ are collinear;
%            $\angle[BC,BD] = \angle[BD,BA]$; $\angle[CB,CE] = \angle[CE,CA]$; $F$ is the foot of the
%            perpendicular from $A$ to $CE$; $G$ is the foot of the perpendicular from $A$ to $BD$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $F$
%            are not collinear, \ldots (52 in all). Then $GF \parallel BC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/e102.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   58 (   6 main;   52 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., foot, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; ON_LINE D A C; LINE B D; ON_LINE E A B;
%            LINE C E; EQANGLE C B D D B A; EQANGLE B C E E C A; FOOT F A C E; FOOT G A B D; LINE G F
%          : JGEX goal: SHOW: PARALLEL G F B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_e102,conjecture,
    ! [C,D,A,B,E,F,G] :
      ( ( collinear(C,D,A)
        & collinear(B,E,A)
        & fullAngle(B,C,B,D) = fullAngle(B,D,B,A)
        & fullAngle(C,B,C,E) = fullAngle(C,E,C,A)
        & foot(F,A,C,E)
        & foot(G,A,B,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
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
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,G)
        & not_collinear(C,F,G)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(D,A)
        & not_equal(E,A)
        & not_equal(F,C)
        & not_equal(G,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,G)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( parallel(G,F,B,C) ) ) ).
