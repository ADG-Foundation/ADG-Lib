%------------------------------------------------------------------------------
% File     : gclc_thm_0310_Example110 (original name: thm_0310_Example110.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 110 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $C$ are collinear; $D1B \parallel AC$; $D1D \parallel AB$; $BE1 = BD1$;
%            $E1$, $B$, $C$ are collinear; $BE = BD1$; $E$, $B$, $C$ are collinear; $F$, $D$, $E$ are
%            collinear; $F$, $A$, $B$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$,
%            $B$, $D$ are not collinear, $A$, $B$, $D1$ are not collinear, \ldots (77 in all). Then
%            $\frac{FD}{EF} = \frac{BC}{AC}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0310_Example110.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   86 (   9 main;   77 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, parallel, congruent, not_collinear, not_equal, ratio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 40; point B 85 40; point C 70 90; online D A C; line b A C;
%            parallel b1 B b; line c A B; parallel c1 D c; intersec D1 b1 c1; line a B C; circle k B D1;
%            intersec2 E1 E k a; line de D E; intersec F de c
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0310_example110,conjecture,
    ! [D,A,C,D1,B,E1,E,F] :
      ( ( collinear(D,A,C)
        & parallel(D1,B,A,C)
        & parallel(D1,D,A,B)
        & congruent(B,E1,B,D1)
        & collinear(E1,B,C)
        & congruent(B,E,B,D1)
        & collinear(E,B,C)
        & collinear(F,D,E)
        & collinear(F,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,D1)
        & not_collinear(A,B,E1)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D1)
        & not_collinear(A,C,E1)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,D1)
        & not_collinear(A,D,E1)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D1,E1)
        & not_collinear(A,D1,E)
        & not_collinear(A,D1,F)
        & not_collinear(A,E1,E)
        & not_collinear(A,E1,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,D1)
        & not_collinear(B,C,F)
        & not_collinear(B,D,D1)
        & not_collinear(B,D,E1)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D1,E1)
        & not_collinear(B,D1,E)
        & not_collinear(B,D1,F)
        & not_collinear(B,E1,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,D1)
        & not_collinear(C,D,E1)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D1,E1)
        & not_collinear(C,D1,E)
        & not_collinear(C,D1,F)
        & not_collinear(C,E1,F)
        & not_collinear(C,E,F)
        & not_collinear(D,D1,E1)
        & not_collinear(D,D1,E)
        & not_collinear(D,D1,F)
        & not_collinear(D,E1,E)
        & not_collinear(D,E1,F)
        & not_collinear(D1,E1,E)
        & not_collinear(D1,E1,F)
        & not_collinear(D1,E,F)
        & not_collinear(E1,E,F)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(D,E)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,D1)
        & not_equal(A,E1)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,D1)
        & not_equal(B,E1)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,D1)
        & not_equal(C,E1)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,D1)
        & not_equal(D,E1)
        & not_equal(D,F)
        & not_equal(D1,E1)
        & not_equal(D1,E)
        & not_equal(D1,F)
        & not_equal(E1,E)
        & not_equal(E1,F)
        & not_equal(E,F) )
     => ( ratio(length(F,D),length(E,F)) = ratio(length(B,C),length(A,C)) ) ) ).
