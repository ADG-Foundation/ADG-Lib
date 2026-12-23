%------------------------------------------------------------------------------
% File     : examples_complete2_001_complete_016_ex-gao_gao_L_L025-5.gex (original name: examples/complete2/001/complete_016_ex-gao_gao_L_L025-5.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao_gao_L_L025-5 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $C$ are collinear; $F$, $A$, $E$ are collinear; $E$, $B$, $C$ are
%            collinear; $F$, $B$, $D$ are collinear; $AC = BC$; $CD = CE$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots (31 in
%            all). Order and orientation: $CDE$ and $CDE$ have the same orientation; \ldots (3 in all). Then
%            $\angle[AC,CF] = \angle[CF,BC]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/001/complete_016_ex-gao_gao_L_L025-5.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   40 (   6 main;   31 non-degeneracy;    3 order/orientation)
%            Predicates used         : collinear, congruent, sameOrientation, not_collinear, not_equal, fullAngle
%                                      = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_bline c a b; d = on_line d a c; e = on_circle e c d,
%            on_line e b c; f = on_line f b d, on_line f a e ? eqangle a c c f f c c b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(D,A,B,A,B,E): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_001_complete_016_ex_gao_gao_l_l025_5_gex,conjecture,
    ! [D,A,C,F,E,B] :
      ( ( collinear(D,A,C)
        & collinear(F,A,E)
        & collinear(E,B,C)
        & collinear(F,B,D)
        & congruent(A,C,B,C)
        & congruent(C,D,C,E)
        & sameOrientation(C,D,E,C,D,E)
        & sameOrientation(A,C,F,B,F,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_collinear(D,E,F)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & (not_equal(A,B))
        & (not_equal(C,D))
        & not_equal(A,D)
        & not_equal(A,F)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F)
        & sameOrientation(D,A,B,A,B,E) )
     => ( fullAngle(A,C,C,F) = fullAngle(C,F,B,C) ) ) ).
