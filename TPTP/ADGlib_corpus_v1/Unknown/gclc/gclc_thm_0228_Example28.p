%------------------------------------------------------------------------------
% File     : gclc_thm_0228_Example28 (original name: thm_0228_Example28.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 28 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$, $A$, $C_1$ are collinear; $O$, $A_1$, $C$ are collinear; $H$, $B$, $A_1$ are
%            collinear; $H$, $C$, $C_1$ are collinear; $B_1$, $B$, $O$ are collinear; $B_1$, $A$, $H$ are
%            collinear; $I$, $C$, $B_1$ are collinear; $I$, $B$, $C_1$ are collinear. Non-degeneracy: $A$,
%            $C_1$, $B$ are not collinear, $A$, $C_1$, $A_1$ are not collinear, $A$, $C_1$, $C$ are not
%            collinear, \ldots (111 in all). Then $A$, $A_1$, $I$ are collinear.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0228_Example28.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  119 (   8 main;  111 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 30 20; point C_1 58 20; point B 20 37; point A_1 37 50;
%            point C 60 35; line ac1 A C_1; line a1c A_1 C; intersec O ac1 a1c; line ba1 B A_1;
%            line cc1 C C_1; intersec H ba1 cc1; line ah A H; line bo B O; intersec B_1 bo ah; line cb1 C B_1;
%            line bc1 B C_1; intersec I cb1 bc1
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0228_example28,conjecture,
    ! [O,A,C_1,A_1,C,H,B,B_1,I] :
      ( ( collinear(O,A,C_1)
        & collinear(O,A_1,C)
        & collinear(H,B,A_1)
        & collinear(H,C,C_1)
        & collinear(B_1,B,O)
        & collinear(B_1,A,H)
        & collinear(I,C,B_1)
        & collinear(I,B,C_1)
        & not_collinear(A,C_1,B)
        & not_collinear(A,C_1,A_1)
        & not_collinear(A,C_1,C)
        & not_collinear(A,C_1,H)
        & not_collinear(A,C_1,B_1)
        & not_collinear(A,C_1,I)
        & not_collinear(A,B,A_1)
        & not_collinear(A,B,C)
        & not_collinear(A,B,O)
        & not_collinear(A,B,H)
        & not_collinear(A,B,B_1)
        & not_collinear(A,B,I)
        & not_collinear(A,A_1,C)
        & not_collinear(A,A_1,O)
        & not_collinear(A,A_1,H)
        & not_collinear(A,A_1,B_1)
        & not_collinear(A,C,O)
        & not_collinear(A,C,H)
        & not_collinear(A,C,B_1)
        & not_collinear(A,C,I)
        & not_collinear(A,O,H)
        & not_collinear(A,O,B_1)
        & not_collinear(A,O,I)
        & not_collinear(A,H,I)
        & not_collinear(A,B_1,I)
        & not_collinear(C_1,B,A_1)
        & not_collinear(C_1,B,C)
        & not_collinear(C_1,B,O)
        & not_collinear(C_1,B,H)
        & not_collinear(C_1,B,B_1)
        & not_collinear(C_1,A_1,C)
        & not_collinear(C_1,A_1,O)
        & not_collinear(C_1,A_1,H)
        & not_collinear(C_1,A_1,B_1)
        & not_collinear(C_1,A_1,I)
        & not_collinear(C_1,C,O)
        & not_collinear(C_1,C,B_1)
        & not_collinear(C_1,C,I)
        & not_collinear(C_1,O,H)
        & not_collinear(C_1,O,B_1)
        & not_collinear(C_1,O,I)
        & not_collinear(C_1,H,B_1)
        & not_collinear(C_1,H,I)
        & not_collinear(C_1,B_1,I)
        & not_collinear(B,A_1,C)
        & not_collinear(B,A_1,O)
        & not_collinear(B,A_1,B_1)
        & not_collinear(B,A_1,I)
        & not_collinear(B,C,O)
        & not_collinear(B,C,H)
        & not_collinear(B,C,B_1)
        & not_collinear(B,C,I)
        & not_collinear(B,O,H)
        & not_collinear(B,O,I)
        & not_collinear(B,H,B_1)
        & not_collinear(B,H,I)
        & not_collinear(B,B_1,I)
        & not_collinear(A_1,C,H)
        & not_collinear(A_1,C,B_1)
        & not_collinear(A_1,C,I)
        & not_collinear(A_1,O,H)
        & not_collinear(A_1,O,B_1)
        & not_collinear(A_1,O,I)
        & not_collinear(A_1,H,B_1)
        & not_collinear(A_1,H,I)
        & not_collinear(A_1,B_1,I)
        & not_collinear(C,O,H)
        & not_collinear(C,O,B_1)
        & not_collinear(C,O,I)
        & not_collinear(C,H,B_1)
        & not_collinear(C,H,I)
        & not_collinear(O,H,B_1)
        & not_collinear(O,H,I)
        & not_collinear(O,B_1,I)
        & not_collinear(H,B_1,I)
        & not_equal(A,C_1)
        & not_equal(A_1,C)
        & not_equal(B,A_1)
        & not_equal(C,C_1)
        & not_equal(B,O)
        & not_equal(A,H)
        & not_equal(C,B_1)
        & not_equal(B,C_1)
        & not_equal(A,B)
        & not_equal(A,A_1)
        & not_equal(A,C)
        & not_equal(A,O)
        & not_equal(A,B_1)
        & not_equal(A,I)
        & not_equal(C_1,A_1)
        & not_equal(C_1,O)
        & not_equal(C_1,H)
        & not_equal(C_1,B_1)
        & not_equal(C_1,I)
        & not_equal(B,C)
        & not_equal(B,H)
        & not_equal(B,B_1)
        & not_equal(B,I)
        & not_equal(A_1,O)
        & not_equal(A_1,H)
        & not_equal(A_1,B_1)
        & not_equal(A_1,I)
        & not_equal(C,O)
        & not_equal(C,H)
        & not_equal(C,I)
        & not_equal(O,H)
        & not_equal(O,B_1)
        & not_equal(O,I)
        & not_equal(H,B_1)
        & not_equal(H,I)
        & not_equal(B_1,I) )
     => ( collinear(A,A_1,I) ) ) ).
