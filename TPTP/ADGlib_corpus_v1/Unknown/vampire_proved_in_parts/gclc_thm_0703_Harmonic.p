%------------------------------------------------------------------------------
% File     : gclc_thm_0703_Harmonic (original name: thm_0703_Harmonic.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Projection Keeps Cross Ratio
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax, ADGlib_area_method.ax).
% English  : Assume that $D$, $A$, $C$ are collinear; $B$, $A$, $C$ are collinear; $A_1$, $A$, $O$ are
%            collinear; $B_1$, $B$, $O$ are collinear; $C_1$, $A_1$, $B_1$ are collinear; $C_1$, $C$, $O$ are
%            collinear; $D_1$, $A_1$, $B_1$ are collinear; $D_1$, $D$, $O$ are collinear. Non-degeneracy: $A$,
%            $C$, $O$ are not collinear, $A$, $D$, $O$ are not collinear, $C$, $B$, $O$ are not collinear,
%            \ldots (24 in all). Then
%            $\mathit{times(signedRatio(C,A,C,B),signedRatio(D,B,D,A))} = \mathit{times(signedRatio(C\_1,A\_1,C\_1,B\_1),signedRatio(D\_1,B\_1,D\_1,A\_1))}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0703_Harmonic.gcl
%
% Status   : Theorem
% Syntax   : Number of points        :    9
%            Number of premises      :   32 (   8 main;   24 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, not_collinear, not_equal, times = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point C 40 20; line a A C; online D A C; online B A C;
%            point O 80 70; line ao A O; line bo B O; line co C O; line do D O; online A_1 A O;
%            online B_1 B O; line ab1' A_1 B_1; intersec C_1 ab1' co; intersec D_1 ab1' do
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%          : 2026-11-23 proved in parts only (22 steps of a hand-reconstructed area-method proof, each proved by
%            Vampire); the whole problem is not proved, neither with ADGlib + ADGlib_area_method nor with only the
%            needed axioms (casc, 300-600 s); moved from Unknown/gclc; premises cut via the step proofs: 116 ->
%            32.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
fof(gclc_thm_0703_harmonic,conjecture,
    ! [D,A,C,B,A_1,O,B_1,C_1,D_1] :
      ( ( collinear(D,A,C)
        & collinear(B,A,C)
        & collinear(A_1,A,O)
        & collinear(B_1,B,O)
        & collinear(C_1,A_1,B_1)
        & collinear(C_1,C,O)
        & collinear(D_1,A_1,B_1)
        & collinear(D_1,D,O)
        & not_collinear(A,C,O)
        & not_collinear(A,D,O)
        & not_collinear(C,B,O)
        & not_collinear(C,O,A_1)
        & not_collinear(C,O,B_1)
        & not_collinear(D,B,O)
        & not_collinear(D,O,A_1)
        & not_collinear(D,O,B_1)
        & not_equal(A,C)
        & not_equal(A,O)
        & not_equal(B,O)
        & not_equal(A_1,B_1)
        & not_equal(C,O)
        & not_equal(D,O)
        & not_equal(A,D)
        & not_equal(A,B)
        & not_equal(A,A_1)
        & not_equal(C,B)
        & not_equal(D,B)
        & not_equal(B,B_1)
        & not_equal(A_1,C_1)
        & not_equal(A_1,D_1)
        & not_equal(B_1,C_1)
        & not_equal(B_1,D_1) )
     => ( times(signedRatio(C,A,C,B),signedRatio(D,B,D,A)) = times(signedRatio(C_1,A_1,C_1,B_1),signedRatio(D_1,B_1,D_1,A_1)) ) ) ).
