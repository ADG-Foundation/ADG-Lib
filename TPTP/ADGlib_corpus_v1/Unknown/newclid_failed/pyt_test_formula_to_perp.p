%------------------------------------------------------------------------------
% File     : pyt_test_formula_to_perp (original name: pyt_test_formula_to_perp, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Pyt test formula to perp
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = 4$; $AC = 5$; $BC = 3$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $A \neq B$, $A \neq C$, \ldots (4 in all). Then $AB \perp BC$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry pyt_test_formula_to_perp
%
% Status   : Unknown
% Syntax   : Number of points        :    3
%            Number of premises      :    7 (   3 main;    4 non-degeneracy;    0 order/orientation)
%            Predicates used         : length = ..., not_collinear, not_equal, perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a = free a; b = lconst b a 4; c = lconst c a 5, lconst c b 3 ? perp a b b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(pyt_test_formula_to_perp,conjecture,
    ! [A,B,C] :
      ( ( length(A,B) = l_4_1
        & length(A,C) = l_5_1
        & length(B,C) = l_3_1
        & not_collinear(A,B,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( perpendicular(A,B,B,C) ) ) ).
