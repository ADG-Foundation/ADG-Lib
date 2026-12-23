%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved2_complete_014_7_Book_00EE_08_E061-65.gex (original name: examples/complete2/unsolved2/complete_014_7_Book_00EE_08_E061-65.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_08_E061-65 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[CD,CE] = 165^\circ$; $\angle[CD,DE] = 15^\circ$; $AB = BC$; $AC = BD$;
%            $AD = CD$; $AE = AF$; $BC = CD$; $CE = CF$; $AB \parallel CD$; $AD \parallel BC$; $AB \perp BC$;
%            $AC \perp BD$; $AC \perp EF$; $AD \perp CD$. Non-degeneracy: $A$, $C$, $E$ are not collinear,
%            $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear, \ldots (35 in all). Order and
%            orientation: $ACF$ and $BDE$ have the same orientation; \ldots (7 in all). Then
%            \texttt{congruentTrianglesDirectly(A,B,E,B,E,A)}.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved2/complete_014_7_Book_00EE_08_E061-65.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   56 (  14 main;   35 non-degeneracy;    7 order/orientation)
%            Predicates used         : fullAngle = ..., congruent, parallel, perpendicular,
%                                      sameOrientation, not_collinear, not_equal,
%                                      congruentTrianglesDirectly
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c d = isquare a b c d; e = s_angle c d e 15o, s_angle d c e -15o; f =
%            reflect f e a c ? contri e a b a b e
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 included d15_plus_d15 from ADGlib_unused_euclidean_2D.ax: they relate deg_15
%            to deg_30; without them the constants are independent, and the conjecture is not provable (it is
%            false in a model of the four included files).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').
include('Axioms/ADGlib_unused_euclidean_2D.ax',[d15_plus_d15]).

fof(examples_complete2_unsolved2_complete_014_7_book_00ee_08_e061_65_gex,conjecture,
    ! [C,D,E,A,B,F] :
      ( ( fullAngle(C,D,C,E) = deg_165
        & fullAngle(C,D,D,E) = deg_15
        & congruent(A,B,B,C)
        & congruent(A,C,B,D)
        & congruent(A,D,C,D)
        & congruent(A,E,A,F)
        & congruent(B,C,C,D)
        & congruent(C,E,C,F)
        & parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & perpendicular(A,B,B,C)
        & perpendicular(A,C,B,D)
        & perpendicular(A,C,E,F)
        & perpendicular(A,D,C,D)
        & sameOrientation(A,C,F,B,D,E)
        & sameOrientation(A,B,D,B,C,D)
        & sameOrientation(C,E,F,C,E,F)
        & sameOrientation(A,B,E,A,F,D)
        & sameOrientation(A,E,F,A,E,F)
        & sameOrientation(B,C,F,B,F,E)
        & sameOrientation(A,B,E,A,B,E)
        & not_collinear(A,C,E)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,C,D)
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
        & (not_equal(A,C))
        & (not_equal(C,D))
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( congruentTrianglesDirectly(A,B,E,B,E,A) ) ) ).
