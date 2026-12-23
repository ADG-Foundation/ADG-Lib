%------------------------------------------------------------------------------
% File     : Other_Auxiliary_ye_aux_ll43 (original name: Other/Auxiliary/ye_aux/ll43.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/Auxiliary/ye_aux/ll43
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC \perp BC$; $CA = CB$; $D$ is the midpoint of $AC$; $E$, $F$, $C$ are collinear;
%            $B$, $F$, $A$ are collinear; $E$ is the foot of the perpendicular from $C$ to $BD$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$
%            are not collinear, \ldots (31 in all). Then $\angle[DC,DB] = \angle[DF,DA]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/Auxiliary/ye_aux/ll43.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   37 (   6 main;   31 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, midpoint, collinear, foot, not_collinear,
%                                      not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; ON_TLINE A C B C; ON_BLINE C A B; MIDPOINT D A C;
%            LINE D B; FOOT E C B D; ON_LINE F C E; ON_LINE F A B; LINE D F
%          : JGEX goal: SHOW: EQANGLE C D B F D A
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(other_auxiliary_ye_aux_ll43,conjecture,
    ! [A,C,B,D,E,F] :
      ( ( perpendicular(A,C,B,C)
        & congruent(C,A,C,B)
        & midpoint(D,A,C)
        & collinear(E,F,C)
        & collinear(B,F,A)
        & foot(E,C,B,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(D,E,F)
        & not_equal(E,B)
        & not_equal(F,C)
        & not_equal(F,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( fullAngle(D,C,D,B) = fullAngle(D,F,D,A) ) ) ).
