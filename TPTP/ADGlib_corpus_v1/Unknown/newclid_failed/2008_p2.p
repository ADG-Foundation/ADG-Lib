%------------------------------------------------------------------------------
% File     : 2008_p2 (original name: 2008_p2, usamo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : USAMO 2008, Problem 2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $M$, $A$, $D$ are collinear; $M$, $A$, $E$ are collinear; $F$, $B$, $D$ are
%            collinear; $F$, $C$, $E$ are collinear; $AD = BD$; $AE = CE$; $M$ is the midpoint of $BC$; $N$ is
%            the midpoint of $AC$; $P$ is the midpoint of $AB$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $E$ are not collinear, \ldots (111 in all).
%            Then $P$, $A$, $F$, $N$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/usamo.txt, entry 2008_p2
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  120 (   9 main;  111 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, not_collinear, not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset usamo.txt: Collection of problems from the USAMO that were used to build
%            different benchmarks for Newclid.
%          : Newclid statement: a b c = triangle a b c; m = midpoint m b c; n = midpoint n c a; p = midpoint p
%            a b; d = on_bline d a b, on_line d a m; e = on_bline e a c, on_line e a m; f = on_line f c e,
%            on_line f b d ? cyclic a n f p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2008_p2,conjecture,
    ! [M,A,D,E,F,B,C,N,P] :
      ( ( collinear(M,A,D)
        & collinear(M,A,E)
        & collinear(F,B,D)
        & collinear(F,C,E)
        & congruent(A,D,B,D)
        & congruent(A,E,C,E)
        & midpoint(M,B,C)
        & midpoint(N,A,C)
        & midpoint(P,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,M)
        & not_collinear(A,B,N)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,F)
        & not_collinear(A,C,M)
        & not_collinear(A,C,P)
        & not_collinear(A,D,F)
        & not_collinear(A,D,N)
        & not_collinear(A,D,P)
        & not_collinear(A,E,F)
        & not_collinear(A,E,N)
        & not_collinear(A,E,P)
        & not_collinear(A,F,M)
        & not_collinear(A,F,N)
        & not_collinear(A,F,P)
        & not_collinear(A,M,N)
        & not_collinear(A,M,P)
        & not_collinear(A,N,P)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,N)
        & not_collinear(B,C,P)
        & not_collinear(B,D,E)
        & not_collinear(B,D,M)
        & not_collinear(B,D,N)
        & not_collinear(B,D,P)
        & not_collinear(B,E,F)
        & not_collinear(B,E,M)
        & not_collinear(B,E,N)
        & not_collinear(B,E,P)
        & not_collinear(B,F,M)
        & not_collinear(B,F,N)
        & not_collinear(B,F,P)
        & not_collinear(B,M,N)
        & not_collinear(B,M,P)
        & not_collinear(B,N,P)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,M)
        & not_collinear(C,D,N)
        & not_collinear(C,D,P)
        & not_collinear(C,E,M)
        & not_collinear(C,E,N)
        & not_collinear(C,E,P)
        & not_collinear(C,F,M)
        & not_collinear(C,F,N)
        & not_collinear(C,F,P)
        & not_collinear(C,M,N)
        & not_collinear(C,M,P)
        & not_collinear(C,N,P)
        & not_collinear(D,E,F)
        & not_collinear(D,E,N)
        & not_collinear(D,E,P)
        & not_collinear(D,F,M)
        & not_collinear(D,F,N)
        & not_collinear(D,F,P)
        & not_collinear(D,M,N)
        & not_collinear(D,M,P)
        & not_collinear(D,N,P)
        & not_collinear(E,F,M)
        & not_collinear(E,F,N)
        & not_collinear(E,F,P)
        & not_collinear(E,M,N)
        & not_collinear(E,M,P)
        & not_collinear(E,N,P)
        & not_collinear(F,M,N)
        & not_collinear(F,M,P)
        & not_collinear(F,N,P)
        & not_collinear(M,N,P)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(C,E)
        & (not_equal(A,B))
        & (not_equal(A,C))
        & (not_equal(A,M))
        & (not_equal(B,C))
        & not_equal(A,F)
        & not_equal(A,N)
        & not_equal(A,P)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,M)
        & not_equal(B,N)
        & not_equal(B,P)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,M)
        & not_equal(C,N)
        & not_equal(C,P)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,M)
        & not_equal(D,N)
        & not_equal(D,P)
        & not_equal(E,F)
        & not_equal(E,M)
        & not_equal(E,N)
        & not_equal(E,P)
        & not_equal(F,M)
        & not_equal(F,N)
        & not_equal(F,P)
        & not_equal(M,N)
        & not_equal(M,P)
        & not_equal(N,P) )
     => ( (concyclic(P,A,F,N)) ) ) ).
