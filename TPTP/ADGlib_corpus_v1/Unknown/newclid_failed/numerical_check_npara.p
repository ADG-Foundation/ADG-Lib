%------------------------------------------------------------------------------
% File     : numerical_check_npara (original name: numerical_check_npara, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Numerical check npara
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, $A$, $C$, $D$
%            are not collinear, \ldots (10 in all). Then $AB \nparallel CD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry numerical_check_npara
%
% Status   : Unknown
% Syntax   : Number of points        :    4
%            Number of premises      :   10 (   0 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : not_collinear, not_equal, not_parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b = segment a b; c d = segment c d ? npara a b c d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').


% Read off Newclid's numerical diagram: non-collinear triples.

fof(numerical_check_npara,conjecture,
    ! [A,B,C,D] :
      ( ( not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,C,D)
        & not_collinear(B,C,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,D) )
     => ( not_parallel(A,B,C,D) ) ) ).
