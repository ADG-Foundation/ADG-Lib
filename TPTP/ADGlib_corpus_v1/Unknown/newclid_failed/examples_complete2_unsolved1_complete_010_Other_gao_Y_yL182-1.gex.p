%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved1_complete_010_Other_gao_Y_yL182-1.gex (original name: examples/complete2/unsolved1/complete_010_Other_gao_Y_yL182-1.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other_gao_Y_yL182-1 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $C$ are collinear; $AE = CF$; $AF = CE$; $AB \parallel CD$;
%            $AD \parallel BC$. Non-degeneracy: $A$, $C$, $D$ are not collinear, $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, \ldots (31 in all). Then $BF \parallel DE$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved1/complete_010_Other_gao_Y_yL182-1.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   36 (   5 main;   31 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, parallel, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a c d = triangle a c d; b = on_pline b c d a, on_pline b a d c; e = on_line e
%            a c; f = shift f c a e ? para d e f b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_unsolved1_complete_010_other_gao_y_yl182_1_gex,conjecture,
    ! [E,A,C,F,B,D] :
      ( ( collinear(E,A,C)
        & congruent(A,E,C,F)
        & congruent(A,F,C,E)
        & parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & not_collinear(A,C,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(D,E,F)
        & not_equal(A,C)
        & (not_equal(A,D))
        & (not_equal(C,D))
        & (not_equal(C,E))
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( parallel(B,F,D,E) ) ) ).
