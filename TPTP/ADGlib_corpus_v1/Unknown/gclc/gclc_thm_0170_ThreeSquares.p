%------------------------------------------------------------------------------
% File     : gclc_thm_0170_ThreeSquares (original name: thm_0170_ThreeSquares.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Three squares
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $A$, $B$ are collinear; $\frac{AC}{AB} = \frac{2}{1}$; $D$, $A$, $B$ are
%            collinear; $\frac{AD}{AB} = \frac{3}{1}$; $AA_1 = AB$; $A_1A \perp AB$; $AA_2 = AB$;
%            $A_2A \perp AB$; $D_1A_1 \parallel AB$; $D_1D \perp AB$. Non-degeneracy: $A$, $B$, $A_1$ are not
%            collinear, $A$, $B$, $A_2$ are not collinear, $A$, $B$, $D_1$ are not collinear, \ldots (51 in
%            all). Order and orientation: $B$ lies strictly between $A$ and $D$; $C$ lies strictly between
%            $A$ and $D$. Then
%            $\angle[CD_1,CD] = \mathit{plus(fullAngle(A,D\_1,A,D),fullAngle(B,D\_1,B,D))}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0170_ThreeSquares.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   63 (  10 main;   51 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, ratio = ..., congruent, perpendicular, parallel,
%                                      not_collinear, not_equal, fullAngle = ..., between
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 50 20; towards C A B 2; towards D A B 3; line ab A B;
%            perp a A ab; circle k A B; intersec2 A_1 A_2 k a; perp ab1 A_1 a; perp d D ab; intersec D_1 ab1 d
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%          : Fixed: 2026-12-21 added between(A,B,D), between(A,C,D): the GCLC towards constructions give
%            signed ratios, the premises only the lengths; C and D are on the side of B; without them the
%            conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0170_threesquares,conjecture,
    ! [C,A,B,D,A_1,A_2,D_1] :
      ( ( collinear(C,A,B)
        & ratio(length(A,C),length(A,B)) = r_2_1
        & collinear(D,A,B)
        & ratio(length(A,D),length(A,B)) = r_3_1
        & congruent(A,A_1,A,B)
        & perpendicular(A_1,A,A,B)
        & congruent(A,A_2,A,B)
        & perpendicular(A_2,A,A,B)
        & parallel(D_1,A_1,A,B)
        & perpendicular(D_1,D,A,B)
        & not_collinear(A,B,A_1)
        & not_collinear(A,B,A_2)
        & not_collinear(A,B,D_1)
        & not_collinear(A,C,A_1)
        & not_collinear(A,C,A_2)
        & not_collinear(A,C,D_1)
        & not_collinear(A,D,A_1)
        & not_collinear(A,D,A_2)
        & not_collinear(A,D,D_1)
        & not_collinear(A,A_1,D_1)
        & not_collinear(A,A_2,D_1)
        & not_collinear(B,C,A_1)
        & not_collinear(B,C,A_2)
        & not_collinear(B,C,D_1)
        & not_collinear(B,D,A_1)
        & not_collinear(B,D,A_2)
        & not_collinear(B,D,D_1)
        & not_collinear(B,A_1,A_2)
        & not_collinear(B,A_1,D_1)
        & not_collinear(B,A_2,D_1)
        & not_collinear(C,D,A_1)
        & not_collinear(C,D,A_2)
        & not_collinear(C,D,D_1)
        & not_collinear(C,A_1,A_2)
        & not_collinear(C,A_1,D_1)
        & not_collinear(C,A_2,D_1)
        & not_collinear(D,A_1,A_2)
        & not_collinear(D,A_1,D_1)
        & not_collinear(D,A_2,D_1)
        & not_collinear(A_1,A_2,D_1)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,A_1)
        & not_equal(A,A_2)
        & not_equal(A,D_1)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,A_1)
        & not_equal(B,A_2)
        & not_equal(B,D_1)
        & not_equal(C,D)
        & not_equal(C,A_1)
        & not_equal(C,A_2)
        & not_equal(C,D_1)
        & not_equal(D,A_1)
        & not_equal(D,A_2)
        & not_equal(D,D_1)
        & not_equal(A_1,A_2)
        & not_equal(A_1,D_1)
        & not_equal(A_2,D_1)
        & between(A,B,D)
        & between(A,C,D) )
     => ( fullAngle(C,D_1,C,D) = plus(fullAngle(A,D_1,A,D),fullAngle(B,D_1,B,D)) ) ) ).
