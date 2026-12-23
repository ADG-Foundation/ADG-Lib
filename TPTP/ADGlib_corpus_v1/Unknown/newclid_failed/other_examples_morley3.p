%------------------------------------------------------------------------------
% File     : other_examples_morley3 (original name: morley3.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example morley3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that
%            $\mathit{plus(plus(fullAngle(A,B,A,C),fullAngle(A,B,A,C)),fullAngle(A,D,A,C))} = 0^\circ$;
%            $\mathit{plus(plus(fullAngle(B,C,B,A),fullAngle(B,C,B,A)),fullAngle(B,C,B,D))} = 0^\circ$;
%            $\angle[AE,AC] = \angle[AC,AB]$; $\angle[BF,BC] = \angle[BC,BA]$;
%            $\mathit{plus(plus(fullAngle(B,C,B,A),fullAngle(A,B,A,C)),fullAngle(D,A,D,E))} = 120^\circ$;
%            $\angle[DA,DE] = \angle[DE,DF]$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$
%            are not collinear, $A$, $B$, $E$ are not collinear, \ldots (35 in all). Then $CF = FE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/morley3.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   41 (   6 main;   35 non-degeneracy;    0 order/orientation)
%            Predicates used         : plus = ..., fullAngle = ..., not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; EQANGLE3P B A C B A C D A C 0;
%            EQANGLE3P C B A C B A C B D 0; ON_ALINE E A C C A B; ON_ALINE F B C C B A;
%            EQANGLE3P C B A B A C A D E 60; EQANGLE A D E E D F; TRIANGLE E C F
%          : JGEX goal: SHOW: EQDISTANCE C F F E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(other_examples_morley3,conjecture,
    ! [A,B,C,D,E,F] :
      ( ( plus(plus(fullAngle(A,B,A,C),fullAngle(A,B,A,C)),fullAngle(A,D,A,C)) = deg_0
        & plus(plus(fullAngle(B,C,B,A),fullAngle(B,C,B,A)),fullAngle(B,C,B,D)) = deg_0
        & fullAngle(A,E,A,C) = fullAngle(A,C,A,B)
        & fullAngle(B,F,B,C) = fullAngle(B,C,B,A)
        & plus(plus(fullAngle(B,C,B,A),fullAngle(A,B,A,C)),fullAngle(D,A,D,E)) = deg_120
        & fullAngle(D,A,D,E) = fullAngle(D,E,D,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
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
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_collinear(D,E,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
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
     => ( congruent(C,F,F,E) ) ) ).
