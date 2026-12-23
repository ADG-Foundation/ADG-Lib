%------------------------------------------------------------------------------
% File     : examples_complete2_008_complete_015_7_Book_00EE_06_E051-31.gex (original name: examples/complete2/008/complete_015_7_Book_00EE_06_E051-31.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_06_E051-31 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = AE$; $AB = BE$; $AB = CD$; $AD = BC$; $BC = CF$; $BF = BC$; $AB \parallel CD$;
%            $AD \parallel BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not
%            collinear, $A$, $B$, $E$ are not collinear, \ldots (35 in all). Order and orientation: $ABF$ and
%            $BCE$ have the same orientation; \ldots (4 in all). Then $DE = DF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/008/complete_015_7_Book_00EE_06_E051-31.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   47 (   8 main;   35 non-degeneracy;    4 order/orientation)
%            Predicates used         : congruent, parallel, sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = parallelogram d a b c; e = eq_triangle e a b; f =
%            eq_triangle f b c ? cong d e d f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,B,E,B,C,F): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_008_complete_015_7_book_00ee_06_e051_31_gex,conjecture,
    ! [A,B,E,C,D,F] :
      ( ( congruent(A,B,A,E)
        & congruent(A,B,B,E)
        & congruent(A,B,C,D)
        & congruent(A,D,B,C)
        & congruent(B,C,C,F)
        & congruent(B,F,B,C)
        & parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & sameOrientation(A,B,F,B,C,E)
        & sameOrientation(A,D,F,C,F,E)
        & sameOrientation(A,E,F,C,D,E)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_collinear(D,E,F)
        & (not_equal(A,B))
        & (not_equal(B,C))
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F)
        & sameOrientation(A,B,E,B,C,F) )
     => ( congruent(D,E,D,F) ) ) ).
