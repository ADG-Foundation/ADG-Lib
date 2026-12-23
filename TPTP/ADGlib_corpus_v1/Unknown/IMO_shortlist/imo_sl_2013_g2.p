%------------------------------------------------------------------------------
% File     : imo_sl_2013_g2 (original name: imo_sl_2013_g2, imo_102_requires_aux.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2013, G2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $N$, $K$, $M$ are collinear; $Y$, $K$, $X$ are
%            collinear; $AX = CX$; $AY = BY$; $OT = AO$; $X$, $A$, $M$, $T$ are concyclic; $Y$, $A$, $N$, $T$
%            are concyclic; $\angle[AB,AT] = \angle[AT,AC]$; $M$ is the midpoint of $AB$; $N$ is the midpoint
%            of $AC$. Non-degeneracy: $M$, $N$, $X$, $Y$ are not all collinear, $XY \nparallel MN$, $A$, $B$,
%            $C$ are not collinear, \ldots (161 in all). Order and orientation: $AYT$ and $ATX$ have the same
%            orientation. Then $KT = AK$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_102_requires_aux.txt, entry imo_sl_2013_g2
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  173 (  11 main;  161 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, concyclic, fullAngle = ...,
%                                      midpoint, not_collinear4, not_parallel, not_collinear, not_equal,
%                                      sameOrientation
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_102_requires_aux.txt: 102 problems from larger_imo_eval.txt that could not be
%            solved by DDAR alone. They were used as a large benchmark for the developing of LLMs that
%            recommend auxiliary constructions to aid DDAR solutions.
%          : Newclid dataset imo_102_requires_aux.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; m = midpoint m a b; n = midpoint n
%            a c; t = angle_bisector t b a c, on_circle t o a; x = on_circum x a m t, on_bline x a c; y =
%            on_circum y a n t, on_bline y a b; k = intersection_ll k m n x y ? cong k a k t
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-12-21 added sameOrientation(A,Y,T,A,T,X): chooses the configuration of the figure
%            for which the conjecture holds; found by a numerical search, not read off the source; without it
%            the conjecture is false (numerical counterexample).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(imo_sl_2013_g2,conjecture,
    ! [O,A,B,C,N,K,M,Y,X,T] :
      ( ( (circumcenter(O,A,B,C))
        & collinear(N,K,M)
        & collinear(Y,K,X)
        & congruent(A,X,C,X)
        & congruent(A,Y,B,Y)
        & congruent(O,T,A,O)
        & (concyclic(X,A,M,T))
        & (concyclic(Y,A,N,T))
        & fullAngle(A,B,A,T) = fullAngle(A,T,A,C)
        & midpoint(M,A,B)
        & midpoint(N,A,C)
        & not_collinear4(M,N,X,Y)
        & not_parallel(X,Y,M,N)
        & not_collinear(A,B,C)
        & not_collinear(A,M,T)
        & not_collinear(A,N,T)
        & not_collinear(A,B,K)
        & not_collinear(A,B,N)
        & not_collinear(A,B,O)
        & not_collinear(A,B,T)
        & not_collinear(A,B,X)
        & not_collinear(A,B,Y)
        & not_collinear(A,C,K)
        & not_collinear(A,C,M)
        & not_collinear(A,C,O)
        & not_collinear(A,C,T)
        & not_collinear(A,C,X)
        & not_collinear(A,C,Y)
        & not_collinear(A,K,M)
        & not_collinear(A,K,N)
        & not_collinear(A,K,O)
        & not_collinear(A,K,T)
        & not_collinear(A,K,X)
        & not_collinear(A,K,Y)
        & not_collinear(A,M,N)
        & not_collinear(A,M,O)
        & not_collinear(A,M,X)
        & not_collinear(A,M,Y)
        & not_collinear(A,N,O)
        & not_collinear(A,N,X)
        & not_collinear(A,N,Y)
        & not_collinear(A,O,T)
        & not_collinear(A,O,X)
        & not_collinear(A,O,Y)
        & not_collinear(A,T,X)
        & not_collinear(A,T,Y)
        & not_collinear(A,X,Y)
        & not_collinear(B,C,K)
        & not_collinear(B,C,M)
        & not_collinear(B,C,N)
        & not_collinear(B,C,O)
        & not_collinear(B,C,T)
        & not_collinear(B,C,X)
        & not_collinear(B,C,Y)
        & not_collinear(B,K,M)
        & not_collinear(B,K,N)
        & not_collinear(B,K,O)
        & not_collinear(B,K,T)
        & not_collinear(B,K,X)
        & not_collinear(B,K,Y)
        & not_collinear(B,M,N)
        & not_collinear(B,M,O)
        & not_collinear(B,M,T)
        & not_collinear(B,M,X)
        & not_collinear(B,M,Y)
        & not_collinear(B,N,O)
        & not_collinear(B,N,T)
        & not_collinear(B,N,X)
        & not_collinear(B,N,Y)
        & not_collinear(B,O,T)
        & not_collinear(B,O,X)
        & not_collinear(B,O,Y)
        & not_collinear(B,T,X)
        & not_collinear(B,T,Y)
        & not_collinear(B,X,Y)
        & not_collinear(C,K,M)
        & not_collinear(C,K,N)
        & not_collinear(C,K,O)
        & not_collinear(C,K,T)
        & not_collinear(C,K,X)
        & not_collinear(C,K,Y)
        & not_collinear(C,M,N)
        & not_collinear(C,M,O)
        & not_collinear(C,M,T)
        & not_collinear(C,M,X)
        & not_collinear(C,M,Y)
        & not_collinear(C,N,O)
        & not_collinear(C,N,T)
        & not_collinear(C,N,X)
        & not_collinear(C,N,Y)
        & not_collinear(C,O,T)
        & not_collinear(C,O,X)
        & not_collinear(C,O,Y)
        & not_collinear(C,T,X)
        & not_collinear(C,T,Y)
        & not_collinear(C,X,Y)
        & not_collinear(K,M,O)
        & not_collinear(K,M,T)
        & not_collinear(K,M,X)
        & not_collinear(K,M,Y)
        & not_collinear(K,N,O)
        & not_collinear(K,N,T)
        & not_collinear(K,N,X)
        & not_collinear(K,N,Y)
        & not_collinear(K,O,T)
        & not_collinear(K,O,X)
        & not_collinear(K,O,Y)
        & not_collinear(K,T,X)
        & not_collinear(K,T,Y)
        & not_collinear(M,N,O)
        & not_collinear(M,N,T)
        & not_collinear(M,N,X)
        & not_collinear(M,N,Y)
        & not_collinear(M,O,T)
        & not_collinear(M,O,X)
        & not_collinear(M,T,X)
        & not_collinear(M,T,Y)
        & not_collinear(M,X,Y)
        & not_collinear(N,O,T)
        & not_collinear(N,O,Y)
        & not_collinear(N,T,X)
        & not_collinear(N,T,Y)
        & not_collinear(N,X,Y)
        & not_collinear(O,T,X)
        & not_collinear(O,T,Y)
        & not_collinear(O,X,Y)
        & not_collinear(T,X,Y)
        & not_equal(K,M)
        & not_equal(K,X)
        & (not_equal(A,B))
        & (not_equal(A,C))
        & (not_equal(A,O))
        & not_equal(A,K)
        & not_equal(A,M)
        & not_equal(A,N)
        & not_equal(A,T)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(B,C)
        & not_equal(B,K)
        & not_equal(B,M)
        & not_equal(B,N)
        & not_equal(B,O)
        & not_equal(B,T)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(C,K)
        & not_equal(C,M)
        & not_equal(C,N)
        & not_equal(C,O)
        & not_equal(C,T)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(K,N)
        & not_equal(K,O)
        & not_equal(K,T)
        & not_equal(K,Y)
        & not_equal(M,N)
        & not_equal(M,O)
        & not_equal(M,T)
        & not_equal(M,X)
        & not_equal(M,Y)
        & not_equal(N,O)
        & not_equal(N,T)
        & not_equal(N,X)
        & not_equal(N,Y)
        & not_equal(O,T)
        & not_equal(O,X)
        & not_equal(O,Y)
        & not_equal(T,X)
        & not_equal(T,Y)
        & not_equal(X,Y)
        & sameOrientation(A,Y,T,A,T,X) )
     => ( congruent(K,T,A,K) ) ) ).
