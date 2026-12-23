%------------------------------------------------------------------------------
% File     : ex-gao_gao_L_L025-5 (original name: ex-gao/gao/L/L025-5.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/gao/L/L025-5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $C$, $D$, $A$ are collinear; $EC = CD$; $C$, $E$, $B$ are collinear; $D$,
%            $F$, $B$ are collinear; $E$, $F$, $A$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots (52 in all).
%            Order and orientation: $CDE$ and $CDE$ have the same orientation; \ldots (3 in all). Then
%            $\angle[AC,CF] = \angle[FC,CB]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/gao/L/L025-5.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   61 (   6 main;   52 non-degeneracy;    3 order/orientation)
%            Predicates used         : congruent, collinear, sameOrientation, not_collinear, not_equal, fullAngle
%                                      = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ON_BLINE C A B; ON_LINE D A C; EQDISTANCE E C C D;
%            ON_LINE E B C; ON_LINE F B D; ON_LINE F A E
%          : JGEX goal: SHOW: EQANGLE A C C F F C C B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-12-21 added sameOrientation(C,D,F,C,F,E): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_gao_l_l025_5,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( congruent(C,A,C,B)
        & collinear(C,D,A)
        & congruent(E,C,C,D)
        & collinear(C,E,B)
        & collinear(D,F,B)
        & collinear(E,F,A)
        & sameOrientation(C,D,E,C,D,E)
        & sameOrientation(A,C,F,B,F,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,E,G)
        & not_collinear(A,F,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(C,D,E)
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
        & not_equal(E,B)
        & not_equal(F,B)
        & not_equal(F,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G)
        & sameOrientation(C,D,F,C,F,E) )
     => ( fullAngle(A,C,C,F) = fullAngle(F,C,C,B) ) ) ).
