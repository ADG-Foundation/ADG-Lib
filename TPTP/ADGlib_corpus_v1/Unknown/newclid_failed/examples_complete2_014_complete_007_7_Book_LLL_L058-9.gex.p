%------------------------------------------------------------------------------
% File     : examples_complete2_014_complete_007_7_Book_LLL_L058-9.gex (original name: examples/complete2/014/complete_007_7_Book_LLL_L058-9.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_LLL_L058-9 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $C$, $D$ are collinear; $AC = BC$; $AB \perp AE$; $AB \perp BD$. Non-degeneracy:
%            $AB$ is not perpendicular to $CD$, $A$, $C$, $D$ are not collinear, $A$, $B$, $C$ are not
%            collinear, \ldots (20 in all). Then $CD = CE$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/014/complete_007_7_Book_LLL_L058-9.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   24 (   4 main;   20 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, not_perpendicular, perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_bline c a b; d = on_tline d b a b; e =
%            intersection_lt e c d a a b ? cong e c c d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_014_complete_007_7_book_lll_l058_9_gex,conjecture,
    ! [E,C,D,A,B] :
      ( ( collinear(E,C,D)
        & congruent(A,C,B,C)
        & not_perpendicular(A,B,C,D)
        & perpendicular(A,B,A,E)
        & perpendicular(A,B,B,D)
        & not_collinear(A,C,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,E)
        & not_collinear(A,D,E)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,D,E)
        & not_equal(C,D)
        & (not_equal(A,B))
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( congruent(C,D,C,E) ) ) ).
