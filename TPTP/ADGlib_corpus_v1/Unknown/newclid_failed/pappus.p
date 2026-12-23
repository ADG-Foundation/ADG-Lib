%------------------------------------------------------------------------------
% File     : pappus (original name: pappus, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Pappus
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $A$, $B$ are collinear; $X$, $A$, $Q$ are collinear; $Y$, $A$, $R$ are
%            collinear; $X$, $B$, $P$ are collinear; $Z$, $B$, $R$ are collinear; $Y$, $C$, $P$ are collinear;
%            $Z$, $C$, $Q$ are collinear; $R$, $P$, $Q$ are collinear. Non-degeneracy: $A$, $B$, $P$ are not
%            collinear, $A$, $B$, $Q$ are not collinear, $A$, $B$, $R$ are not collinear, \ldots (111 in all).
%            Then $Z$, $X$, $Y$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry pappus
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  119 (   8 main;  111 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b = segment a b; p q = segment p q; c = on_line c a b; r = on_line r p q; x
%            = on_line x a q, on_line x p b; y = on_line y a r, on_line y p c; z = on_line z b r, on_line z c
%            q ? coll x y z
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(pappus,conjecture,
    ! [C,A,B,X,Q,Y,R,P,Z] :
      ( ( collinear(C,A,B)
        & collinear(X,A,Q)
        & collinear(Y,A,R)
        & collinear(X,B,P)
        & collinear(Z,B,R)
        & collinear(Y,C,P)
        & collinear(Z,C,Q)
        & collinear(R,P,Q)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,R)
        & not_collinear(A,B,X)
        & not_collinear(A,B,Y)
        & not_collinear(A,B,Z)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,R)
        & not_collinear(A,C,X)
        & not_collinear(A,C,Y)
        & not_collinear(A,C,Z)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,R)
        & not_collinear(A,P,X)
        & not_collinear(A,P,Y)
        & not_collinear(A,P,Z)
        & not_collinear(A,Q,R)
        & not_collinear(A,Q,Y)
        & not_collinear(A,Q,Z)
        & not_collinear(A,R,X)
        & not_collinear(A,R,Z)
        & not_collinear(A,X,Y)
        & not_collinear(A,X,Z)
        & not_collinear(A,Y,Z)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,R)
        & not_collinear(B,C,X)
        & not_collinear(B,C,Y)
        & not_collinear(B,C,Z)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,R)
        & not_collinear(B,P,Y)
        & not_collinear(B,P,Z)
        & not_collinear(B,Q,R)
        & not_collinear(B,Q,X)
        & not_collinear(B,Q,Y)
        & not_collinear(B,Q,Z)
        & not_collinear(B,R,X)
        & not_collinear(B,R,Y)
        & not_collinear(B,X,Y)
        & not_collinear(B,X,Z)
        & not_collinear(B,Y,Z)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,R)
        & not_collinear(C,P,X)
        & not_collinear(C,P,Z)
        & not_collinear(C,Q,R)
        & not_collinear(C,Q,X)
        & not_collinear(C,Q,Y)
        & not_collinear(C,R,X)
        & not_collinear(C,R,Y)
        & not_collinear(C,R,Z)
        & not_collinear(C,X,Y)
        & not_collinear(C,X,Z)
        & not_collinear(C,Y,Z)
        & not_collinear(P,Q,X)
        & not_collinear(P,Q,Y)
        & not_collinear(P,Q,Z)
        & not_collinear(P,R,X)
        & not_collinear(P,R,Y)
        & not_collinear(P,R,Z)
        & not_collinear(P,X,Y)
        & not_collinear(P,X,Z)
        & not_collinear(P,Y,Z)
        & not_collinear(Q,R,X)
        & not_collinear(Q,R,Y)
        & not_collinear(Q,R,Z)
        & not_collinear(Q,X,Y)
        & not_collinear(Q,X,Z)
        & not_collinear(Q,Y,Z)
        & not_collinear(R,X,Y)
        & not_collinear(R,X,Z)
        & not_collinear(R,Y,Z)
        & not_equal(A,B)
        & not_equal(A,Q)
        & not_equal(A,R)
        & not_equal(B,P)
        & not_equal(B,R)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(P,Q)
        & not_equal(A,C)
        & not_equal(A,P)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(A,Z)
        & not_equal(B,C)
        & not_equal(B,Q)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(B,Z)
        & not_equal(C,R)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(C,Z)
        & not_equal(P,R)
        & not_equal(P,X)
        & not_equal(P,Y)
        & not_equal(P,Z)
        & not_equal(Q,R)
        & not_equal(Q,X)
        & not_equal(Q,Y)
        & not_equal(Q,Z)
        & not_equal(R,X)
        & not_equal(R,Y)
        & not_equal(R,Z)
        & not_equal(X,Y)
        & not_equal(X,Z)
        & not_equal(Y,Z) )
     => ( collinear(Z,X,Y) ) ) ).
