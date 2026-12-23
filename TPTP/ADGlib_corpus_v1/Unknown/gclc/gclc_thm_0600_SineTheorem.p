%------------------------------------------------------------------------------
% File     : gclc_thm_0600_SineTheorem (original name: thm_0600_SineTheorem.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Sine Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OA = OB$; $OA = OC$; $D$, $A$, $B$ are collinear; $DC \perp AB$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $A$, $B$, $O$ are not collinear, $A$, $C$, $O$ are not
%            collinear, \ldots (19 in all). Then
%            $\mathit{times(ratio(length(B,C),length(A,O)),ratio(length(C,A),length(C,D)))} = \frac{2}{1}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0600_SineTheorem.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   23 (   4 main;   19 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, perpendicular, not_collinear, not_equal, times = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 30; point B 90 30; point C 70 90; med mc A B; med mb A C;
%            intersec O mc mb; circle k O A; line c A B; foot D C c
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0600_sinetheorem,conjecture,
    ! [O,A,B,C,D] :
      ( ( congruent(O,A,O,B)
        & congruent(O,A,O,C)
        & collinear(D,A,B)
        & perpendicular(D,C,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,O)
        & not_collinear(A,C,O)
        & not_collinear(A,C,D)
        & not_collinear(A,O,D)
        & not_collinear(B,C,O)
        & not_collinear(B,C,D)
        & not_collinear(B,O,D)
        & not_collinear(C,O,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,O)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(B,D)
        & not_equal(C,O)
        & not_equal(C,D)
        & not_equal(O,D) )
     => ( times(ratio(length(B,C),length(A,O)),ratio(length(C,A),length(C,D))) = r_2_1 ) ) ).
