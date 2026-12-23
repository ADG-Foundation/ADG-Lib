%------------------------------------------------------------------------------
% File     : gclc_thm_0333_Example133 (original name: thm_0333_Example133.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 133 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $J$, $C$, $D$ are collinear; $M$, $B$, $J$ are collinear; $M$, $A$, $C$ are
%            collinear; $N$, $A$, $J$ are collinear; $N$, $B$, $C$ are collinear; $D$ is the foot of the
%            perpendicular from $C$ to $AB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $J$
%            are not collinear, $A$, $B$, $M$ are not collinear, \ldots (50 in all). Then
%            $\angle[DM,DC] = \angle[DC,DN]$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0333_Example133.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   56 (   6 main;   50 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, foot, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 20; point B 90 20; point C 70 80; line c A B; line a B C;
%            line b A C; foot D C c; online J C D; line aj A J; line bj B J; intersec M bj b; intersec N aj a
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0333_example133,conjecture,
    ! [J,C,D,M,B,A,N] :
      ( ( collinear(J,C,D)
        & collinear(M,B,J)
        & collinear(M,A,C)
        & collinear(N,A,J)
        & collinear(N,B,C)
        & foot(D,C,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,J)
        & not_collinear(A,B,M)
        & not_collinear(A,B,N)
        & not_collinear(A,C,D)
        & not_collinear(A,C,J)
        & not_collinear(A,C,N)
        & not_collinear(A,D,J)
        & not_collinear(A,D,M)
        & not_collinear(A,D,N)
        & not_collinear(A,J,M)
        & not_collinear(A,M,N)
        & not_collinear(B,C,D)
        & not_collinear(B,C,J)
        & not_collinear(B,C,M)
        & not_collinear(B,D,J)
        & not_collinear(B,D,M)
        & not_collinear(B,D,N)
        & not_collinear(B,J,N)
        & not_collinear(B,M,N)
        & not_collinear(C,D,M)
        & not_collinear(C,D,N)
        & not_collinear(C,J,M)
        & not_collinear(C,J,N)
        & not_collinear(C,M,N)
        & not_collinear(D,J,M)
        & not_collinear(D,J,N)
        & not_collinear(D,M,N)
        & not_collinear(J,M,N)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(B,J)
        & not_equal(A,C)
        & not_equal(A,J)
        & not_equal(B,C)
        & not_equal(A,D)
        & not_equal(A,M)
        & not_equal(A,N)
        & not_equal(B,D)
        & not_equal(B,M)
        & not_equal(B,N)
        & not_equal(C,J)
        & not_equal(C,M)
        & not_equal(C,N)
        & not_equal(D,J)
        & not_equal(D,M)
        & not_equal(D,N)
        & not_equal(J,M)
        & not_equal(J,N)
        & not_equal(M,N) )
     => ( fullAngle(D,M,D,C) = fullAngle(D,C,D,N) ) ) ).
