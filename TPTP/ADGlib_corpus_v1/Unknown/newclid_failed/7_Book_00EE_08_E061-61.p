%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E061-61 (original name: 7_Book/00EE/08/E061-61.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E061-61
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $FB \perp BA$; $AC = AB$; $EC \perp CA$; $AD = AB$; $ED \perp DA$; $E$, $F$, $C$ are
%            collinear; $E$, $G$, $D$ are collinear; $F$, $G$, $B$ are collinear; $CH \parallel BF$; $D$, $H$,
%            $B$ are collinear; $E$, $I$, $B$ are collinear; $H$, $I$, $C$ are collinear. Non-degeneracy: $A$,
%            $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear,
%            \ldots (114 in all). Then $CI = IH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E061-61.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  126 (  12 main;  114 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, parallel, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; CIRCLE A B; LC_TANGENT F B A; ON_CIRCLE C A B;
%            LC_TANGENT E C A; ON_CIRCLE D A B; LC_TANGENT E D A; ON_LINE F C E; ON_LINE G D E; ON_LINE G B F;
%            LINE E B; LINE D B; ON_PLINE C H B F; ON_LINE H B D; ON_LINE I B E; ON_LINE I C H
%          : JGEX goal: SHOW: EQDISTANCE C I I H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_08_e061_61,conjecture,
    ! [F,B,A,C,E,D,G,H,I] :
      ( ( perpendicular(F,B,B,A)
        & congruent(A,C,A,B)
        & perpendicular(E,C,C,A)
        & congruent(A,D,A,B)
        & perpendicular(E,D,D,A)
        & collinear(E,F,C)
        & collinear(E,G,D)
        & collinear(F,G,B)
        & parallel(C,H,B,F)
        & collinear(D,H,B)
        & collinear(E,I,B)
        & collinear(H,I,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,B,I)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,H)
        & not_collinear(A,C,I)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,D,H)
        & not_collinear(A,D,I)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,H)
        & not_collinear(A,E,I)
        & not_collinear(A,F,G)
        & not_collinear(A,F,H)
        & not_collinear(A,F,I)
        & not_collinear(A,G,H)
        & not_collinear(A,G,I)
        & not_collinear(A,H,I)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,C,H)
        & not_collinear(B,C,I)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,I)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,H)
        & not_collinear(B,F,H)
        & not_collinear(B,F,I)
        & not_collinear(B,G,H)
        & not_collinear(B,G,I)
        & not_collinear(B,H,I)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,H)
        & not_collinear(C,D,I)
        & not_collinear(C,E,G)
        & not_collinear(C,E,H)
        & not_collinear(C,E,I)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,F,I)
        & not_collinear(C,G,H)
        & not_collinear(C,G,I)
        & not_collinear(D,E,F)
        & not_collinear(D,E,H)
        & not_collinear(D,E,I)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(D,F,I)
        & not_collinear(D,G,H)
        & not_collinear(D,G,I)
        & not_collinear(D,H,I)
        & not_collinear(E,F,G)
        & not_collinear(E,F,H)
        & not_collinear(E,F,I)
        & not_collinear(E,G,H)
        & not_collinear(E,G,I)
        & not_collinear(E,H,I)
        & not_collinear(F,G,H)
        & not_collinear(F,G,I)
        & not_collinear(F,H,I)
        & not_collinear(G,H,I)
        & not_equal(F,C)
        & not_equal(G,D)
        & not_equal(G,B)
        & not_equal(H,B)
        & not_equal(I,B)
        & not_equal(I,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(A,I)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,H)
        & not_equal(D,I)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(E,I)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(F,I)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(H,I) )
     => ( congruent(C,I,I,H) ) ) ).
