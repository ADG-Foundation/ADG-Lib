%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E023-14 (original name: 7_Book/00EE/01/E023-14.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E023-14
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $BA$; $\angle[DC,DE] = \angle[DE,DA]$;
%            $\angle[DC,DF] = \angle[DF,DB]$; $E$, $C$, $A$ are collinear; $F$, $C$, $B$ are collinear.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $E$ are not collinear, $A$, $B$, $F$
%            are not collinear, \ldots (32 in all). Then $EF \parallel AB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E023-14.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   37 (   5 main;   32 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, fullAngle = ..., collinear, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; MIDPOINT D B A; ANGLE_BISECTOR E C D A;
%            ANGLE_BISECTOR F C D B
%          : JGEX goal: SHOW: PARALLEL E F A B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-11-11 added collinear(E,C,A), collinear(F,C,B): JGEX ANGLE_BISECTOR places E, F on
%            the opposite sides; the translation had left them free on the bisectors (the goal was false)
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_00ee_01_e023_14,conjecture,
    ! [D,B,A,C,E,F] :
      ( ( midpoint(D,B,A)
        & fullAngle(D,C,D,E) = fullAngle(D,E,D,A)
        & fullAngle(D,C,D,F) = fullAngle(D,F,D,B)
        & collinear(E,C,A)
        & collinear(F,C,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_collinear(D,E,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( parallel(E,F,A,B) ) ) ).
