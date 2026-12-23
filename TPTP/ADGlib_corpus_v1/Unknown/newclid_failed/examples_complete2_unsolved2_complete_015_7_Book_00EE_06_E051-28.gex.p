%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved2_complete_015_7_Book_00EE_06_E051-28.gex (original name: examples/complete2/unsolved2/complete_015_7_Book_00EE_06_E051-28.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_06_E051-28 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $G$, $A$, $B$ are collinear; $G$, $D$, $E$ are collinear; $BC = CD$; $BC = CE$;
%            $\angle[AB,AD] = \angle[AE,EG]$; $AB \perp BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots (33 in all). Then
%            $BG = AG$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved2/complete_015_7_Book_00EE_06_E051-28.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   39 (   6 main;   33 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: b c = segment b c; a = on_tline a b b c; d = on_circle d c b; e g = e5128 e g
%            a b c d ? cong a g g b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_unsolved2_complete_015_7_book_00ee_06_e051_28_gex,conjecture,
    ! [G,A,B,D,E,C] :
      ( ( collinear(G,A,B)
        & collinear(G,D,E)
        & congruent(B,C,C,D)
        & congruent(B,C,C,E)
        & fullAngle(A,B,A,D) = fullAngle(A,E,E,G)
        & perpendicular(A,B,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,G)
        & not_collinear(A,E,G)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,G)
        & not_collinear(B,E,G)
        & not_collinear(C,D,E)
        & not_collinear(C,D,G)
        & not_collinear(C,E,G)
        & not_equal(A,B)
        & not_equal(D,E)
        & (not_equal(B,C))
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,G)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,G)
        & not_equal(D,G)
        & not_equal(E,G) )
     => ( congruent(B,G,A,G) ) ) ).
