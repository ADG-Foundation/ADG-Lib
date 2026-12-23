%------------------------------------------------------------------------------
% File     : menelaus_crossed_cong_test (original name: menelaus_crossed_cong_test, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Menelaus crossed cong test
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $E$, $A$, $C$ are collinear; $D$, $B$, $C$ are
%            collinear; $F$, $D$, $E$ are collinear; $CD = CE$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots (31 in all).
%            Then $\frac{AE}{AF} = \frac{BD}{BF}$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry menelaus_crossed_cong_test
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   36 (   5 main;   31 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, not_collinear, not_equal, ratio = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b c = triangle a b c; d = on_line d b c; e = on_line e c a, eqdistance e c d
%            c; f = on_line f a b, on_line f d e ? eqratio b d e a f b a f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(menelaus_crossed_cong_test,conjecture,
    ! [F,A,B,E,C,D] :
      ( ( collinear(F,A,B)
        & collinear(E,A,C)
        & collinear(D,B,C)
        & collinear(F,D,E)
        & congruent(C,D,C,E)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,E,F)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,E,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(D,E)
        & (not_equal(C,D))
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( ratio(length(A,E),length(A,F)) = ratio(length(B,D),length(B,F)) ) ) ).
