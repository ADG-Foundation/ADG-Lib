%------------------------------------------------------------------------------
% File     : gclc_thm_0321_Example121 (original name: thm_0321_Example121.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 121 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $EA \parallel BD$; $E$, $C$, $D$ are collinear; $F$, $A$, $B$ are collinear;
%            $FE \parallel BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not
%            collinear, $A$, $B$, $E$ are not collinear, \ldots (33 in all). Then $AC \parallel DF$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0321_Example121.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   37 (   4 main;   33 non-degeneracy;    0 order/orientation)
%            Predicates used         : parallel, collinear, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 35; point B 90 35; point C 70 90; point D 50 20; line bd B D;
%            parallel ae A bd; line cd C D; intersec E ae cd; line bc B C; parallel ef E bc; line ab A B;
%            intersec F ab ef
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0321_example121,conjecture,
    ! [E,A,B,D,C,F] :
      ( ( parallel(E,A,B,D)
        & collinear(E,C,D)
        & collinear(F,A,B)
        & parallel(F,E,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_collinear(D,E,F)
        & not_equal(C,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( parallel(A,C,D,F) ) ) ).
