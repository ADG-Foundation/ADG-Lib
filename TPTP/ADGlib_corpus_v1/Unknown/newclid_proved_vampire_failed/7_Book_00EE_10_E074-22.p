%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E074-22 (original name: 7_Book/00EE/10/E074-22.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E074-22
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $D$, $A$ are collinear; $B$, $E$, $A$ are collinear; $AB = AC$; $DA = AE$; $D$,
%            $F$, $B$ are collinear; $E$, $F$, $C$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $F$ are not collinear, \ldots (31 in all).
%            Order and orientation: $ABF$ and $AFC$ have the same orientation; \ldots (4 in all). Then
%            $\angle[AB,AF] = \angle[AF,AC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E074-22.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   41 (   6 main;   31 non-degeneracy;    4 order/orientation)
%            Predicates used         : collinear, congruent, sameOrientation, not_collinear, not_equal,
%                                      fullAngle = ..., sameBetweenness
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; LINE A B; LINE A C; ON_LINE D A C; ON_LINE E A B;
%            EQDISTANCE A B A C; EQDISTANCE D A A E; LINE B D; LINE E C; ON_LINE F B D; ON_LINE F C E;
%            LINE A F
%          : JGEX goal: SHOW: EQANGLE B A F F A C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-28: added sameBetweenness(D,A,C,E,A,B) (D and E lie on corresponding sides of A): a
%            configuration left to JGEX's drawing (numerical validation).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_10_e074_22,conjecture,
    ! [C,D,A,B,E,F] :
      ( ( collinear(C,D,A)
        & collinear(B,E,A)
        & congruent(A,B,A,C)
        & congruent(D,A,A,E)
        & collinear(D,F,B)
        & collinear(E,F,C)
        & sameOrientation(A,B,F,A,F,C)
        & sameOrientation(A,B,C,A,B,C)
        & sameOrientation(A,D,E,A,D,E)
        & sameBetweenness(D,A,C,E,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,F)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(D,E,F)
        & not_equal(D,A)
        & not_equal(E,A)
        & not_equal(F,B)
        & not_equal(F,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( fullAngle(A,B,A,F) = fullAngle(A,F,A,C) ) ) ).
