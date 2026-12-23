%------------------------------------------------------------------------------
% File     : Other_Auxiliary_ye_aux_2angle (original name: Other/Auxiliary/ye_aux/2angle.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/Auxiliary/ye_aux/2angle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = CB$; $E$ is the midpoint of $CD$; $F$ is the midpoint of $BA$; $D$, $G$, $A$
%            are collinear; $F$, $G$, $E$ are collinear; $F$, $H$, $E$ are collinear; $C$, $H$, $B$ are
%            collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$,
%            $B$, $E$ are not collinear, \ldots (76 in all). Then $\angle[AG,GF] = \angle[FH,HB]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/Auxiliary/ye_aux/2angle.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   83 (   7 main;   76 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, midpoint, collinear, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; QUADRANGLE A B C D; EQDISTANCE A D C B;
%            MIDPOINT E C D; MIDPOINT F B A; ON_LINE G A D; ON_LINE G E F; ON_LINE H E F; ON_LINE H B C;
%            ON_LINE H B C
%          : JGEX goal: SHOW: EQANGLE A G G F F H H B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(other_auxiliary_ye_aux_2angle,conjecture,
    ! [A,D,C,B,E,F,G,H] :
      ( ( congruent(A,D,C,B)
        & midpoint(E,C,D)
        & midpoint(F,B,A)
        & collinear(D,G,A)
        & collinear(F,G,E)
        & collinear(F,H,E)
        & collinear(C,H,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,H)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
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
        & not_collinear(B,C,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,H)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,H)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,G,H)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,H)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,E,H)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,G,H)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,H)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(D,G,H)
        & not_equal(G,A)
        & not_equal(G,E)
        & not_equal(H,E)
        & not_equal(H,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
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
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(G,H) )
     => ( fullAngle(A,G,G,F) = fullAngle(F,H,H,B) ) ) ).
