%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E081-3 (original name: 7_Book/00EE/11/E081-3.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E081-3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $C$, $D$, $B$ are collinear; $\angle[DA,DE] = \angle[DE,DB]$; $B$, $E$,
%            $A$ are collinear; $D$, $F$, $A$ are collinear; $AE = FA$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $F$ are not collinear, \ldots (32 in all).
%            Then $DF = DB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E081-3.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   38 (   6 main;   32 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, fullAngle = ..., not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; ISO_TRIANGLE C A B; ON_LINE D B C; ANGLE_BISECTOR E A D B;
%            ON_LINE E A B; ON_LINE F A D; EQDISTANCE A E F A
%          : JGEX goal: SHOW: EQDISTANCE D F D B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_11_e081_3,conjecture,
    ! [C,A,B,D,E,F] :
      ( ( congruent(C,A,C,B)
        & collinear(C,D,B)
        & fullAngle(D,A,D,E) = fullAngle(D,E,D,B)
        & collinear(B,E,A)
        & collinear(D,F,A)
        & congruent(A,E,F,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,F)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,E,F)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_collinear(D,E,F)
        & not_equal(D,B)
        & not_equal(E,A)
        & not_equal(F,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( congruent(D,F,D,B) ) ) ).
