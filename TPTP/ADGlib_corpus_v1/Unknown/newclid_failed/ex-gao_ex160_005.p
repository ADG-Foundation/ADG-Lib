%------------------------------------------------------------------------------
% File     : ex-gao_ex160_005 (original name: ex-gao/ex160/005.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/005
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $D$, $B$ are collinear; $\angle[AB,AD] = \angle[AD,AC]$; $B$, $E$, $A$ are
%            collinear; $C$, $F$, $A$ are collinear; $BE = CF$; $G$ is the midpoint of $FE$; $H$ is the
%            midpoint of $CB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $D$ are not
%            collinear, $A$, $B$, $F$ are not collinear, \ldots (77 in all). Order and orientation: $CDE$ and
%            $DBF$ have the same orientation. Then $GH \parallel AD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/005.gex
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   85 (   7 main;   77 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., congruent, midpoint, not_collinear,
%                                      not_equal, parallel, sameOrientation
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; ON_LINE D B C; LINE A D;
%            EQANGLE B A D D A C; ON_LINE E A B; ON_LINE F A C; EQDISTANCE B E C F; LINE E F; MIDPOINT G F E;
%            MIDPOINT H C B; LINE G H
%          : JGEX goal: SHOW: PARALLEL G H A D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Fixed: 2026-12-21 added sameOrientation(C,D,E,D,B,F): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(ex_gao_ex160_005,conjecture,
    ! [C,D,B,A,E,F,G,H] :
      ( ( collinear(C,D,B)
        & fullAngle(A,B,A,D) = fullAngle(A,D,A,C)
        & collinear(B,E,A)
        & collinear(C,F,A)
        & congruent(B,E,C,F)
        & midpoint(G,F,E)
        & midpoint(H,C,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,B,H)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,G)
        & not_collinear(A,C,H)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,D,H)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,H)
        & not_collinear(A,F,G)
        & not_collinear(A,F,H)
        & not_collinear(A,G,H)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,H)
        & not_collinear(B,F,G)
        & not_collinear(B,F,H)
        & not_collinear(B,G,H)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,E,H)
        & not_collinear(C,F,G)
        & not_collinear(C,F,H)
        & not_collinear(C,G,H)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,H)
        & not_collinear(D,F,G)
        & not_collinear(D,F,H)
        & not_collinear(D,G,H)
        & not_collinear(E,F,H)
        & not_collinear(E,G,H)
        & not_collinear(F,G,H)
        & not_equal(D,B)
        & not_equal(E,A)
        & not_equal(F,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,H)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,H)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,H)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,H)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(G,H)
        & sameOrientation(C,D,E,D,B,F) )
     => ( parallel(G,H,A,D) ) ) ).
