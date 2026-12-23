%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_e11 (original name: ex-gao/ex160/4/e11.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/e11
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = DB$; $E$ is the midpoint of $DA$; $F$ is the midpoint of $CB$; $C$, $G$, $A$
%            are collinear; $F$, $G$, $E$ are collinear; $D$, $H$, $B$ are collinear; $F$, $H$, $E$ are
%            collinear; $D$, $I$, $B$ are collinear; $C$, $I$, $A$ are collinear. Non-degeneracy: $A$, $B$,
%            $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots
%            (106 in all). Then $GI = IH$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/e11.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  115 (   9 main;  106 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, midpoint, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; QUADRANGLE A B C D; LINE D B; LINE A C;
%            EQDISTANCE A C D B; MIDPOINT E D A; MIDPOINT F C B; LINE E F; ON_LINE G A C; ON_LINE G E F;
%            ON_LINE H B D; ON_LINE H E F; ON_LINE I B D; ON_LINE I A C
%          : JGEX goal: SHOW: EQDISTANCE G I I H
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_4_e11,conjecture,
    ! [A,C,D,B,E,F,G,H,I] :
      ( ( congruent(A,C,D,B)
        & midpoint(E,D,A)
        & midpoint(F,C,B)
        & collinear(C,G,A)
        & collinear(F,G,E)
        & collinear(D,H,B)
        & collinear(F,H,E)
        & collinear(D,I,B)
        & collinear(C,I,A)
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
        & not_collinear(A,C,H)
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
        & not_collinear(A,H,I)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,G)
        & not_collinear(B,C,H)
        & not_collinear(B,C,I)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,H)
        & not_collinear(B,E,I)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,F,I)
        & not_collinear(B,G,H)
        & not_collinear(B,G,I)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,H)
        & not_collinear(C,D,I)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,E,H)
        & not_collinear(C,E,I)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,F,I)
        & not_collinear(C,G,H)
        & not_collinear(C,H,I)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,H)
        & not_collinear(D,E,I)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(D,F,I)
        & not_collinear(D,G,H)
        & not_collinear(D,G,I)
        & not_collinear(E,F,I)
        & not_collinear(E,G,I)
        & not_collinear(E,H,I)
        & not_collinear(F,G,I)
        & not_collinear(F,H,I)
        & not_collinear(G,H,I)
        & not_equal(G,A)
        & not_equal(G,E)
        & not_equal(H,B)
        & not_equal(H,E)
        & not_equal(I,B)
        & not_equal(I,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(C,I)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(D,I)
        & not_equal(E,F)
        & not_equal(E,I)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(F,I)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(H,I) )
     => ( congruent(G,I,I,H) ) ) ).
