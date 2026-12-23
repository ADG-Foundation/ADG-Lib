%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved2_complete_011_7_Book_00EE_04_E051-9.gex (original name: examples/complete2/unsolved2/complete_011_7_Book_00EE_04_E051-9.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_04_E051-9 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AC] = 30^\circ$; $E$, $A$, $B$ are collinear; $D$, $B$, $C$ are collinear;
%            $BC = CD$; $AB \perp DE$. Non-degeneracy: $A$, $B$, $D$ are not collinear, $A$, $B$, $C$ are not
%            collinear, $A$, $C$, $D$ are not collinear, \ldots (18 in all). Then $AC = DE$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved2/complete_011_7_Book_00EE_04_E051-9.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    5
%            Number of premises      :   23 (   5 main;   18 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, congruent, perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = s_angle b a c 30o; d = mirror d b c; e = foot e d a b ?
%            cong d e a c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(examples_complete2_unsolved2_complete_011_7_book_00ee_04_e051_9_gex,conjecture,
    ! [A,B,C,E,D] :
      ( ( fullAngle(A,B,A,C) = deg_30
        & collinear(E,A,B)
        & collinear(D,B,C)
        & congruent(B,C,C,D)
        & perpendicular(A,B,D,E)
        & not_collinear(A,B,D)
        & not_collinear(A,B,C)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,D,E)
        & not_collinear(B,C,E)
        & not_collinear(B,D,E)
        & not_collinear(C,D,E)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( congruent(A,C,D,E) ) ) ).
