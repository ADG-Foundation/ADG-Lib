%------------------------------------------------------------------------------
% File     : gclc_thm_0327_Example127 (original name: thm_0327_Example127.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 127 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AX] = \angle[AX,AC]$; $X$, $C$, $B$ are collinear; $M$, $A$, $X$ are
%            collinear; $A_1$ is the midpoint of $BC$; $N$, $Q$, $R$ are collinear; $N$, $A$, $A_1$ are
%            collinear; $Q$ is the foot of the perpendicular from $M$ to $AC$; $R$ is the foot of the
%            perpendicular from $M$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $X$
%            are not collinear, $A$, $B$, $M$ are not collinear, \ldots (111 in all). Order and orientation:
%            $ABX$ and $AXC$ have the same orientation. Then $BC \perp MN$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0327_Example127.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  120 (   8 main;  111 non-degeneracy;    1 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, midpoint, foot, not_collinear, not_equal,
%                                      sameOrientation, perpendicular
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 65 20; point B 120 20; point C 50 90; line a C B; bis s B A C;
%            intersec X s a; online M A X; line b A C; line c A B; foot Q M b; foot R M c; midpoint A_1 B C;
%            line a1 A A_1; line qr Q R; intersec N qr a1
%          : Translated automatically.
%          : Added: 2026-11-14 GCLC's bis is the internal angle bisector; the full-angle equation alone also
%            fits the external one. sameOrientation(B,A,X,B,X,C) selects the internal bisector of angle ABC
%            for a point X on it, and points on one bisector are collinear (, 2026-11-14).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0327_example127,conjecture,
    ! [A,B,X,C,M,A_1,N,Q,R] :
      ( ( fullAngle(A,B,A,X) = fullAngle(A,X,A,C)
        & collinear(X,C,B)
        & collinear(M,A,X)
        & midpoint(A_1,B,C)
        & collinear(N,Q,R)
        & collinear(N,A,A_1)
        & foot(Q,M,A,C)
        & foot(R,M,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,X)
        & not_collinear(A,B,M)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,A_1)
        & not_collinear(A,B,N)
        & not_collinear(A,C,X)
        & not_collinear(A,C,M)
        & not_collinear(A,C,R)
        & not_collinear(A,C,A_1)
        & not_collinear(A,C,N)
        & not_collinear(A,X,Q)
        & not_collinear(A,X,R)
        & not_collinear(A,X,A_1)
        & not_collinear(A,X,N)
        & not_collinear(A,M,Q)
        & not_collinear(A,M,R)
        & not_collinear(A,M,A_1)
        & not_collinear(A,M,N)
        & not_collinear(A,Q,R)
        & not_collinear(A,Q,A_1)
        & not_collinear(A,Q,N)
        & not_collinear(A,R,A_1)
        & not_collinear(A,R,N)
        & not_collinear(B,C,M)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,R)
        & not_collinear(B,C,N)
        & not_collinear(B,X,M)
        & not_collinear(B,X,Q)
        & not_collinear(B,X,R)
        & not_collinear(B,X,N)
        & not_collinear(B,M,Q)
        & not_collinear(B,M,R)
        & not_collinear(B,M,A_1)
        & not_collinear(B,M,N)
        & not_collinear(B,Q,R)
        & not_collinear(B,Q,A_1)
        & not_collinear(B,Q,N)
        & not_collinear(B,R,A_1)
        & not_collinear(B,R,N)
        & not_collinear(B,A_1,N)
        & not_collinear(C,X,M)
        & not_collinear(C,X,Q)
        & not_collinear(C,X,R)
        & not_collinear(C,X,N)
        & not_collinear(C,M,Q)
        & not_collinear(C,M,R)
        & not_collinear(C,M,A_1)
        & not_collinear(C,M,N)
        & not_collinear(C,Q,R)
        & not_collinear(C,Q,A_1)
        & not_collinear(C,Q,N)
        & not_collinear(C,R,A_1)
        & not_collinear(C,R,N)
        & not_collinear(C,A_1,N)
        & not_collinear(X,M,Q)
        & not_collinear(X,M,R)
        & not_collinear(X,M,A_1)
        & not_collinear(X,M,N)
        & not_collinear(X,Q,R)
        & not_collinear(X,Q,A_1)
        & not_collinear(X,Q,N)
        & not_collinear(X,R,A_1)
        & not_collinear(X,R,N)
        & not_collinear(X,A_1,N)
        & not_collinear(M,Q,R)
        & not_collinear(M,Q,A_1)
        & not_collinear(M,Q,N)
        & not_collinear(M,R,A_1)
        & not_collinear(M,R,N)
        & not_collinear(M,A_1,N)
        & not_collinear(Q,R,A_1)
        & not_collinear(Q,A_1,N)
        & not_collinear(R,A_1,N)
        & not_equal(C,B)
        & not_equal(A,X)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(Q,R)
        & not_equal(A,A_1)
        & not_equal(A,M)
        & not_equal(A,Q)
        & not_equal(A,R)
        & not_equal(A,N)
        & not_equal(B,X)
        & not_equal(B,M)
        & not_equal(B,Q)
        & not_equal(B,R)
        & not_equal(B,A_1)
        & not_equal(B,N)
        & not_equal(C,X)
        & not_equal(C,M)
        & not_equal(C,Q)
        & not_equal(C,R)
        & not_equal(C,A_1)
        & not_equal(C,N)
        & not_equal(X,M)
        & not_equal(X,Q)
        & not_equal(X,R)
        & not_equal(X,A_1)
        & not_equal(X,N)
        & not_equal(M,Q)
        & not_equal(M,R)
        & not_equal(M,A_1)
        & not_equal(M,N)
        & not_equal(Q,A_1)
        & not_equal(Q,N)
        & not_equal(R,A_1)
        & not_equal(R,N)
        & not_equal(A_1,N) 
        & sameOrientation(A,B,X,A,X,C))
     => ( perpendicular(B,C,M,N) ) ) ).
