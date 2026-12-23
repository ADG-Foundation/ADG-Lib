%------------------------------------------------------------------------------
% File     : 7_Book_00EE_06_E051-27 (original name: 7_Book/00EE/06/E051-27.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/06/E051-27
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $CD = CA$; $\angle[CD,CE] = \angle[CE,CA]$; $CE = CA$;
%            $D$, $G$, $A$ are collinear; $F$, $G$, $E$ are collinear; $D$, $H$, $A$ are collinear; $E$, $H$,
%            $B$ are collinear; $F$ is the foot of the perpendicular from $E$ to $AB$. Non-degeneracy: $A$,
%            $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, $A$, $B$, $G$ are not collinear,
%            \ldots (74 in all). Order and orientation: $ACD$ and $ACD$ have the same orientation; \ldots (4
%            in all). Then $AG = GE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/06/E051-27.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   87 (   9 main;   74 non-degeneracy;    4 order/orientation)
%            Predicates used         : midpoint, congruent, fullAngle = ..., collinear, sameOrientation, foot,
%                                      not_collinear, not_equal, sameBetweenness, between
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; MIDPOINT C B A; CIRCLE C A; ON_CIRCLE D C A;
%            ANGLE_BISECTOR E D C A; ON_CIRCLE E C A; FOOT F E A B; INTERSECTION_LL G A D E F;
%            INTERSECTION_LL H A D B E
%          : JGEX goal: SHOW: EQDISTANCE A G G E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-11-12 added sameside(A,B,C,D,A,G): configuration fact read off JGEX's drawing;
%            without it the goal is false in some diagram (numerical check, conj_check_1111)
%          : Fixed: 2026-12-21 added between(A,G,H): G is on the segment AH; without it the conjecture is
%            false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_06_e051_27,conjecture,
    ! [C,B,A,D,E,G,F,H] :
      ( ( midpoint(C,B,A)
        & congruent(C,D,C,A)
        & fullAngle(C,D,C,E) = fullAngle(C,E,C,A)
        & congruent(C,E,C,A)
        & collinear(D,G,A)
        & collinear(F,G,E)
        & collinear(D,H,A)
        & collinear(E,H,B)
        & sameOrientation(A,C,D,A,C,D)
        & sameOrientation(A,C,E,A,C,E)
        & foot(F,E,A,B)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,G)
        & not_collinear(A,C,H)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,H)
        & not_collinear(A,F,G)
        & not_collinear(A,F,H)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,G)
        & not_collinear(B,C,H)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,H)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,G,H)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,H)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,E,H)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,G,H)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,H)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(E,F,H)
        & not_collinear(E,G,H)
        & not_collinear(F,G,H)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(G,E)
        & not_equal(H,A)
        & not_equal(H,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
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
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(G,H) 
        & sameBetweenness(B,A,C,A,D,G)
        & between(A,G,H))
     => ( congruent(A,G,G,E) ) ) ).
