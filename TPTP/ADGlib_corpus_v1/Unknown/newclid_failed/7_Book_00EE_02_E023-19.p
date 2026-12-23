%------------------------------------------------------------------------------
% File     : 7_Book_00EE_02_E023-19 (original name: 7_Book/00EE/02/E023-19.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/02/E023-19
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp CB$; $D$, $E$, $C$ are collinear; $B$, $F$, $A$ are collinear;
%            $\angle[AB,AE] = \angle[AE,AC]$; $\angle[CD,CF] = \angle[CF,CB]$; $C$, $G$, $B$ are collinear;
%            $E$, $G$, $A$ are collinear; $D$ is the foot of the perpendicular from $C$ to $AB$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $E$ are not collinear, $A$, $B$, $G$
%            are not collinear, \ldots (49 in all). Order and orientation: $CAE$ and $AFE$ have the same
%            orientation. Then $EF \parallel CB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/02/E023-19.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   58 (   8 main;   49 non-degeneracy;    1 order/orientation)
%            Predicates used         : perpendicular, collinear, fullAngle = ..., foot, not_collinear,
%                                      not_equal, parallel, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; R_TRIANGLE C A B; FOOT D C A B; ON_LINE E C D;
%            ON_LINE F A B; EQANGLE B A E E A C; EQANGLE D C F F C B; ON_LINE G B C; ON_LINE G A E
%          : JGEX goal: SHOW: PARALLEL E F C B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-12-21 added sameOrientation(C,A,E,A,F,E): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_02_e023_19,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( perpendicular(C,A,C,B)
        & collinear(D,E,C)
        & collinear(B,F,A)
        & fullAngle(A,B,A,E) = fullAngle(A,E,A,C)
        & fullAngle(C,D,C,F) = fullAngle(C,F,C,B)
        & collinear(C,G,B)
        & collinear(E,G,A)
        & foot(D,C,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,B,G)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,G)
        & not_collinear(A,E,F)
        & not_collinear(A,F,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,F,G)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(D,A)
        & not_equal(E,C)
        & not_equal(F,A)
        & not_equal(G,B)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G)
        & sameOrientation(C,A,E,A,F,E) )
     => ( parallel(E,F,C,B) ) ) ).
