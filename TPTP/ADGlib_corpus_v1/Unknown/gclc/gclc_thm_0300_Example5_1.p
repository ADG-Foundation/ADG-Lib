%------------------------------------------------------------------------------
% File     : gclc_thm_0300_Example5_1 (original name: thm_0300_Example5_1.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 5.1 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = AB$; $DA \perp AB$; $AD_1 = AB$; $D_1A \perp AB$; $CD \parallel AB$;
%            $CB \perp AB$; $BE = BD$; $EC \parallel BD$; $BE_1 = BD$; $E_1C \parallel BD$; $F$, $B$, $E$ are
%            collinear; $F$, $C$, $D$ are collinear. Non-degeneracy: $A$, $B$, $D$ are not collinear, $A$,
%            $B$, $D_1$ are not collinear, $A$, $B$, $C$ are not collinear, \ldots (80 in all). Then
%            $DF = DE$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0300_Example5_1.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   92 (  12 main;   80 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, parallel, collinear, not_collinear, not_equal
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 59 20; point B 78 20; line ab A B; perp p A ab; circle k A B;
%            intersec2 D D_1 k p; perp q D p; perp r B ab; intersec C q r; line d B D; parallel c C d;
%            circle k1 B D; intersec2 E E_1 k1 c; line be B E; line cd C D; intersec F be cd
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0300_example5_1,conjecture,
    ! [A,D,B,D_1,C,E,E_1,F] :
      ( ( congruent(A,D,A,B)
        & perpendicular(D,A,A,B)
        & congruent(A,D_1,A,B)
        & perpendicular(D_1,A,A,B)
        & parallel(C,D,A,B)
        & perpendicular(C,B,A,B)
        & congruent(B,E,B,D)
        & parallel(E,C,B,D)
        & congruent(B,E_1,B,D)
        & parallel(E_1,C,B,D)
        & collinear(F,B,E)
        & collinear(F,C,D)
        & not_collinear(A,B,D)
        & not_collinear(A,B,D_1)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,B,E_1)
        & not_collinear(A,B,F)
        & not_collinear(A,D,C)
        & not_collinear(A,D,E)
        & not_collinear(A,D,E_1)
        & not_collinear(A,D,F)
        & not_collinear(A,D_1,C)
        & not_collinear(A,D_1,E)
        & not_collinear(A,D_1,E_1)
        & not_collinear(A,D_1,F)
        & not_collinear(A,C,E)
        & not_collinear(A,C,E_1)
        & not_collinear(A,C,F)
        & not_collinear(A,E,E_1)
        & not_collinear(A,E,F)
        & not_collinear(A,E_1,F)
        & not_collinear(B,D,D_1)
        & not_collinear(B,D,C)
        & not_collinear(B,D,E)
        & not_collinear(B,D,E_1)
        & not_collinear(B,D,F)
        & not_collinear(B,D_1,C)
        & not_collinear(B,D_1,E)
        & not_collinear(B,D_1,E_1)
        & not_collinear(B,D_1,F)
        & not_collinear(B,C,E)
        & not_collinear(B,C,E_1)
        & not_collinear(B,C,F)
        & not_collinear(B,E,E_1)
        & not_collinear(B,E_1,F)
        & not_collinear(D,D_1,C)
        & not_collinear(D,D_1,E)
        & not_collinear(D,D_1,E_1)
        & not_collinear(D,D_1,F)
        & not_collinear(D,C,E)
        & not_collinear(D,C,E_1)
        & not_collinear(D,E,E_1)
        & not_collinear(D,E,F)
        & not_collinear(D,E_1,F)
        & not_collinear(D_1,C,E)
        & not_collinear(D_1,C,E_1)
        & not_collinear(D_1,C,F)
        & not_collinear(D_1,E,E_1)
        & not_collinear(D_1,E,F)
        & not_collinear(D_1,E_1,F)
        & not_collinear(C,E,F)
        & not_collinear(C,E_1,F)
        & not_collinear(E,E_1,F)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,D_1)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,E_1)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,D_1)
        & not_equal(B,C)
        & not_equal(B,E_1)
        & not_equal(B,F)
        & not_equal(D,D_1)
        & not_equal(D,E)
        & not_equal(D,E_1)
        & not_equal(D,F)
        & not_equal(D_1,C)
        & not_equal(D_1,E)
        & not_equal(D_1,E_1)
        & not_equal(D_1,F)
        & not_equal(C,E)
        & not_equal(C,E_1)
        & not_equal(C,F)
        & not_equal(E,E_1)
        & not_equal(E,F)
        & not_equal(E_1,F) )
     => ( congruent(D,F,D,E) ) ) ).
