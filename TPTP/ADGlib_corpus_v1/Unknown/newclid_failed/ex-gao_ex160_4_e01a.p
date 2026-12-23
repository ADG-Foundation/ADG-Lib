%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_e01a (original name: ex-gao/ex160/4/e01a.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/e01a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $C$, $D$, $A$ are collinear; $C$, $E$, $B$ are collinear; $AD = BE$; $B$,
%            $F$, $A$ are collinear; $E$, $F$, $D$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots (31 in all).
%            Then $DF = EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/e01a.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   37 (   6 main;   31 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; ISO_TRIANGLE C A B; ON_LINE D A C; ON_LINE E B C;
%            EQDISTANCE A D B E; LINE D E; ON_LINE F A B; ON_LINE F D E
%          : JGEX goal: SHOW: EQDISTANCE D F E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_4_e01a,conjecture,
    ! [C,A,B,D,E,F] :
      ( ( congruent(C,A,C,B)
        & collinear(C,D,A)
        & collinear(C,E,B)
        & congruent(A,D,B,E)
        & collinear(B,F,A)
        & collinear(E,F,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_equal(D,A)
        & not_equal(E,B)
        & not_equal(F,A)
        & not_equal(F,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(E,F) )
     => ( congruent(D,F,E,F) ) ) ).
