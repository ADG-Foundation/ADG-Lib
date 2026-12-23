%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_e03a (original name: ex-gao/ex160/4/e03a.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/e03a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $CD \parallel CB$; $\frac{CD}{CB} = \frac{1}{3}$; $E$ is the midpoint of
%            $BC$; $B$, $F$, $A$ are collinear; $EF = EB$; $F$, $G$, $C$ are collinear; $D$, $G$, $A$ are
%            collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not collinear,
%            $A$, $B$, $E$ are not collinear, \ldots (49 in all). Order and orientation: $D$ lies strictly
%            between $C$ and $B$. Then $CG = GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/e03a.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   58 (   8 main;   49 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, parallel, ratio = ..., midpoint, collinear, not_collinear,
%                                      not_equal, between
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; ISO_TRIANGLE C A B; LRATIO D C B 1 2; MIDPOINT E B C;
%            CIRCLE E B; ON_LINE F A B; ON_CIRCLE F E B; LINE C F; LINE D A; ON_LINE G C F; ON_LINE G A D
%          : JGEX goal: SHOW: EQDISTANCE C G G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-12-21 added between(C,D,B): D is on the segment BC; without it the conjecture is
%            false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_4_e03a,conjecture,
    ! [C,A,B,D,E,F,G] :
      ( ( congruent(C,A,C,B)
        & parallel(C,D,C,B)
        & ratio(length(C,D),length(C,B)) = r_1_3
        & midpoint(E,B,C)
        & collinear(B,F,A)
        & congruent(E,F,E,B)
        & collinear(F,G,C)
        & collinear(D,G,A)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,G)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,F,G)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,F,G)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,F,G)
        & not_collinear(E,F,G)
        & not_equal(F,A)
        & not_equal(G,C)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(F,G)
        & between(C,D,B) )
     => ( congruent(C,G,G,F) ) ) ).
