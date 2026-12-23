%------------------------------------------------------------------------------
% File     : gclc_thm_0700_Brahmagupta (original name: thm_0700_Brahmagupta.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Brahmagupta's Theorem
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_area_method.ax, ADGlib_constants.ax).
% English  : Assume that $XO \perp BT$; $X$, $B$, $T$ are collinear; $D$, $B$, $X$ are collinear;
%            $\frac{BD}{BX} = \frac{2}{1}$; $OA = OB$; $AT \perp BT$; $YO \parallel BT$; $YT \perp BT$; $C$,
%            $A$, $Y$ are collinear; $\frac{AC}{AY} = \frac{2}{1}$; $PT \perp BC$; $P$, $A$, $D$ are
%            collinear; $QT \perp BC$; $Q$, $B$, $C$ are collinear. Non-degeneracy: $B$, $T$, $O$ are not
%            collinear, $B$, $T$, $A$ are not collinear, $B$, $T$, $Y$ are not collinear, \ldots (154 in
%            all). Order and orientation: $X$ lies strictly between $B$ and $D$; $Y$ lies strictly between
%            $A$ and $C$. Then $P$ is the midpoint of $AD$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0700_Brahmagupta.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  170 (  14 main;  154 non-degeneracy;    2 order/orientation)
%            Predicates used         : perpendicular, collinear, ratio = ..., congruent, parallel,
%                                      not_collinear, not_equal, midpoint, between
%
% Comments : Source: GCLC.
%          : GCLC constructions: point B 20 40; point T 43 40; point O 55 60; circle k O B; line bd B T;
%            perp ac T bd; perp ob O bd; intersec X ob bd; towards D B X 2; intersec2 A C1 k ac; perp oa O ac;
%            intersec Y oa ac; towards C A Y 2; line ad A D; line bc B C; perp tp T bc; intersec P tp ad;
%            intersec Q tp bc
%          : Translated automatically.
%          : Added: 2026-11-14 newly translated: extended (foot on / line perpendicular to a bisector, an
%            unused point coinciding with another one dropped, and the goal forms: cot = 0, products of signed
%            ratios, a constant times products of segments (squared distances), tangent addition as full
%            angles).
%          : Fixed: 2026-12-21 added between(B,X,D), between(A,Y,C): the quadrilateral ABCD is convex: its
%            diagonals meet between the vertices; without them the conjecture is false (numerical
%            counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0700_brahmagupta,conjecture,
    ! [X,O,B,T,D,A,Y,C,P,Q] :
      ( ( perpendicular(X,O,B,T)
        & collinear(X,B,T)
        & collinear(D,B,X)
        & ratio(length(B,D),length(B,X)) = r_2_1
        & congruent(O,A,O,B)
        & perpendicular(A,T,B,T)
        & parallel(Y,O,B,T)
        & perpendicular(Y,T,B,T)
        & collinear(C,A,Y)
        & ratio(length(A,C),length(A,Y)) = r_2_1
        & perpendicular(P,T,B,C)
        & collinear(P,A,D)
        & perpendicular(Q,T,B,C)
        & collinear(Q,B,C)
        & not_collinear(B,T,O)
        & not_collinear(B,T,A)
        & not_collinear(B,T,Y)
        & not_collinear(B,T,C)
        & not_collinear(B,T,P)
        & not_collinear(B,T,Q)
        & not_collinear(B,O,X)
        & not_collinear(B,O,D)
        & not_collinear(B,O,A)
        & not_collinear(B,O,Y)
        & not_collinear(B,O,C)
        & not_collinear(B,O,P)
        & not_collinear(B,O,Q)
        & not_collinear(B,X,A)
        & not_collinear(B,X,Y)
        & not_collinear(B,X,C)
        & not_collinear(B,X,P)
        & not_collinear(B,X,Q)
        & not_collinear(B,D,A)
        & not_collinear(B,D,Y)
        & not_collinear(B,D,C)
        & not_collinear(B,D,P)
        & not_collinear(B,D,Q)
        & not_collinear(B,A,Y)
        & not_collinear(B,A,C)
        & not_collinear(B,A,P)
        & not_collinear(B,A,Q)
        & not_collinear(B,Y,C)
        & not_collinear(B,Y,P)
        & not_collinear(B,Y,Q)
        & not_collinear(B,C,P)
        & not_collinear(B,P,Q)
        & not_collinear(T,O,X)
        & not_collinear(T,O,D)
        & not_collinear(T,O,A)
        & not_collinear(T,O,Y)
        & not_collinear(T,O,C)
        & not_collinear(T,O,P)
        & not_collinear(T,O,Q)
        & not_collinear(T,X,A)
        & not_collinear(T,X,Y)
        & not_collinear(T,X,C)
        & not_collinear(T,X,P)
        & not_collinear(T,X,Q)
        & not_collinear(T,D,A)
        & not_collinear(T,D,Y)
        & not_collinear(T,D,C)
        & not_collinear(T,D,P)
        & not_collinear(T,D,Q)
        & not_collinear(T,A,P)
        & not_collinear(T,A,Q)
        & not_collinear(T,Y,P)
        & not_collinear(T,Y,Q)
        & not_collinear(T,C,P)
        & not_collinear(T,C,Q)
        & not_collinear(O,X,D)
        & not_collinear(O,X,A)
        & not_collinear(O,X,Y)
        & not_collinear(O,X,C)
        & not_collinear(O,X,P)
        & not_collinear(O,X,Q)
        & not_collinear(O,D,A)
        & not_collinear(O,D,Y)
        & not_collinear(O,D,C)
        & not_collinear(O,D,P)
        & not_collinear(O,D,Q)
        & not_collinear(O,A,Y)
        & not_collinear(O,A,C)
        & not_collinear(O,A,P)
        & not_collinear(O,A,Q)
        & not_collinear(O,Y,C)
        & not_collinear(O,Y,P)
        & not_collinear(O,Y,Q)
        & not_collinear(O,C,P)
        & not_collinear(O,C,Q)
        & not_collinear(O,P,Q)
        & not_collinear(X,D,A)
        & not_collinear(X,D,Y)
        & not_collinear(X,D,C)
        & not_collinear(X,D,P)
        & not_collinear(X,D,Q)
        & not_collinear(X,A,Y)
        & not_collinear(X,A,C)
        & not_collinear(X,A,P)
        & not_collinear(X,A,Q)
        & not_collinear(X,Y,C)
        & not_collinear(X,Y,P)
        & not_collinear(X,Y,Q)
        & not_collinear(X,C,P)
        & not_collinear(X,C,Q)
        & not_collinear(X,P,Q)
        & not_collinear(D,A,Y)
        & not_collinear(D,A,C)
        & not_collinear(D,A,Q)
        & not_collinear(D,Y,C)
        & not_collinear(D,Y,P)
        & not_collinear(D,Y,Q)
        & not_collinear(D,C,P)
        & not_collinear(D,C,Q)
        & not_collinear(D,P,Q)
        & not_collinear(A,Y,P)
        & not_collinear(A,Y,Q)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,P,Q)
        & not_collinear(Y,C,P)
        & not_collinear(Y,C,Q)
        & not_collinear(Y,P,Q)
        & not_collinear(C,P,Q)
        & not_equal(B,T)
        & not_equal(B,X)
        & not_equal(A,Y)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(B,D)
        & not_equal(B,A)
        & not_equal(B,Y)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(T,O)
        & not_equal(T,X)
        & not_equal(T,D)
        & not_equal(T,A)
        & not_equal(T,Y)
        & not_equal(T,C)
        & not_equal(T,P)
        & not_equal(T,Q)
        & not_equal(O,X)
        & not_equal(O,D)
        & not_equal(O,A)
        & not_equal(O,Y)
        & not_equal(O,C)
        & not_equal(O,P)
        & not_equal(O,Q)
        & not_equal(X,D)
        & not_equal(X,A)
        & not_equal(X,Y)
        & not_equal(X,C)
        & not_equal(X,P)
        & not_equal(X,Q)
        & not_equal(D,Y)
        & not_equal(D,C)
        & not_equal(D,P)
        & not_equal(D,Q)
        & not_equal(A,C)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(Y,C)
        & not_equal(Y,P)
        & not_equal(Y,Q)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(P,Q)
        & between(B,X,D)
        & between(A,Y,C) )
     => ( midpoint(P,A,D) ) ) ).
