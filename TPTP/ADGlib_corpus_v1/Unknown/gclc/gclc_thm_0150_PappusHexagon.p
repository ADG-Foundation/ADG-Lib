%------------------------------------------------------------------------------
% File     : gclc_thm_0150_PappusHexagon (original name: thm_0150_PappusHexagon.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Pappus Hexagon Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $A$, $B$ are collinear; $C_1$, $A_1$, $B_1$ are collinear; $P$, $A$, $B_1$ are
%            collinear; $P$, $B$, $A_1$ are collinear; $Q$, $A$, $C_1$ are collinear; $Q$, $C$, $A_1$ are
%            collinear; $S$, $B$, $C_1$ are collinear; $S$, $C$, $B_1$ are collinear. Non-degeneracy: $A$,
%            $B$, $A_1$ are not collinear, $A$, $B$, $B_1$ are not collinear, $A$, $B$, $C_1$ are not
%            collinear, \ldots (111 in all). Then $P$, $Q$, $S$ are collinear.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0150_PappusHexagon.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  119 (   8 main;  111 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 40 10; point B 90 10; online C A B; point A_1 35.20 38.20;
%            point B_1 76.80 64.60; online C_1 A_1 B_1; line A_1B_1 A_1 B_1; line AB_1 A B_1;
%            line AC_1' A C_1; line BA_1 B A_1; line BC_1' B C_1; line CA_1' C A_1; line CB_1' C B_1;
%            intersec P AB_1 BA_1; intersec Q AC_1' CA_1'; intersec S BC_1' CB_1'
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0150_pappushexagon,conjecture,
    ! [C,A,B,C_1,A_1,B_1,P,Q,S] :
      ( ( collinear(C,A,B)
        & collinear(C_1,A_1,B_1)
        & collinear(P,A,B_1)
        & collinear(P,B,A_1)
        & collinear(Q,A,C_1)
        & collinear(Q,C,A_1)
        & collinear(S,B,C_1)
        & collinear(S,C,B_1)
        & not_collinear(A,B,A_1)
        & not_collinear(A,B,B_1)
        & not_collinear(A,B,C_1)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,S)
        & not_collinear(A,C,A_1)
        & not_collinear(A,C,B_1)
        & not_collinear(A,C,C_1)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,S)
        & not_collinear(A,A_1,B_1)
        & not_collinear(A,A_1,C_1)
        & not_collinear(A,A_1,P)
        & not_collinear(A,A_1,Q)
        & not_collinear(A,A_1,S)
        & not_collinear(A,B_1,C_1)
        & not_collinear(A,B_1,Q)
        & not_collinear(A,B_1,S)
        & not_collinear(A,C_1,P)
        & not_collinear(A,C_1,S)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,S)
        & not_collinear(A,Q,S)
        & not_collinear(B,C,A_1)
        & not_collinear(B,C,B_1)
        & not_collinear(B,C,C_1)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,S)
        & not_collinear(B,A_1,B_1)
        & not_collinear(B,A_1,C_1)
        & not_collinear(B,A_1,Q)
        & not_collinear(B,A_1,S)
        & not_collinear(B,B_1,C_1)
        & not_collinear(B,B_1,P)
        & not_collinear(B,B_1,Q)
        & not_collinear(B,B_1,S)
        & not_collinear(B,C_1,P)
        & not_collinear(B,C_1,Q)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,S)
        & not_collinear(B,Q,S)
        & not_collinear(C,A_1,B_1)
        & not_collinear(C,A_1,C_1)
        & not_collinear(C,A_1,P)
        & not_collinear(C,A_1,S)
        & not_collinear(C,B_1,C_1)
        & not_collinear(C,B_1,P)
        & not_collinear(C,B_1,Q)
        & not_collinear(C,C_1,P)
        & not_collinear(C,C_1,Q)
        & not_collinear(C,C_1,S)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,S)
        & not_collinear(C,Q,S)
        & not_collinear(A_1,B_1,P)
        & not_collinear(A_1,B_1,Q)
        & not_collinear(A_1,B_1,S)
        & not_collinear(A_1,C_1,P)
        & not_collinear(A_1,C_1,Q)
        & not_collinear(A_1,C_1,S)
        & not_collinear(A_1,P,Q)
        & not_collinear(A_1,P,S)
        & not_collinear(A_1,Q,S)
        & not_collinear(B_1,C_1,P)
        & not_collinear(B_1,C_1,Q)
        & not_collinear(B_1,C_1,S)
        & not_collinear(B_1,P,Q)
        & not_collinear(B_1,P,S)
        & not_collinear(B_1,Q,S)
        & not_collinear(C_1,P,Q)
        & not_collinear(C_1,P,S)
        & not_collinear(C_1,Q,S)
        & not_equal(A,B)
        & not_equal(A_1,B_1)
        & not_equal(A,B_1)
        & not_equal(B,A_1)
        & not_equal(A,C_1)
        & not_equal(C,A_1)
        & not_equal(B,C_1)
        & not_equal(C,B_1)
        & not_equal(A,C)
        & not_equal(A,A_1)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,S)
        & not_equal(B,C)
        & not_equal(B,B_1)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,S)
        & not_equal(C,C_1)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,S)
        & not_equal(A_1,C_1)
        & not_equal(A_1,P)
        & not_equal(A_1,Q)
        & not_equal(A_1,S)
        & not_equal(B_1,C_1)
        & not_equal(B_1,P)
        & not_equal(B_1,Q)
        & not_equal(B_1,S)
        & not_equal(C_1,P)
        & not_equal(C_1,Q)
        & not_equal(C_1,S)
        & not_equal(P,Q)
        & not_equal(P,S)
        & not_equal(Q,S) )
     => ( collinear(P,Q,S) ) ) ).
