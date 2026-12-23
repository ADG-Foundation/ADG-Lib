%------------------------------------------------------------------------------
% File     : 2005_p3 (original name: 2005_p3, usamo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : USAMO 2005, Problem 3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABP$; $O2$ is the circumcenter of $ACP$; $P$, $B$, $C$
%            are collinear; $B1O2 = AO2$; $C1O = AO$; $AC \parallel C1Q$; $B1Q \parallel AB$; $Q$, $B$, $C$
%            are collinear. Non-degeneracy: $A$, $B$, $P$ are not collinear, $A$, $B$, $Q$ are not collinear,
%            $A$, $C$, $P$ are not collinear, \ldots (115 in all). Order and orientation: $P$ lies strictly
%            between $B$ and $C$; $Q$ lies strictly between $B$ and $C$; \ldots (4 in all). Then $Q$, $B1$,
%            $C1$, $P$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/usamo.txt, entry 2005_p3
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  127 (   8 main;  115 non-degeneracy;    4 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, parallel, not_collinear, not_equal,
%                                      concyclic, between, oppositeSides
%
% Comments : Source: Newclid.
%          : Newclid dataset usamo.txt: Collection of problems from the USAMO that were used to build
%            different benchmarks for Newclid.
%          : Newclid statement: a b c = triangle a b c; p = on_line p b c; q = on_line p b c; o = circle o a p
%            b; c1 = on_circle c1 o a, on_pline c1 q c a; o2 = circle o2 a p c; b1 = on_circle b1 o2 a,
%            on_pline b1 q b a ? cyclic b1 c1 p q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added collinear(Q,B,C), between(B,P,C), between(B,Q,C),
%            oppositeSides(A,B,C1,C), oppositeSides(A,C,B1,B): P and Q are on the side BC (Newclid's
%            statement has the typo q = on_line p b c, which loses the premise on Q), and B1 and C1 are on
%            the intended sides; without them the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2005_p3,conjecture,
    ! [O,A,B,P,O2,C,B1,C1,Q] :
      ( ( (circumcenter(O,A,B,P))
        & (circumcenter(O2,A,C,P))
        & collinear(P,B,C)
        & congruent(B1,O2,A,O2)
        & congruent(C1,O,A,O)
        & parallel(A,C,C1,Q)
        & parallel(B1,Q,A,B)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,B,C)
        & not_collinear(A,B,O)
        & not_collinear(A,B,B1)
        & not_collinear(A,B,C1)
        & not_collinear(A,B,O2)
        & not_collinear(A,C,O)
        & not_collinear(A,C,B1)
        & not_collinear(A,C,C1)
        & not_collinear(A,C,O2)
        & not_collinear(A,O,P)
        & not_collinear(A,O,Q)
        & not_collinear(A,O,B1)
        & not_collinear(A,O,C1)
        & not_collinear(A,O,O2)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,B1)
        & not_collinear(A,P,C1)
        & not_collinear(A,P,O2)
        & not_collinear(A,Q,B1)
        & not_collinear(A,Q,C1)
        & not_collinear(A,Q,O2)
        & not_collinear(A,B1,O2)
        & not_collinear(A,C1,O2)
        & not_collinear(B,C,O)
        & not_collinear(B,C,B1)
        & not_collinear(B,C,C1)
        & not_collinear(B,C,O2)
        & not_collinear(B,O,P)
        & not_collinear(B,O,Q)
        & not_collinear(B,O,B1)
        & not_collinear(B,O,C1)
        & not_collinear(B,O,O2)
        & not_collinear(B,P,B1)
        & not_collinear(B,P,C1)
        & not_collinear(B,P,O2)
        & not_collinear(B,Q,B1)
        & not_collinear(B,Q,C1)
        & not_collinear(B,Q,O2)
        & not_collinear(B,B1,C1)
        & not_collinear(B,B1,O2)
        & not_collinear(B,C1,O2)
        & not_collinear(C,O,P)
        & not_collinear(C,O,Q)
        & not_collinear(C,O,B1)
        & not_collinear(C,O,C1)
        & not_collinear(C,O,O2)
        & not_collinear(C,P,B1)
        & not_collinear(C,P,C1)
        & not_collinear(C,P,O2)
        & not_collinear(C,Q,B1)
        & not_collinear(C,Q,C1)
        & not_collinear(C,Q,O2)
        & not_collinear(C,B1,C1)
        & not_collinear(C,B1,O2)
        & not_collinear(C,C1,O2)
        & not_collinear(O,P,Q)
        & not_collinear(O,P,B1)
        & not_collinear(O,P,C1)
        & not_collinear(O,P,O2)
        & not_collinear(O,Q,B1)
        & not_collinear(O,Q,C1)
        & not_collinear(O,Q,O2)
        & not_collinear(O,B1,C1)
        & not_collinear(O,B1,O2)
        & not_collinear(O,C1,O2)
        & not_collinear(P,Q,B1)
        & not_collinear(P,Q,C1)
        & not_collinear(P,Q,O2)
        & not_collinear(P,B1,C1)
        & not_collinear(P,B1,O2)
        & not_collinear(P,C1,O2)
        & not_collinear(Q,B1,C1)
        & not_collinear(Q,B1,O2)
        & not_collinear(Q,C1,O2)
        & not_collinear(B1,C1,O2)
        & not_equal(B,C)
        & (not_equal(A,B))
        & (not_equal(A,C))
        & (not_equal(A,O))
        & (not_equal(A,O2))
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,B1)
        & not_equal(A,C1)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,B1)
        & not_equal(B,C1)
        & not_equal(B,O2)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,B1)
        & not_equal(C,C1)
        & not_equal(C,O2)
        & not_equal(O,P)
        & not_equal(O,Q)
        & not_equal(O,B1)
        & not_equal(O,C1)
        & not_equal(O,O2)
        & not_equal(P,Q)
        & not_equal(P,B1)
        & not_equal(P,C1)
        & not_equal(P,O2)
        & not_equal(Q,B1)
        & not_equal(Q,C1)
        & not_equal(Q,O2)
        & not_equal(B1,C1)
        & not_equal(B1,O2)
        & not_equal(C1,O2)
        & collinear(Q,B,C)
        & between(B,P,C)
        & between(B,Q,C)
        & oppositeSides(A,B,C1,C)
        & oppositeSides(A,C,B1,B) )
     => ( (concyclic(Q,B1,C1,P)) ) ) ).
