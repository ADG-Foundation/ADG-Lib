%------------------------------------------------------------------------------
% File     : gclc_thm_0345_Example145 (original name: thm_0345_Example145.gcl) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Example 145 from [Cho88]
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$ is the midpoint of $AB$; $N$, $C$, $F$ are collinear; $J$ is the foot of the
%            perpendicular from $N$ to $BC$; $K$ is the foot of the perpendicular from $N$ to $AC$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $N$ are not collinear, $A$, $B$, $K$
%            are not collinear, \ldots (52 in all). Then $\frac{NK}{NJ} = \frac{BC}{AC}$.
%
% Refs     : [Jan06] Janicic, GCLC - A Tool for Constructive Euclidean Geometry and More than That, ICMS 2006;
%            https://www.matf.bg.ac.rs/~janicic/gclc/
%          : [Cho88] Chou, Mechanical Geometry Theorem Proving, Reidel, 1988.
% Source   : [Jan06] Predovic's collection of GCLC theorems, thm_0345_Example145.gcl
%
% Status   : Unknown
% Syntax   : Number of points        :    7
%            Number of premises      :   56 (   4 main;   52 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, collinear, foot, not_collinear, not_equal, ratio = ...
%
% Comments : Source: GCLC.
%          : GCLC constructions: point A 20 30; point B 90 30; point C 40 88; midpoint F A B; line a B C;
%            line b A C; online N C F; foot K N b; foot J N a
%          : Translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(gclc_thm_0345_example145,conjecture,
    ! [F,A,B,N,C,J,K] :
      ( ( midpoint(F,A,B)
        & collinear(N,C,F)
        & foot(J,N,B,C)
        & foot(K,N,A,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,N)
        & not_collinear(A,B,K)
        & not_collinear(A,B,J)
        & not_collinear(A,C,F)
        & not_collinear(A,C,N)
        & not_collinear(A,C,J)
        & not_collinear(A,F,N)
        & not_collinear(A,F,K)
        & not_collinear(A,F,J)
        & not_collinear(A,N,K)
        & not_collinear(A,N,J)
        & not_collinear(A,K,J)
        & not_collinear(B,C,F)
        & not_collinear(B,C,N)
        & not_collinear(B,C,K)
        & not_collinear(B,F,N)
        & not_collinear(B,F,K)
        & not_collinear(B,F,J)
        & not_collinear(B,N,K)
        & not_collinear(B,N,J)
        & not_collinear(B,K,J)
        & not_collinear(C,F,K)
        & not_collinear(C,F,J)
        & not_collinear(C,N,K)
        & not_collinear(C,N,J)
        & not_collinear(C,K,J)
        & not_collinear(F,N,K)
        & not_collinear(F,N,J)
        & not_collinear(F,K,J)
        & not_collinear(N,K,J)
        & not_equal(C,F)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(A,F)
        & not_equal(A,N)
        & not_equal(A,K)
        & not_equal(A,J)
        & not_equal(B,F)
        & not_equal(B,N)
        & not_equal(B,K)
        & not_equal(B,J)
        & not_equal(C,N)
        & not_equal(C,K)
        & not_equal(C,J)
        & not_equal(F,N)
        & not_equal(F,K)
        & not_equal(F,J)
        & not_equal(N,K)
        & not_equal(N,J)
        & not_equal(K,J) )
     => ( ratio(length(N,K),length(N,J)) = ratio(length(B,C),length(A,C)) ) ) ).
