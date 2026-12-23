%------------------------------------------------------------------------------
% File     : imo_2012_p5_adapted.p (original name: 2012_p5, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2012, Problem 5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $B$ are collinear; $X$, $A$, $K$ are collinear; $M$, $A$, $L$ are
%            collinear; $M$, $B$, $K$ are collinear; $X$, $B$, $L$ are collinear; $X$, $C$, $D$ are collinear;
%            $AC = AL$; $BK = BC$; $AB \perp CD$; $AC \perp BC$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $K$ are not collinear, $A$, $B$, $L$ are not collinear, \ldots (78 in all).
%            Then $KM = LM$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2012_p5
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   88 (  10 main;   78 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, not_collinear, not_equal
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
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2012_p5_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_2012_p5_adapted,conjecture,
    ! [D,A,B,X,K,M,L,C] :
      ( ( collinear(D,A,B)
        & collinear(X,A,K)
        & collinear(M,A,L)
        & collinear(M,B,K)
        & collinear(X,B,L)
        & collinear(X,C,D)
        & congruent(A,C,A,L)
        & congruent(B,K,B,C)
        & perpendicular(A,B,C,D)
        & perpendicular(A,C,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A,B,K)
        & not_collinear(A,B,L)
        & not_collinear(A,B,M)
        & not_collinear(A,B,X)
        & not_collinear(A,C,D)
        & not_collinear(A,C,K)
        & not_collinear(A,C,L)
        & not_collinear(A,C,M)
        & not_collinear(A,C,X)
        & not_collinear(A,D,K)
        & not_collinear(A,D,L)
        & not_collinear(A,D,M)
        & not_collinear(A,D,X)
        & not_collinear(A,K,L)
        & not_collinear(A,K,M)
        & not_collinear(A,L,X)
        & not_collinear(A,M,X)
        & not_collinear(B,C,D)
        & not_collinear(B,C,K)
        & not_collinear(B,C,L)
        & not_collinear(B,C,M)
        & not_collinear(B,C,X)
        & not_collinear(B,D,K)
        & not_collinear(B,D,L)
        & not_collinear(B,D,M)
        & not_collinear(B,D,X)
        & not_collinear(B,K,L)
        & not_collinear(B,K,X)
        & not_collinear(B,L,M)
        & not_collinear(B,M,X)
        & not_collinear(C,D,K)
        & not_collinear(C,D,L)
        & not_collinear(C,D,M)
        & not_collinear(C,K,L)
        & not_collinear(C,K,M)
        & not_collinear(C,K,X)
        & not_collinear(C,L,M)
        & not_collinear(C,L,X)
        & not_collinear(C,M,X)
        & not_collinear(D,K,L)
        & not_collinear(D,K,M)
        & not_collinear(D,K,X)
        & not_collinear(D,L,M)
        & not_collinear(D,L,X)
        & not_collinear(D,M,X)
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
        & not_equal(A,C)
        & not_equal(A,X)
        & not_equal(B,C)
        & not_equal(B,X)
        & not_equal(A,D)
        & not_equal(A,M)
        & not_equal(B,D)
        & not_equal(B,M)
        & not_equal(C,K)
        & not_equal(C,L)
        & not_equal(C,M)
        & not_equal(C,X)
        & not_equal(D,K)
        & not_equal(D,L)
        & not_equal(D,M)
        & not_equal(D,X)
        & not_equal(K,L)
        & not_equal(K,M)
        & not_equal(K,X)
        & not_equal(L,M)
        & not_equal(L,X)
        & not_equal(M,X) )
     => ( congruent(K,M,L,M) ) ) ).
