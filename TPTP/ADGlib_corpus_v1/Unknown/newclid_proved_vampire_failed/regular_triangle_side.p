%------------------------------------------------------------------------------
% File     : regular_triangle_side (original name: regular_triangle_side, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Regular triangle side
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,BC] = 60^\circ$; $AB = BC$; $H$ is the foot of the perpendicular from $A$
%            to $BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A \neq B$, $A \neq C$, \ldots (4 in
%            all). Order and orientation: $ABC$ and $ABC$ have the same orientation; \ldots (2 in all). Then
%            $AC = AB$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry regular_triangle_side
%
% Status   : Unknown
% Syntax   : Number of points        :    4
%            Number of premises      :    9 (   3 main;    4 non-degeneracy;    2 order/orientation)
%            Predicates used         : fullAngle = ..., congruent, sameOrientation, not_collinear, not_equal,
%                                      foot, between
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b = segment a b; c = s_angle a b c 60o, eqdistance c b a b ? cong a c a b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added foot(H,A,B,C), between(B,H,C): an angle of 60 degrees between lines is
%            also satisfied by an angle ABC of 120 degrees; the foot H of the altitude on the segment BC
%            excludes it; without them the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(regular_triangle_side,conjecture,
    ! [A,B,C,H] :
      ( ( fullAngle(A,B,B,C) = deg_60
        & congruent(A,B,B,C)
        & sameOrientation(A,B,C,A,B,C)
        & not_collinear(A,B,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & foot(H,A,B,C)
        & between(B,H,C) )
     => ( congruent(A,C,A,B) ) ) ).
