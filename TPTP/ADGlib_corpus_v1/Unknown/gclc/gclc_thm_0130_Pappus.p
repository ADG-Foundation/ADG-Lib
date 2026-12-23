%------------------------------------------------------------------------------
% File     : gclc_thm_0130_Pappus (original name: thm_0130_Pappus.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Pappus' Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $A$, $B$ are collinear; $B_1$, $A_1$, $A_2$ are collinear;
%            $B_1A \parallel A_1B$; $C_1$, $A_1$, $A_2$ are collinear; $C_1B \parallel CB_1$. Non-degeneracy:
%            $A$, $B$, $A_1$ are not collinear, $A$, $B$, $A_2$ are not collinear, $A$, $B$, $B_1$ are not
%            collinear, \ldots (51 in all). Then $A_1C \parallel AC_1$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0130_Pappus.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   56 (   5 main;   51 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, parallel, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 10; point B 90 10; online C A B; point A_1 55 50; point A_2 45 43;
%            line A_1A_2 A_1 A_2; line A_1B A_1 B; parallel AB_1 A A_1B; intersec B_1 A_1A_2 AB_1;
%            line CB_1' C B_1; parallel BC_1' B CB_1'; intersec C_1 A_1A_2 BC_1'
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0130_pappus,conjecture,
    ! [C,A,B,B_1,A_1,A_2,C_1] :
      ( ( collinear(C,A,B)
        & collinear(B_1,A_1,A_2)
        & parallel(B_1,A,A_1,B)
        & collinear(C_1,A_1,A_2)
        & parallel(C_1,B,C,B_1)
        & not_collinear(A,B,A_1)
        & not_collinear(A,B,A_2)
        & not_collinear(A,B,B_1)
        & not_collinear(A,B,C_1)
        & not_collinear(A,C,A_1)
        & not_collinear(A,C,A_2)
        & not_collinear(A,C,B_1)
        & not_collinear(A,C,C_1)
        & not_collinear(A,A_1,A_2)
        & not_collinear(A,A_1,B_1)
        & not_collinear(A,A_1,C_1)
        & not_collinear(A,A_2,B_1)
        & not_collinear(A,A_2,C_1)
        & not_collinear(A,B_1,C_1)
        & not_collinear(B,C,A_1)
        & not_collinear(B,C,A_2)
        & not_collinear(B,C,B_1)
        & not_collinear(B,C,C_1)
        & not_collinear(B,A_1,A_2)
        & not_collinear(B,A_1,B_1)
        & not_collinear(B,A_1,C_1)
        & not_collinear(B,A_2,B_1)
        & not_collinear(B,A_2,C_1)
        & not_collinear(B,B_1,C_1)
        & not_collinear(C,A_1,A_2)
        & not_collinear(C,A_1,B_1)
        & not_collinear(C,A_1,C_1)
        & not_collinear(C,A_2,B_1)
        & not_collinear(C,A_2,C_1)
        & not_collinear(C,B_1,C_1)
        & not_equal(A,B)
        & not_equal(A_1,A_2)
        & not_equal(A,C)
        & not_equal(A,A_1)
        & not_equal(A,A_2)
        & not_equal(A,B_1)
        & not_equal(A,C_1)
        & not_equal(B,C)
        & not_equal(B,A_1)
        & not_equal(B,A_2)
        & not_equal(B,B_1)
        & not_equal(B,C_1)
        & not_equal(C,A_1)
        & not_equal(C,A_2)
        & not_equal(C,B_1)
        & not_equal(C,C_1)
        & not_equal(A_1,B_1)
        & not_equal(A_1,C_1)
        & not_equal(A_2,B_1)
        & not_equal(A_2,C_1)
        & not_equal(B_1,C_1) )
     => ( parallel(A_1,C,A,C_1) ) ) ).
