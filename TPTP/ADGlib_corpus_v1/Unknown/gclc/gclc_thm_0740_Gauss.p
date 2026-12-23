%------------------------------------------------------------------------------
% File     : gclc_thm_0740_Gauss (original name: thm_0740_Gauss.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Gauss' line
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $X$, $A_1$, $A_2$ are collinear; $X$, $A_0$, $A_3$ are collinear; $Y$, $A_0$, $A_1$
%            are collinear; $Y$, $A_2$, $A_3$ are collinear; $M_1$ is the midpoint of $A_1A_3$; $M_2$ is the
%            midpoint of $A_0A_2$; $M_3$ is the midpoint of $XY$. Non-degeneracy: $A_0$, $A_1$, $A_2$ are not
%            collinear, $A_0$, $A_1$, $A_3$ are not collinear, $A_0$, $A_1$, $X$ are not collinear, \ldots
%            (112 in all). Then $M_1$, $M_2$, $M_3$ are collinear.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0740_Gauss.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  119 (   7 main;  112 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, midpoint, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A_0 30 10; point A_1 70 10; point A_2 55 40; point A_3 35 25;
%            line a12 A_1 A_2; line a03 A_0 A_3; line a01 A_0 A_1; line a23 A_2 A_3; intersec X a12 a03;
%            intersec Y a01 a23; midpoint M_1 A_1 A_3; midpoint M_2 A_0 A_2; midpoint M_3 X Y
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0740_gauss,conjecture,
    ! [X,A_1,A_2,A_0,A_3,Y,M_1,M_2,M_3] :
      ( ( collinear(X,A_1,A_2)
        & collinear(X,A_0,A_3)
        & collinear(Y,A_0,A_1)
        & collinear(Y,A_2,A_3)
        & midpoint(M_1,A_1,A_3)
        & midpoint(M_2,A_0,A_2)
        & midpoint(M_3,X,Y)
        & not_collinear(A_0,A_1,A_2)
        & not_collinear(A_0,A_1,A_3)
        & not_collinear(A_0,A_1,X)
        & not_collinear(A_0,A_1,M_1)
        & not_collinear(A_0,A_1,M_2)
        & not_collinear(A_0,A_1,M_3)
        & not_collinear(A_0,A_2,A_3)
        & not_collinear(A_0,A_2,X)
        & not_collinear(A_0,A_2,Y)
        & not_collinear(A_0,A_2,M_1)
        & not_collinear(A_0,A_2,M_3)
        & not_collinear(A_0,A_3,Y)
        & not_collinear(A_0,A_3,M_1)
        & not_collinear(A_0,A_3,M_2)
        & not_collinear(A_0,A_3,M_3)
        & not_collinear(A_0,X,Y)
        & not_collinear(A_0,X,M_1)
        & not_collinear(A_0,X,M_2)
        & not_collinear(A_0,X,M_3)
        & not_collinear(A_0,Y,M_1)
        & not_collinear(A_0,Y,M_2)
        & not_collinear(A_0,Y,M_3)
        & not_collinear(A_0,M_1,M_2)
        & not_collinear(A_0,M_1,M_3)
        & not_collinear(A_0,M_2,M_3)
        & not_collinear(A_1,A_2,A_3)
        & not_collinear(A_1,A_2,Y)
        & not_collinear(A_1,A_2,M_1)
        & not_collinear(A_1,A_2,M_2)
        & not_collinear(A_1,A_2,M_3)
        & not_collinear(A_1,A_3,X)
        & not_collinear(A_1,A_3,Y)
        & not_collinear(A_1,A_3,M_2)
        & not_collinear(A_1,A_3,M_3)
        & not_collinear(A_1,X,Y)
        & not_collinear(A_1,X,M_1)
        & not_collinear(A_1,X,M_2)
        & not_collinear(A_1,X,M_3)
        & not_collinear(A_1,Y,M_1)
        & not_collinear(A_1,Y,M_2)
        & not_collinear(A_1,Y,M_3)
        & not_collinear(A_1,M_1,M_2)
        & not_collinear(A_1,M_1,M_3)
        & not_collinear(A_1,M_2,M_3)
        & not_collinear(A_2,A_3,X)
        & not_collinear(A_2,A_3,M_1)
        & not_collinear(A_2,A_3,M_2)
        & not_collinear(A_2,A_3,M_3)
        & not_collinear(A_2,X,Y)
        & not_collinear(A_2,X,M_1)
        & not_collinear(A_2,X,M_2)
        & not_collinear(A_2,X,M_3)
        & not_collinear(A_2,Y,M_1)
        & not_collinear(A_2,Y,M_2)
        & not_collinear(A_2,Y,M_3)
        & not_collinear(A_2,M_1,M_2)
        & not_collinear(A_2,M_1,M_3)
        & not_collinear(A_2,M_2,M_3)
        & not_collinear(A_3,X,Y)
        & not_collinear(A_3,X,M_1)
        & not_collinear(A_3,X,M_2)
        & not_collinear(A_3,X,M_3)
        & not_collinear(A_3,Y,M_1)
        & not_collinear(A_3,Y,M_2)
        & not_collinear(A_3,Y,M_3)
        & not_collinear(A_3,M_1,M_2)
        & not_collinear(A_3,M_1,M_3)
        & not_collinear(A_3,M_2,M_3)
        & not_collinear(X,Y,M_1)
        & not_collinear(X,Y,M_2)
        & not_collinear(X,M_1,M_2)
        & not_collinear(X,M_1,M_3)
        & not_collinear(X,M_2,M_3)
        & not_collinear(Y,M_1,M_2)
        & not_collinear(Y,M_1,M_3)
        & not_collinear(Y,M_2,M_3)
        & not_equal(A_1,A_2)
        & not_equal(A_0,A_3)
        & not_equal(A_0,A_1)
        & not_equal(A_2,A_3)
        & not_equal(A_0,A_2)
        & not_equal(A_0,X)
        & not_equal(A_0,Y)
        & not_equal(A_0,M_1)
        & not_equal(A_0,M_2)
        & not_equal(A_0,M_3)
        & not_equal(A_1,A_3)
        & not_equal(A_1,X)
        & not_equal(A_1,Y)
        & not_equal(A_1,M_1)
        & not_equal(A_1,M_2)
        & not_equal(A_1,M_3)
        & not_equal(A_2,X)
        & not_equal(A_2,Y)
        & not_equal(A_2,M_1)
        & not_equal(A_2,M_2)
        & not_equal(A_2,M_3)
        & not_equal(A_3,X)
        & not_equal(A_3,Y)
        & not_equal(A_3,M_1)
        & not_equal(A_3,M_2)
        & not_equal(A_3,M_3)
        & not_equal(X,Y)
        & not_equal(X,M_1)
        & not_equal(X,M_2)
        & not_equal(X,M_3)
        & not_equal(Y,M_1)
        & not_equal(Y,M_2)
        & not_equal(Y,M_3)
        & not_equal(M_1,M_2)
        & not_equal(M_1,M_3)
        & not_equal(M_2,M_3) )
     => ( collinear(M_1,M_2,M_3) ) ) ).
