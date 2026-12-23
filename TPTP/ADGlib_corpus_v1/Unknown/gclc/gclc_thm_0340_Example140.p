%------------------------------------------------------------------------------
% File     : gclc_thm_0340_Example140 (original name: thm_0340_Example140.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 140 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OB = OC$; $OA = OC$; $F$, $A$, $B$ are collinear; $FC \perp AB$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $A$, $B$, $O$ are not collinear, $A$, $C$, $O$ are not
%            collinear, \ldots (19 in all). Then
%            $\mathit{times(ratio(length(A,C),length(O,A)),ratio(length(B,C),length(C,F)))} = \frac{2}{1}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0340_Example140.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   23 (   4 main;   19 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, perpendicular, not_collinear, not_equal, times = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 30; point B 90 30; point C 73 85; line c A B; med mc B C;
%            med mb A C; intersec O mc mb; circle k O A; foot F C c
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%          : Status: 2026-12-02 CounterSatisfiable with the point-only library (efdbac3; casc, 48 cores,
%            saturation after 615 s): the goal (AC*BC = 2R*CF) holds numerically, but every classical proof
%            needs an auxiliary point (the antipode of C, or the midpoint of BC) or the law of sines, which
%            Horn lemmas over the given points cannot provide.  Kept in Unknown as such an example.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0340_example140,conjecture,
    ! [O,B,C,A,F] :
      ( ( congruent(O,B,O,C)
        & congruent(O,A,O,C)
        & collinear(F,A,B)
        & perpendicular(F,C,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,O)
        & not_collinear(A,C,O)
        & not_collinear(A,C,F)
        & not_collinear(A,O,F)
        & not_collinear(B,C,O)
        & not_collinear(B,C,F)
        & not_collinear(B,O,F)
        & not_collinear(C,O,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,O)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(B,F)
        & not_equal(C,O)
        & not_equal(C,F)
        & not_equal(O,F) )
     => ( times(ratio(length(A,C),length(O,A)),ratio(length(B,C),length(C,F))) = r_2_1 ) ) ).
