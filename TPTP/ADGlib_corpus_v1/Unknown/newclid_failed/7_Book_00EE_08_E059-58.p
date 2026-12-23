%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E059-58 (original name: 7_Book/00EE/08/E059-58.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E059-58
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $C$, $D$, $B$ are collinear; $C$, $E$, $B$ are collinear; $EC = BD$;
%            $AF = AB$; $FA \perp FD$; $AG = AB$; $GA \perp GE$; $C$, $H$, $B$ are collinear; $G$, $H$, $F$
%            are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear,
%            $A$, $B$, $E$ are not collinear, \ldots (73 in all). Order and orientation: $B$ lies between $C$
%            and $D$ exactly when $H$ lies between $B$ and $E$; \ldots (12 in all). Then $CH = HB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E059-58.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   95 (  10 main;   73 non-degeneracy;   12 order/orientation)
%            Predicates used         : congruent, collinear, perpendicular, not_collinear, not_equal,
%                                      sameBetweenness, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; ON_CIRCLE C A B; LINE C B; ON_LINE D B C;
%            ON_LINE E B C; EQDISTANCE E C B D; ON_CIRCLE F A B; R_TRIANGLE F A D; ON_CIRCLE G A B;
%            R_TRIANGLE G A E; LINE F G; ON_LINE H B C; ON_LINE H F G
%          : JGEX goal: SHOW: EQDISTANCE C H H B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-11-12 added sameside(B,C,D,H,B,E): configuration fact read off JGEX's drawing;
%            without it the goal is false in some diagram (numerical check, conj_check_1111)
%          : Added: 2026-11-13 orientation/betweenness premises from the diagram: the facts Newclid's proof
%            checks numerically (sameclock -> sameOrientation, sameside -> sameBetweenness, nperp ->
%            not_perpendicular); each holds in JGEX's drawing.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_08_e059_58,conjecture,
    ! [A,C,B,D,E,F,G,H] :
      ( ( congruent(A,C,A,B)
        & collinear(C,D,B)
        & collinear(C,E,B)
        & congruent(E,C,B,D)
        & congruent(A,F,A,B)
        & perpendicular(F,A,F,D)
        & congruent(A,G,A,B)
        & perpendicular(G,A,G,E)
        & collinear(C,H,B)
        & collinear(G,H,F)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,H)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,D,H)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,H)
        & not_collinear(A,F,G)
        & not_collinear(A,F,H)
        & not_collinear(A,G,H)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,G,H)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,G,H)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(D,G,H)
        & not_collinear(E,F,G)
        & not_collinear(E,F,H)
        & not_collinear(E,G,H)
        & not_equal(D,B)
        & not_equal(E,B)
        & not_equal(H,B)
        & not_equal(H,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(G,H) 
        & sameBetweenness(C,B,D,B,H,E)
        & sameBetweenness(C,B,D,B,C,E)
        & sameOrientation(B,D,F,C,D,F)
        & sameOrientation(A,B,C,A,B,C)
        & sameOrientation(A,B,F,A,B,F)
        & sameOrientation(A,C,F,A,C,F)
        & sameOrientation(B,E,G,C,E,G)
        & sameOrientation(A,B,G,A,B,G)
        & sameOrientation(A,C,G,A,C,G)
        & sameOrientation(B,F,H,C,G,H)
        & sameOrientation(A,F,G,A,F,G)
        & sameOrientation(B,G,H,C,F,H))
     => ( congruent(C,H,H,B) ) ) ).
