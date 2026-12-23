%------------------------------------------------------------------------------
% File     : 3_JAR_JAR01_-_new_sq (original name: 3_JAR_JAR01_-_new_sq) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 3_JAR_JAR01_-_ne
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AD \parallel BC$; $AB \perp BC$; $AB = BC$; $BC = CD$; $CD = DA$;
%            $AC = BD$; $AC \perp BD$; $DE \parallel AC$; $AC = CE$; $D$, $F$, $A$ are collinear; $E$, $F$,
%            $C$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not
%            collinear, $A$, $B$, $E$ are not collinear, \ldots (33 in all). Then $AE = AF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] 3_JAR_JAR01_-_new_sq
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   45 (  12 main;   33 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; SQUARE A B C D; ON_PLINE D E A C; EQDISTANCE A C C E;
%            INTERSECTION_LL F A D C E
%          : JGEX goal: SHOW: EQDISTANCE A E A F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_3_jar_jar01___new_sq,conjecture,
    ! [A,B,C,D,E,F] :
      ( ( parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & perpendicular(A,B,B,C)
        & congruent(A,B,B,C)
        & congruent(B,C,C,D)
        & congruent(C,D,D,A)
        & congruent(A,C,B,D)
        & perpendicular(A,C,B,D)
        & parallel(D,E,A,C)
        & congruent(A,C,C,E)
        & collinear(D,F,A)
        & collinear(E,F,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(D,E,F)
        & not_equal(F,A)
        & not_equal(F,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( congruent(A,E,A,F) ) ) ).
