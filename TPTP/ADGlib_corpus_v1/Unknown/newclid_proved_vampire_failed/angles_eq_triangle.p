%------------------------------------------------------------------------------
% File     : angles_eq_triangle (original name: angles_eq_triangle, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Angles eq triangle
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = BC$; $AC = BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $B \neq C$,
%            $A \neq B$, \ldots (4 in all). Then $\angle[AB,AC] = \angle[BC,BA]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry angles_eq_triangle
%
% Status   : Unknown
% Syntax   : Number of points        :    3
%            Number of premises      :    6 (   2 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: b c = segment b c; a = eq_triangle a b c ? aconst a b a c 1pi/3
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-02 translation artefact $TRUE removed (a premise atom and a variable TRUE).
%          : Fixed: 2026-12-21 goal changed (before: fullAngle(A,B,A,C) = deg_60): the value 60 degrees
%            depends on the orientation of the triangle, which the premises cannot fix (it is 120 degrees for
%            the other one); the goal states the equality of two angles instead.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(angles_eq_triangle,conjecture,
    ! [A,B,C] :
      ( ( congruent(A,B,B,C)
        & congruent(A,C,B,C)
        & not_collinear(A,B,C)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(A,C) )
     => ( fullAngle(A,B,A,C) = fullAngle(B,C,B,A) ) ) ).
