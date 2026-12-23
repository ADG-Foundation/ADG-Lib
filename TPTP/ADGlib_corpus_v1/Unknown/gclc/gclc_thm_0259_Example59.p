%------------------------------------------------------------------------------
% File     : gclc_thm_0259_Example59 (original name: thm_0259_Example59.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 59 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $A_1$, $C$, $O_1$ are collinear; $A_1$, $A$, $O$ are collinear; $B_1$, $A$, $O_1$ are
%            collinear; $B_1$, $B$, $O$ are collinear; $C_1$, $B$, $O_1$ are collinear; $C_1$, $C$, $O$ are
%            collinear; $O_2$, $B$, $A_1$ are collinear; $O_2$, $A$, $C_1$ are collinear. Non-degeneracy: $O$,
%            $A$, $B$ are not collinear, $O$, $A$, $C$ are not collinear, $O$, $A$, $O_1$ are not collinear,
%            \ldots (111 in all). Then $C$, $B_1$, $O_2$ are collinear.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0259_Example59.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  119 (   8 main;  111 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point O 20 20; point A 70 20; point B 40.40 60.70; point C 73.20 52.50;
%            point O_1 57.10 64.00; line co1 C O_1; line ao A O; line ao1 A O_1; line bo B O; line bo1 B O_1;
%            line co C O; intersec A_1 co1 ao; intersec B_1 ao1 bo; intersec C_1 bo1 co; line ba1 B A_1;
%            line ac1 A C_1; intersec O_2 ba1 ac1
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0259_example59,conjecture,
    ! [A_1,C,O_1,A,O,B_1,B,C_1,O_2] :
      ( ( collinear(A_1,C,O_1)
        & collinear(A_1,A,O)
        & collinear(B_1,A,O_1)
        & collinear(B_1,B,O)
        & collinear(C_1,B,O_1)
        & collinear(C_1,C,O)
        & collinear(O_2,B,A_1)
        & collinear(O_2,A,C_1)
        & not_collinear(O,A,B)
        & not_collinear(O,A,C)
        & not_collinear(O,A,O_1)
        & not_collinear(O,A,B_1)
        & not_collinear(O,A,C_1)
        & not_collinear(O,A,O_2)
        & not_collinear(O,B,C)
        & not_collinear(O,B,O_1)
        & not_collinear(O,B,A_1)
        & not_collinear(O,B,C_1)
        & not_collinear(O,B,O_2)
        & not_collinear(O,C,O_1)
        & not_collinear(O,C,A_1)
        & not_collinear(O,C,B_1)
        & not_collinear(O,C,O_2)
        & not_collinear(O,O_1,A_1)
        & not_collinear(O,O_1,B_1)
        & not_collinear(O,O_1,C_1)
        & not_collinear(O,O_1,O_2)
        & not_collinear(O,A_1,B_1)
        & not_collinear(O,A_1,C_1)
        & not_collinear(O,A_1,O_2)
        & not_collinear(O,B_1,C_1)
        & not_collinear(O,B_1,O_2)
        & not_collinear(O,C_1,O_2)
        & not_collinear(A,B,C)
        & not_collinear(A,B,O_1)
        & not_collinear(A,B,A_1)
        & not_collinear(A,B,B_1)
        & not_collinear(A,B,C_1)
        & not_collinear(A,B,O_2)
        & not_collinear(A,C,O_1)
        & not_collinear(A,C,A_1)
        & not_collinear(A,C,B_1)
        & not_collinear(A,C,C_1)
        & not_collinear(A,C,O_2)
        & not_collinear(A,O_1,A_1)
        & not_collinear(A,O_1,C_1)
        & not_collinear(A,O_1,O_2)
        & not_collinear(A,A_1,B_1)
        & not_collinear(A,A_1,C_1)
        & not_collinear(A,A_1,O_2)
        & not_collinear(A,B_1,C_1)
        & not_collinear(A,B_1,O_2)
        & not_collinear(B,C,O_1)
        & not_collinear(B,C,A_1)
        & not_collinear(B,C,B_1)
        & not_collinear(B,C,C_1)
        & not_collinear(B,C,O_2)
        & not_collinear(B,O_1,A_1)
        & not_collinear(B,O_1,B_1)
        & not_collinear(B,O_1,O_2)
        & not_collinear(B,A_1,B_1)
        & not_collinear(B,A_1,C_1)
        & not_collinear(B,B_1,C_1)
        & not_collinear(B,B_1,O_2)
        & not_collinear(B,C_1,O_2)
        & not_collinear(C,O_1,B_1)
        & not_collinear(C,O_1,C_1)
        & not_collinear(C,O_1,O_2)
        & not_collinear(C,A_1,B_1)
        & not_collinear(C,A_1,C_1)
        & not_collinear(C,A_1,O_2)
        & not_collinear(C,B_1,C_1)
        & not_collinear(C,C_1,O_2)
        & not_collinear(O_1,A_1,B_1)
        & not_collinear(O_1,A_1,C_1)
        & not_collinear(O_1,A_1,O_2)
        & not_collinear(O_1,B_1,C_1)
        & not_collinear(O_1,B_1,O_2)
        & not_collinear(O_1,C_1,O_2)
        & not_collinear(A_1,B_1,C_1)
        & not_collinear(A_1,B_1,O_2)
        & not_collinear(A_1,C_1,O_2)
        & not_collinear(B_1,C_1,O_2)
        & not_equal(C,O_1)
        & not_equal(A,O)
        & not_equal(A,O_1)
        & not_equal(B,O)
        & not_equal(B,O_1)
        & not_equal(C,O)
        & not_equal(B,A_1)
        & not_equal(A,C_1)
        & not_equal(O,O_1)
        & not_equal(O,A_1)
        & not_equal(O,B_1)
        & not_equal(O,C_1)
        & not_equal(O,O_2)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,A_1)
        & not_equal(A,B_1)
        & not_equal(A,O_2)
        & not_equal(B,C)
        & not_equal(B,B_1)
        & not_equal(B,C_1)
        & not_equal(B,O_2)
        & not_equal(C,A_1)
        & not_equal(C,B_1)
        & not_equal(C,C_1)
        & not_equal(C,O_2)
        & not_equal(O_1,A_1)
        & not_equal(O_1,B_1)
        & not_equal(O_1,C_1)
        & not_equal(O_1,O_2)
        & not_equal(A_1,B_1)
        & not_equal(A_1,C_1)
        & not_equal(A_1,O_2)
        & not_equal(B_1,C_1)
        & not_equal(B_1,O_2)
        & not_equal(C_1,O_2) )
     => ( collinear(C,B_1,O_2) ) ) ).
