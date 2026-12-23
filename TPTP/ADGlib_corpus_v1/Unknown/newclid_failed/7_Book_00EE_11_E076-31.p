%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E076-31 (original name: 7_Book/00EE/11/E076-31.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E076-31
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[CA,CE] = \angle[CE,CB]$; $\angle[BC,BD] = \angle[BD,BA]$; $C$, $D$, $A$ are
%            collinear; $B$, $E$, $A$ are collinear; $E$, $F$, $D$ are collinear; $C$, $F$, $B$ are collinear;
%            $B$, $G$, $A$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are
%            not collinear, $A$, $B$, $F$ are not collinear, \ldots (49 in all). Then
%            $\angle[AG,AF] = \angle[AF,AC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E076-31.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   56 (   7 main;   49 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; ANGLE_BISECTOR E A C B;
%            ANGLE_BISECTOR D C B A; ON_LINE D A C; ON_LINE E A B; LINE D E; ON_LINE F D E; ON_LINE F B C;
%            ON_LINE G A B; LINE F A
%          : JGEX goal: SHOW: EQANGLE G A F F A C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_11_e076_31,conjecture,
    ! [C,A,E,B,D,F,G] :
      ( ( fullAngle(C,A,C,E) = fullAngle(C,E,C,B)
        & fullAngle(B,C,B,D) = fullAngle(B,D,B,A)
        & collinear(C,D,A)
        & collinear(B,E,A)
        & collinear(E,F,D)
        & collinear(C,F,B)
        & collinear(B,G,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,F)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,E,F)
        & not_collinear(A,F,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,F,G)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,F,G)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(D,A)
        & not_equal(E,A)
        & not_equal(F,D)
        & not_equal(F,B)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(D,E)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( fullAngle(A,G,A,F) = fullAngle(A,F,A,C) ) ) ).
