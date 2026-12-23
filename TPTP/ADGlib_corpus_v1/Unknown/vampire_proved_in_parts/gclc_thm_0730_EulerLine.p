%------------------------------------------------------------------------------
% File     : gclc_thm_0730_EulerLine (original name: thm_0730_EulerLine.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Eualer Line Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_area_method.ax, ADGlib_constants.ax).
% English  : Assume that $C_1$ is the midpoint of $AB$; $A_1$ is the midpoint of $BC$; $T$, $A$, $A_1$ are
%            collinear; $T$, $C$, $C_1$ are collinear; $OB = OC$; $OA = OB$; $H$, $A$, $A_2$ are collinear;
%            $H$, $C$, $C_2$ are collinear; $A_2$ is the foot of the perpendicular from $A$ to $BC$; $C_2$ is
%            the foot of the perpendicular from $C$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $A$, $C$, $T$ are not collinear, $A$, $C$, $H$ are not collinear, \ldots (26 in all). Then
%            $\mathit{signedRatio(H,T,T,O)} = \frac{2}{1}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0730_EulerLine.gcl
%
% Status   : Theorem
% Syntax   : Number of points        :   10
%            Number of premises      :   36 (  10 main;   26 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, collinear, congruent, foot, not_collinear, not_equal, signedRatio
%                                      = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 90 20; point C 70 80; midpoint C_1 A B;
%            midpoint A_1 B C; line at A A_1; line ct C C_1; intersec T at ct; med a B C; med c A B;
%            intersec O a c; line ab A B; line bc B C; foot C_2 C ab; foot A_2 A bc; line ah A A_2;
%            line ch C C_2; intersec H ah ch; line oth O T
%          : Translated automatically.
%          : Goal: 2026-11-14 GCLC's goal with signed ratios (signedRatio, negate) or harmonic, faithful and
%            a single atom.
%          : 2026-11-23 proved in parts (the steps of a hand-reconstructed area-method proof) and as a whole with
%            only the needed axioms (see _needed_axioms); not proved with ADGlib + ADGlib_area_method (casc, 600
%            s); moved from Unknown/gclc; premises cut via the step proofs: 162 -> 36.
%          : 2026-11-25 ground premise cut with the needed axioms (points as constants, each premise a
%            hypothesis): all 36 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
fof(gclc_thm_0730_eulerline,conjecture,
    ! [C_1,A,B,A_1,C,T,O,H,A_2,C_2] :
      ( ( midpoint(C_1,A,B)
        & midpoint(A_1,B,C)
        & collinear(T,A,A_1)
        & collinear(T,C,C_1)
        & congruent(O,B,O,C)
        & congruent(O,A,O,B)
        & collinear(H,A,A_2)
        & collinear(H,C,C_2)
        & foot(A_2,A,B,C)
        & foot(C_2,C,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,C,T)
        & not_collinear(A,C,H)
        & not_collinear(A,T,H)
        & not_collinear(C_1,A_1,O)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(A,A_2)
        & not_equal(C,C_2)
        & not_equal(A,C)
        & not_equal(A,C_1)
        & not_equal(A,O)
        & not_equal(A,H)
        & not_equal(B,C_1)
        & not_equal(B,A_1)
        & not_equal(B,O)
        & not_equal(C,A_1)
        & not_equal(C,O)
        & not_equal(C,H)
        & not_equal(C_1,A_1)
        & not_equal(C_1,O)
        & not_equal(A_1,T)
        & not_equal(A_1,O)
        & not_equal(T,O)
        & not_equal(C_2,H)
        & not_equal(A_2,H) )
     => ( signedRatio(H,T,T,O) = r_2_1 ) ) ).
