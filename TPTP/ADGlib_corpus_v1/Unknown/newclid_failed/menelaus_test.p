%------------------------------------------------------------------------------
% File     : menelaus_test (original name: menelaus_test, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Menelaus test
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $E$, $A$, $C$ are collinear; $D$, $B$, $C$ are
%            collinear; $F$, $D$, $E$ are collinear; $\frac{AF}{BF} = \frac{1}{2}$;
%            $\frac{BD}{CD} = \frac{1}{2}$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are
%            not collinear, $A$, $B$, $E$ are not collinear, \ldots (31 in all). Then
%            $\frac{AE}{CE} = \frac{1}{4}$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry menelaus_test
%
% Status   : Unknown
% Syntax   : Number of points        :    6
%            Number of premises      :   37 (   6 main;   31 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, ratio = ..., not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b c = triangle a b c; f = on_line f a b, rconst2 f a b 1/2; d = on_line d b
%            c, rconst2 d b c 1/2; e = on_line e d f, on_line e c a ? rconst c e a e 4/1
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(menelaus_test,conjecture,
    ! [F,A,B,E,C,D] :
      ( ( collinear(F,A,B)
        & collinear(E,A,C)
        & collinear(D,B,C)
        & collinear(F,D,E)
        & ratio(length(A,F),length(B,F)) = r_1_2
        & ratio(length(B,D),length(C,D)) = r_1_2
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
        & (not_equal(D,F))
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(E,F) )
     => ( ratio(length(A,E),length(C,E)) = r_1_4 ) ) ).
