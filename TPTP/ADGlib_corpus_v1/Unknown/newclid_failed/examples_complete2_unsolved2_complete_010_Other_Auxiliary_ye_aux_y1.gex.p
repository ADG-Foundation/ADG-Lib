%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved2_complete_010_Other_Auxiliary_ye_aux_y1.gex (original name: examples/complete2/unsolved2/complete_010_Other_Auxiliary_ye_aux_y1.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other_Auxiliary_ye_aux_y1 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AE] = \angle[AE,AC]$; $\angle[AB,BD] = \angle[BD,BC]$; $AE \perp CE$;
%            $BD \perp CD$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear,
%            $A$, $B$, $E$ are not collinear, \ldots (20 in all). Then $DE \parallel AB$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved2/complete_010_Other_Auxiliary_ye_aux_y1.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   24 (   4 main;   20 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., perpendicular, not_collinear, not_equal, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = angle_bisector d a b c, on_dia d b c; e =
%            angle_bisector e b a c, on_dia e a c ? para d e a b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_unsolved2_complete_010_other_auxiliary_ye_aux_y1_gex,conjecture,
    ! [A,B,E,C,D] :
      ( ( fullAngle(A,B,A,E) = fullAngle(A,E,A,C)
        & fullAngle(A,B,B,D) = fullAngle(B,D,B,C)
        & perpendicular(A,E,C,E)
        & perpendicular(B,D,C,D)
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
        & (not_equal(A,C))
        & (not_equal(B,C))
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( parallel(D,E,A,B) ) ) ).
