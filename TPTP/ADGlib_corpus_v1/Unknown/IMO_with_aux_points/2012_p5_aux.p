%------------------------------------------------------------------------------
% File     : 2012_p5_aux (original name: 2012_p5, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2012, Problem 5, with auxiliary constructions
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $B$ are collinear; $X$, $A$, $K$ are collinear; $M$, $A$, $L$ are
%            collinear; $M$, $B$, $K$ are collinear; $X$, $B$, $L$ are collinear; $X$, $C$, $D$ are collinear;
%            $AC = AL$; $AJ = BJ$; $AJ = CJ$; $BK = BC$; $AB \perp CD$; $AC \perp BC$; $AE \perp BX$;
%            $AJ \perp DE$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $E$ are not collinear,
%            $A$, $B$, $K$ are not collinear, \ldots (153 in all). Order and orientation: $ABL$ and $ADL$ have
%            the same orientation; \ldots (8 in all). Then $KM = LM$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2012_p5
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  175 (  14 main;  153 non-degeneracy;    8 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, sameOrientation, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: c a b = r_triangle c a b; d = foot d c a b; x = on_line x c d; k = on_line k a
%            x, on_circle k b c; l = on_line l b x, on_circle l a c; m = on_line m a l, on_line m b k | j =
%            on_bline j a b, on_bline j c a; e = on_tline e d a j, on_tline e a b x ? cong m k m l
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2012_p5_aux,conjecture,
    ! [D,A,B,X,K,M,L,C,J,E] :
      ( ( collinear(D,A,B)
        & collinear(X,A,K)
        & collinear(M,A,L)
        & collinear(M,B,K)
        & collinear(X,B,L)
        & collinear(X,C,D)
        & congruent(A,C,A,L)
        & congruent(A,J,B,J)
        & congruent(A,J,C,J)
        & congruent(B,K,B,C)
        & perpendicular(A,B,C,D)
        & perpendicular(A,C,B,C)
        & perpendicular(A,E,B,X)
        & perpendicular(A,J,D,E)
        & sameOrientation(A,B,L,A,D,L)
        & sameOrientation(A,B,C,A,D,C)
        & sameOrientation(B,C,J,B,C,J)
        & sameOrientation(A,B,K,B,K,D)
        & sameOrientation(A,C,D,B,D,C)
        & sameOrientation(E,K,L,E,K,L)
        & sameOrientation(D,E,K,E,K,X)
        & sameOrientation(D,E,L,E,L,X)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,B,K)
        & not_collinear(A,B,L)
        & not_collinear(A,B,M)
        & not_collinear(A,B,X)
        & not_collinear(A,C,D)
        & not_collinear(A,C,E)
        & not_collinear(A,C,J)
        & not_collinear(A,C,K)
        & not_collinear(A,C,L)
        & not_collinear(A,C,M)
        & not_collinear(A,C,X)
        & not_collinear(A,D,E)
        & not_collinear(A,D,K)
        & not_collinear(A,D,L)
        & not_collinear(A,D,M)
        & not_collinear(A,D,X)
        & not_collinear(A,E,J)
        & not_collinear(A,E,K)
        & not_collinear(A,E,L)
        & not_collinear(A,E,M)
        & not_collinear(A,E,X)
        & not_collinear(A,J,K)
        & not_collinear(A,J,L)
        & not_collinear(A,J,M)
        & not_collinear(A,J,X)
        & not_collinear(A,K,L)
        & not_collinear(A,K,M)
        & not_collinear(A,L,X)
        & not_collinear(A,M,X)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,J)
        & not_collinear(B,C,K)
        & not_collinear(B,C,L)
        & not_collinear(B,C,M)
        & not_collinear(B,C,X)
        & not_collinear(B,D,E)
        & not_collinear(B,D,K)
        & not_collinear(B,D,L)
        & not_collinear(B,D,M)
        & not_collinear(B,D,X)
        & not_collinear(B,E,J)
        & not_collinear(B,E,K)
        & not_collinear(B,E,L)
        & not_collinear(B,E,M)
        & not_collinear(B,E,X)
        & not_collinear(B,J,K)
        & not_collinear(B,J,L)
        & not_collinear(B,J,M)
        & not_collinear(B,J,X)
        & not_collinear(B,K,L)
        & not_collinear(B,K,X)
        & not_collinear(B,L,M)
        & not_collinear(B,M,X)
        & not_collinear(C,D,J)
        & not_collinear(C,D,K)
        & not_collinear(C,D,L)
        & not_collinear(C,D,M)
        & not_collinear(C,E,J)
        & not_collinear(C,E,K)
        & not_collinear(C,E,L)
        & not_collinear(C,E,M)
        & not_collinear(C,J,K)
        & not_collinear(C,J,L)
        & not_collinear(C,J,M)
        & not_collinear(C,J,X)
        & not_collinear(C,K,L)
        & not_collinear(C,K,M)
        & not_collinear(C,K,X)
        & not_collinear(C,L,M)
        & not_collinear(C,L,X)
        & not_collinear(C,M,X)
        & not_collinear(D,E,J)
        & not_collinear(D,E,K)
        & not_collinear(D,E,L)
        & not_collinear(D,E,M)
        & not_collinear(D,J,K)
        & not_collinear(D,J,L)
        & not_collinear(D,J,M)
        & not_collinear(D,J,X)
        & not_collinear(D,K,L)
        & not_collinear(D,K,M)
        & not_collinear(D,K,X)
        & not_collinear(D,L,M)
        & not_collinear(D,L,X)
        & not_collinear(D,M,X)
        & not_collinear(E,J,K)
        & not_collinear(E,J,L)
        & not_collinear(E,J,M)
        & not_collinear(E,J,X)
        & not_collinear(E,K,L)
        & not_collinear(E,K,M)
        & not_collinear(E,K,X)
        & not_collinear(E,L,M)
        & not_collinear(E,L,X)
        & not_collinear(E,M,X)
        & not_collinear(J,K,L)
        & not_collinear(J,K,M)
        & not_collinear(J,K,X)
        & not_collinear(J,L,M)
        & not_collinear(J,L,X)
        & not_collinear(J,M,X)
        & not_collinear(K,L,M)
        & not_collinear(K,L,X)
        & not_collinear(K,M,X)
        & not_collinear(L,M,X)
        & not_equal(A,B)
        & not_equal(A,K)
        & not_equal(A,L)
        & not_equal(B,K)
        & not_equal(B,L)
        & not_equal(C,D)
        & (not_equal(A,C))
        & (not_equal(A,J))
        & (not_equal(A,X))
        & (not_equal(B,C))
        & (not_equal(B,X))
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,M)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(B,J)
        & not_equal(B,M)
        & not_equal(C,E)
        & not_equal(C,J)
        & not_equal(C,K)
        & not_equal(C,L)
        & not_equal(C,M)
        & not_equal(C,X)
        & not_equal(D,E)
        & not_equal(D,J)
        & not_equal(D,K)
        & not_equal(D,L)
        & not_equal(D,M)
        & not_equal(D,X)
        & not_equal(E,J)
        & not_equal(E,K)
        & not_equal(E,L)
        & not_equal(E,M)
        & not_equal(E,X)
        & not_equal(J,K)
        & not_equal(J,L)
        & not_equal(J,M)
        & not_equal(J,X)
        & not_equal(K,L)
        & not_equal(K,M)
        & not_equal(K,X)
        & not_equal(L,M)
        & not_equal(L,X)
        & not_equal(M,X) )
     => ( congruent(K,M,L,M) ) ) ).
