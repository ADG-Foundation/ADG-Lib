%------------------------------------------------------------------------------
% File     : 7_Book_LLL_yL157-1 (original name: 7_Book/LLL/yL157-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/yL157-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA \perp BC$; $E$ is the midpoint of $DA$; $\angle[AB,BC] = \angle[BC,BD]$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$
%            are not collinear, \ldots (19 in all). Then $CE \parallel BD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/yL157-1.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   22 (   3 main;   19 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, midpoint, not_collinear, not_equal, fullAngle = ...,
%                                      parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; ON_TLINE C A B C; MIDPOINT E D A
%          : JGEX goal: SHOW: PARALLEL C E B D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-11-12 added fullAngle(A,B,B,C) = fullAngle(B,C,B,D): BC bisects angle ABD; the .gex
%            file omits it but JGEX's drawing satisfies it (cf. the AG1 copy ..._Other_gao_Y_yL157-1.gex.p);
%            without it the goal is false
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_7_book_lll_yl157_1,conjecture,
    ! [C,A,B,E,D] :
      ( ( perpendicular(C,A,B,C)
        & midpoint(E,D,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,D,E)
        & not_collinear(C,D,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E) 
        & fullAngle(A,B,B,C) = fullAngle(B,C,B,D))
     => ( parallel(C,E,B,D) ) ) ).
