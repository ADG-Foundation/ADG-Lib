%------------------------------------------------------------------------------
% File     : examples_complete2_010_complete_011_7_Book_00EE_04_E051-6.gex (original name: examples/complete2/010/complete_011_7_Book_00EE_04_E051-6.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_04_E051-6 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = AE$; $AB = BE$; $AC = AD$; $AC = CD$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots (20 in all).
%            Order and orientation: $ABC$ and $AED$ have the same orientation; \ldots (2 in all). Then
%            $DE = BC$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/010/complete_011_7_Book_00EE_04_E051-6.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   26 (   4 main;   20 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = eq_triangle d c a; e = eq_triangle e b a ? cong d
%            e c b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,B,E,A,C,D): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_010_complete_011_7_book_00ee_04_e051_6_gex,conjecture,
    ! [A,B,E,C,D] :
      ( ( congruent(A,B,A,E)
        & congruent(A,B,B,E)
        & congruent(A,C,A,D)
        & congruent(A,C,C,D)
        & sameOrientation(A,B,C,A,E,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,D,E)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,D,E)
        & not_collinear(C,D,E)
        & (not_equal(A,B))
        & (not_equal(A,C))
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E)
        & sameOrientation(A,B,E,A,C,D) )
     => ( congruent(D,E,B,C) ) ) ).
