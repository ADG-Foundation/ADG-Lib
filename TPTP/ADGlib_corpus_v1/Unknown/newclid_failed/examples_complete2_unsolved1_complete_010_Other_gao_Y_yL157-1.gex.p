%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved1_complete_010_Other_gao_Y_yL157-1.gex (original name: examples/complete2/unsolved1/complete_010_Other_gao_Y_yL157-1.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other_gao_Y_yL157-1 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,BC] = \angle[BC,BD]$; $E$ is the midpoint of $AD$; $AC \perp BC$.
%            Non-degeneracy: $A$, $B$, $D$ are not collinear, $A$, $B$, $C$ are not collinear, $A$, $B$, $E$
%            are not collinear, \ldots (19 in all). Then $CE \parallel BD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved1/complete_010_Other_gao_Y_yL157-1.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   22 (   3 main;   19 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., midpoint, perpendicular, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b d = triangle a b d; e = midpoint e d a; c = angle_bisector c a b d, on_dia
%            c a b ? para c e b d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_unsolved1_complete_010_other_gao_y_yl157_1_gex,conjecture,
    ! [A,B,C,D,E] :
      ( ( fullAngle(A,B,B,C) = fullAngle(B,C,B,D)
        & midpoint(E,A,D)
        & perpendicular(A,C,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,D,E)
        & not_collinear(C,D,E)
        & (not_equal(A,B))
        & (not_equal(A,D))
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( parallel(C,E,B,D) ) ) ).
