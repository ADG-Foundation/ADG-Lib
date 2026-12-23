%------------------------------------------------------------------------------
% File     : gclc_thm_0140_PappusDual (original name: thm_0140_PappusDual.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Pappus' Dual Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $A_1$, $O_1$, $B$ are collinear; $A_1$, $O$, $C$ are collinear; $B_1$, $O$, $A$ are
%            collinear; $B_1$, $O_1$, $C$ are collinear; $C_1$, $O$, $B$ are collinear; $C_1$, $O_1$, $A$ are
%            collinear; $I$, $B$, $B_1$ are collinear; $I$, $A$, $A_1$ are collinear. Non-degeneracy: $O$,
%            $A$, $B$ are not collinear, $O$, $A$, $C$ are not collinear, $O$, $A$, $O_1$ are not collinear,
%            \ldots (111 in all). Then $C$, $C_1$, $I$ are collinear.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0140_PappusDual.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  119 (   8 main;  111 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point O 25.80 48.30; point A 95.20 55.00; point B 120.10 91.60;
%            point C 44.50 112.70; point O_1 62.40 56.80; line o1b O_1 B; line oc O C; line oa O A;
%            line o1c O_1 C; line ob O B; line o1a O_1 A; intersec A_1 o1b oc; intersec B_1 oa o1c;
%            line bb1 B B_1; line aa1 A A_1; intersec C_1 ob o1a; intersec I bb1 aa1; line cc1i C I
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0140_pappusdual,conjecture,
    ! [A_1,O_1,B,O,C,B_1,A,C_1,I] :
      ( ( collinear(A_1,O_1,B)
        & collinear(A_1,O,C)
        & collinear(B_1,O,A)
        & collinear(B_1,O_1,C)
        & collinear(C_1,O,B)
        & collinear(C_1,O_1,A)
        & collinear(I,B,B_1)
        & collinear(I,A,A_1)
        & not_collinear(O,A,B)
        & not_collinear(O,A,C)
        & not_collinear(O,A,O_1)
        & not_collinear(O,A,A_1)
        & not_collinear(O,A,C_1)
        & not_collinear(O,A,I)
        & not_collinear(O,B,C)
        & not_collinear(O,B,O_1)
        & not_collinear(O,B,A_1)
        & not_collinear(O,B,B_1)
        & not_collinear(O,B,I)
        & not_collinear(O,C,O_1)
        & not_collinear(O,C,B_1)
        & not_collinear(O,C,C_1)
        & not_collinear(O,C,I)
        & not_collinear(O,O_1,A_1)
        & not_collinear(O,O_1,B_1)
        & not_collinear(O,O_1,C_1)
        & not_collinear(O,O_1,I)
        & not_collinear(O,A_1,B_1)
        & not_collinear(O,A_1,C_1)
        & not_collinear(O,A_1,I)
        & not_collinear(O,B_1,C_1)
        & not_collinear(O,B_1,I)
        & not_collinear(O,C_1,I)
        & not_collinear(A,B,C)
        & not_collinear(A,B,O_1)
        & not_collinear(A,B,A_1)
        & not_collinear(A,B,B_1)
        & not_collinear(A,B,C_1)
        & not_collinear(A,B,I)
        & not_collinear(A,C,O_1)
        & not_collinear(A,C,A_1)
        & not_collinear(A,C,B_1)
        & not_collinear(A,C,C_1)
        & not_collinear(A,C,I)
        & not_collinear(A,O_1,A_1)
        & not_collinear(A,O_1,B_1)
        & not_collinear(A,O_1,I)
        & not_collinear(A,A_1,B_1)
        & not_collinear(A,A_1,C_1)
        & not_collinear(A,B_1,C_1)
        & not_collinear(A,B_1,I)
        & not_collinear(A,C_1,I)
        & not_collinear(B,C,O_1)
        & not_collinear(B,C,A_1)
        & not_collinear(B,C,B_1)
        & not_collinear(B,C,C_1)
        & not_collinear(B,C,I)
        & not_collinear(B,O_1,B_1)
        & not_collinear(B,O_1,C_1)
        & not_collinear(B,O_1,I)
        & not_collinear(B,A_1,B_1)
        & not_collinear(B,A_1,C_1)
        & not_collinear(B,A_1,I)
        & not_collinear(B,B_1,C_1)
        & not_collinear(B,C_1,I)
        & not_collinear(C,O_1,A_1)
        & not_collinear(C,O_1,C_1)
        & not_collinear(C,O_1,I)
        & not_collinear(C,A_1,B_1)
        & not_collinear(C,A_1,C_1)
        & not_collinear(C,A_1,I)
        & not_collinear(C,B_1,C_1)
        & not_collinear(C,B_1,I)
        & not_collinear(O_1,A_1,B_1)
        & not_collinear(O_1,A_1,C_1)
        & not_collinear(O_1,A_1,I)
        & not_collinear(O_1,B_1,C_1)
        & not_collinear(O_1,B_1,I)
        & not_collinear(O_1,C_1,I)
        & not_collinear(A_1,B_1,C_1)
        & not_collinear(A_1,B_1,I)
        & not_collinear(A_1,C_1,I)
        & not_collinear(B_1,C_1,I)
        & not_equal(O_1,B)
        & not_equal(O,C)
        & not_equal(O,A)
        & not_equal(O_1,C)
        & not_equal(O,B)
        & not_equal(O_1,A)
        & not_equal(B,B_1)
        & not_equal(A,A_1)
        & not_equal(O,O_1)
        & not_equal(O,A_1)
        & not_equal(O,B_1)
        & not_equal(O,C_1)
        & not_equal(O,I)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,B_1)
        & not_equal(A,C_1)
        & not_equal(A,I)
        & not_equal(B,C)
        & not_equal(B,A_1)
        & not_equal(B,C_1)
        & not_equal(B,I)
        & not_equal(C,A_1)
        & not_equal(C,B_1)
        & not_equal(C,C_1)
        & not_equal(C,I)
        & not_equal(O_1,A_1)
        & not_equal(O_1,B_1)
        & not_equal(O_1,C_1)
        & not_equal(O_1,I)
        & not_equal(A_1,B_1)
        & not_equal(A_1,C_1)
        & not_equal(A_1,I)
        & not_equal(B_1,C_1)
        & not_equal(B_1,I)
        & not_equal(C_1,I) )
     => ( collinear(C,C_1,I) ) ) ).
