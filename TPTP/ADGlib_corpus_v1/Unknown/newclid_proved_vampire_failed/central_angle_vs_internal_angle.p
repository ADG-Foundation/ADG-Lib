%------------------------------------------------------------------------------
% File     : central_angle_vs_internal_angle (original name: central_angle_vs_internal_angle, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Central angle vs internal angle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $BO = AO$; $CO = AO$; $\angle[AO,OX] = \angle[OX,BO]$. Non-degeneracy: $A$, $B$, $O$
%            are not collinear, $A$, $B$, $C$ are not collinear, $A$, $B$, $X$ are not collinear, \ldots (20
%            in all). Order and orientation: $ACO$ and $ACO$ have the same orientation; \ldots (3 in all).
%            Then $\angle[AC,BC] = \angle[AO,OX]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry central_angle_vs_internal_angle
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   26 (   3 main;   20 non-degeneracy;    3 order/orientation)
%            Predicates used         : congruent, fullAngle = ..., sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a o = segment a o; b = eqdistance b o a o; c = eqdistance c o a o; x =
%            angle_bisector x a o b ? eqangle o a o x c a c b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(B,O,X,O,A,X): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(central_angle_vs_internal_angle,conjecture,
    ! [B,O,A,C,X] :
      ( ( congruent(B,O,A,O)
        & congruent(C,O,A,O)
        & fullAngle(A,O,O,X) = fullAngle(O,X,B,O)
        & sameOrientation(A,C,O,A,C,O)
        & sameOrientation(B,C,O,B,C,O)
        & not_collinear(A,B,O)
        & not_collinear(A,B,C)
        & not_collinear(A,B,X)
        & not_collinear(A,C,O)
        & not_collinear(A,C,X)
        & not_collinear(A,O,X)
        & not_collinear(B,C,O)
        & not_collinear(B,C,X)
        & not_collinear(B,O,X)
        & not_collinear(C,O,X)
        & not_equal(A,O)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,X)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(B,X)
        & not_equal(C,O)
        & not_equal(C,X)
        & not_equal(O,X)
        & sameOrientation(B,O,X,O,A,X) )
     => ( fullAngle(A,C,B,C) = fullAngle(A,O,O,X) ) ) ).
