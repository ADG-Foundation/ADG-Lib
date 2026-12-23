%------------------------------------------------------------------------------
% File     : 7_Book_00EE_06_E051-28 (original name: 7_Book/00EE/06/E051-28.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/06/E051-28
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BC \perp AB$; $CD = CB$; $CE = CB$; $D$, $F$, $A$ are collinear; $B$, $G$, $A$ are
%            collinear; $E$, $G$, $D$ are collinear; $\angle[EA,EG] = \angle[AB,AD]$. Non-degeneracy: $A$,
%            $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear,
%            \ldots (53 in all). Then $AG = GB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/06/E051-28.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   60 (   7 main;   53 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, fullAngle = ..., not_collinear,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ON_TLINE B C A B; CIRCLE C B; ON_CIRCLE D C B;
%            ON_CIRCLE E C B; ON_LINE F A D; INTERSECTION_LL G A B D E; EQANGLE A E G B A D
%          : JGEX goal: SHOW: EQDISTANCE A G G B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_06_e051_28,conjecture,
    ! [B,C,A,D,E,F,G] :
      ( ( perpendicular(B,C,A,B)
        & congruent(C,D,C,B)
        & congruent(C,E,C,B)
        & collinear(D,F,A)
        & collinear(B,G,A)
        & collinear(E,G,D)
        & fullAngle(E,A,E,G) = fullAngle(A,B,A,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,G)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,F,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,F,G)
        & not_collinear(D,E,F)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(G,D)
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
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( congruent(A,G,G,B) ) ) ).
