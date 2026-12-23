%------------------------------------------------------------------------------
% File     : 2_PWW_A013 (original name: 2_PWW/A013.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 2_PWW/A013
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $BC = BA$; $C$, $D$, $A$ are collinear; $AD = AB$; $AG = AC$; $BG = BC$;
%            $G$, $E$, $A$ are collinear; $D$, $E$, $B$ are collinear; $B$, $F$, $A$ are collinear; $E$, $F$,
%            $C$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not
%            collinear, $A$, $B$, $G$ are not collinear, \ldots (51 in all). Then
%            $\frac{AF}{AB} = \frac{1}{3}$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/2_PWW/A013.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   61 (  10 main;   51 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal, ratio = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D G E F; CIRCLE A B; CIRCLE B A; INTERSECTION_CC C A B B A;
%            INTERSECTION_LC D A C A B; INTERSECTION_CC G A C B C; INTERSECTION_LL E A G B D;
%            INTERSECTION_LL F A B C E
%          : JGEX goal: SHOW: RATIO A F A B 1 3
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2_pww_a013,conjecture,
    ! [A,C,B,D,G,E,F] :
      ( ( congruent(A,C,A,B)
        & congruent(B,C,B,A)
        & collinear(C,D,A)
        & congruent(A,D,A,B)
        & congruent(A,G,A,C)
        & congruent(B,G,B,C)
        & collinear(G,E,A)
        & collinear(D,E,B)
        & collinear(B,F,A)
        & collinear(E,F,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,G)
        & not_collinear(A,B,E)
        & not_collinear(A,C,G)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,G,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,G)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,F)
        & not_collinear(B,G,E)
        & not_collinear(B,G,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,G,E)
        & not_collinear(C,G,F)
        & not_collinear(D,G,E)
        & not_collinear(D,G,F)
        & not_collinear(D,E,F)
        & not_collinear(G,E,F)
        & not_equal(D,A)
        & not_equal(E,A)
        & not_equal(E,B)
        & not_equal(F,A)
        & not_equal(F,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,G)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,G)
        & not_equal(C,E)
        & not_equal(D,G)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(G,E)
        & not_equal(G,F)
        & not_equal(E,F) )
     => ( ratio(length(A,F),length(A,B)) = r_1_3 ) ) ).
