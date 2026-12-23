%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-11 (original name: 7_Book/00EE/05/E051-11.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-11
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DB = AC$; $D$, $E$, $B$ are collinear; $C$, $E$, $A$ are collinear; $F$ is the
%            midpoint of $AD$; $G$ is the midpoint of $BC$; $C$, $H$, $A$ are collinear; $G$, $H$, $F$ are
%            collinear; $G$, $I$, $F$ are collinear; $D$, $I$, $B$ are collinear. Non-degeneracy: $A$, $B$,
%            $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots
%            (106 in all). Then $EH = EI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-11.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  115 (   9 main;  106 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, midpoint, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; QUADRANGLE A B C D; LINE D B; LINE A C; LINE D B;
%            EQDISTANCE D B A C; ON_LINE E B D; ON_LINE E A C; MIDPOINT F A D; MIDPOINT G B C; LINE F G;
%            ON_LINE H A C; ON_LINE H F G; ON_LINE I F G; ON_LINE I B D
%          : JGEX goal: SHOW: EQDISTANCE E H E I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_05_e051_11,conjecture,
    ! [D,B,A,C,E,F,G,H,I] :
      ( ( congruent(D,B,A,C)
        & collinear(D,E,B)
        & collinear(C,E,A)
        & midpoint(F,A,D)
        & midpoint(G,B,C)
        & collinear(C,H,A)
        & collinear(G,H,F)
        & collinear(G,I,F)
        & collinear(D,I,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,B,I)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,I)
        & not_collinear(A,D,E)
        & not_collinear(A,D,G)
        & not_collinear(A,D,H)
        & not_collinear(A,D,I)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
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
        & not_collinear(B,C,H)
        & not_collinear(B,C,I)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,H)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,H)
        & not_collinear(B,F,G)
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
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,E,I)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,F,I)
        & not_collinear(C,G,H)
        & not_collinear(C,G,I)
        & not_collinear(C,H,I)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,H)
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
        & not_equal(E,B)
        & not_equal(E,A)
        & not_equal(H,A)
        & not_equal(H,F)
        & not_equal(I,F)
        & not_equal(I,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,I)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,H)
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
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(E,I)
        & not_equal(F,G)
        & not_equal(G,H)
        & not_equal(G,I)
        & not_equal(H,I) )
     => ( congruent(E,H,E,I) ) ) ).
