%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved2_complete_010_Other_Auxiliary_ye_aux_ll43.gex (original name: examples/complete2/unsolved2/complete_010_Other_Auxiliary_ye_aux_ll43.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other_Auxiliary_ye_aux_ll43 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $E$, $B$, $D$ are collinear; $F$, $C$, $E$ are
%            collinear; $AC = BC$; $D$ is the midpoint of $AC$; $AC \perp BC$; $BD \perp CE$. Non-degeneracy:
%            $B$, $C$, $D$ are not collinear, $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not
%            collinear, \ldots (31 in all). Then $\angle[AD,DF] = \angle[BD,CD]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved2/complete_010_Other_Auxiliary_ye_aux_ll43.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   38 (   7 main;   31 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, perpendicular, not_collinear, not_equal,
%                                      fullAngle = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_dia c a b, on_bline c a b; d = midpoint d a c; e =
%            foot e c b d; f = on_line f c e, on_line f a b ? eqangle d c d b d f d a
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_unsolved2_complete_010_other_auxiliary_ye_aux_ll43_gex,conjecture,
    ! [F,A,B,E,D,C] :
      ( ( collinear(F,A,B)
        & collinear(E,B,D)
        & collinear(F,C,E)
        & congruent(A,C,B,C)
        & midpoint(D,A,C)
        & perpendicular(A,C,B,C)
        & perpendicular(B,D,C,E)
        & not_collinear(B,C,D)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(D,E,F)
        & not_equal(A,B)
        & not_equal(B,D)
        & not_equal(C,E)
        & (not_equal(A,C))
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( fullAngle(A,D,D,F) = fullAngle(B,D,C,D) ) ) ).
