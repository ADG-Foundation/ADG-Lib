%------------------------------------------------------------------------------
% File     : imo_2009_p2_adapted.p (original name: 2009_p2, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2009, Problem 2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $W$ is the circumcenter of $KLM$; $Q$, $A$, $B$ are
%            collinear; $P$, $A$, $C$ are collinear; $P$, $B$, $K$ are collinear; $Q$, $C$, $L$ are collinear;
%            $Q$, $M$, $P$ are collinear; $BK = KP$; $CL = LQ$; $MQ = MP$; $MQ \perp MW$. Non-degeneracy: $A$,
%            $B$, $C$ are not collinear, $K$, $L$, $M$ are not collinear, $A$, $B$, $K$ are not collinear,
%            \ldots (159 in all). Then $OP = OQ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2009_p2
%
% Status   : Unknown
% Syntax   : Number of points        :   10
%            Number of premises      :  170 (  11 main;  159 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: m l k = triangle m l k; w = circle w m l k; q = on_tline q m w m; p = mirror p
%            q m; b = mirror b p k; c = mirror c q l; a = on_line a b q, on_line a c p; o = circle o a b c | d
%            = eqdistance d l m k, eqdistance d m l k; e = mirror e k w; f = mirror f q d ? cong o p o q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2009_p2_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_2009_p2_adapted,conjecture,
    ! [O,A,B,C,W,K,L,M,Q,P] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(W,K,L,M)
        & collinear(Q,A,B)
        & collinear(P,A,C)
        & collinear(P,B,K)
        & collinear(Q,C,L)
        & collinear(Q,M,P)
        & congruent(B,K,K,P)
        & congruent(C,L,L,Q)
        & congruent(M,Q,M,P)
        & perpendicular(M,Q,M,W)
        & not_collinear(A,B,C)
        & not_collinear(K,L,M)
        & not_collinear(A,B,K)
        & not_collinear(A,B,L)
        & not_collinear(A,B,M)
        & not_collinear(A,B,O)
        & not_collinear(A,B,P)
        & not_collinear(A,B,W)
        & not_collinear(A,C,K)
        & not_collinear(A,C,L)
        & not_collinear(A,C,M)
        & not_collinear(A,C,O)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,W)
        & not_collinear(A,K,L)
        & not_collinear(A,K,M)
        & not_collinear(A,K,O)
        & not_collinear(A,K,P)
        & not_collinear(A,K,Q)
        & not_collinear(A,K,W)
        & not_collinear(A,L,M)
        & not_collinear(A,L,O)
        & not_collinear(A,L,P)
        & not_collinear(A,L,Q)
        & not_collinear(A,L,W)
        & not_collinear(A,M,O)
        & not_collinear(A,M,P)
        & not_collinear(A,M,Q)
        & not_collinear(A,M,W)
        & not_collinear(A,O,P)
        & not_collinear(A,O,Q)
        & not_collinear(A,O,W)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,W)
        & not_collinear(A,Q,W)
        & not_collinear(B,C,K)
        & not_collinear(B,C,L)
        & not_collinear(B,C,M)
        & not_collinear(B,C,O)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,W)
        & not_collinear(B,K,L)
        & not_collinear(B,K,M)
        & not_collinear(B,K,O)
        & not_collinear(B,K,Q)
        & not_collinear(B,K,W)
        & not_collinear(B,L,M)
        & not_collinear(B,L,O)
        & not_collinear(B,L,P)
        & not_collinear(B,L,Q)
        & not_collinear(B,L,W)
        & not_collinear(B,M,O)
        & not_collinear(B,M,P)
        & not_collinear(B,M,Q)
        & not_collinear(B,M,W)
        & not_collinear(B,O,P)
        & not_collinear(B,O,Q)
        & not_collinear(B,O,W)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,W)
        & not_collinear(B,Q,W)
        & not_collinear(C,K,L)
        & not_collinear(C,K,M)
        & not_collinear(C,K,O)
        & not_collinear(C,K,P)
        & not_collinear(C,K,Q)
        & not_collinear(C,K,W)
        & not_collinear(C,L,M)
        & not_collinear(C,L,O)
        & not_collinear(C,L,P)
        & not_collinear(C,L,W)
        & not_collinear(C,M,O)
        & not_collinear(C,M,P)
        & not_collinear(C,M,Q)
        & not_collinear(C,M,W)
        & not_collinear(C,O,P)
        & not_collinear(C,O,Q)
        & not_collinear(C,O,W)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,W)
        & not_collinear(C,Q,W)
        & not_collinear(K,L,O)
        & not_collinear(K,L,P)
        & not_collinear(K,L,Q)
        & not_collinear(K,L,W)
        & not_collinear(K,M,O)
        & not_collinear(K,M,P)
        & not_collinear(K,M,Q)
        & not_collinear(K,M,W)
        & not_collinear(K,O,P)
        & not_collinear(K,O,Q)
        & not_collinear(K,O,W)
        & not_collinear(K,P,Q)
        & not_collinear(K,P,W)
        & not_collinear(K,Q,W)
        & not_collinear(L,M,O)
        & not_collinear(L,M,P)
        & not_collinear(L,M,Q)
        & not_collinear(L,M,W)
        & not_collinear(L,O,P)
        & not_collinear(L,O,Q)
        & not_collinear(L,O,W)
        & not_collinear(L,P,Q)
        & not_collinear(L,P,W)
        & not_collinear(L,Q,W)
        & not_collinear(M,O,P)
        & not_collinear(M,O,Q)
        & not_collinear(M,P,W)
        & not_collinear(M,Q,W)
        & not_collinear(O,P,Q)
        & not_collinear(O,P,W)
        & not_collinear(O,Q,W)
        & not_collinear(P,Q,W)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,K)
        & not_equal(C,L)
        & not_equal(M,P)
        & not_equal(B,Q)
        & not_equal(C,P)
        & not_equal(K,P)
        & not_equal(L,Q)
        & not_equal(M,Q)
        & not_equal(M,W)
        & not_equal(A,K)
        & not_equal(A,L)
        & not_equal(A,M)
        & not_equal(A,O)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,W)
        & not_equal(B,C)
        & not_equal(B,L)
        & not_equal(B,M)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,W)
        & not_equal(C,K)
        & not_equal(C,M)
        & not_equal(C,O)
        & not_equal(C,Q)
        & not_equal(C,W)
        & not_equal(K,L)
        & not_equal(K,M)
        & not_equal(K,O)
        & not_equal(K,Q)
        & not_equal(K,W)
        & not_equal(L,M)
        & not_equal(L,O)
        & not_equal(L,P)
        & not_equal(L,W)
        & not_equal(M,O)
        & not_equal(O,P)
        & not_equal(O,Q)
        & not_equal(O,W)
        & not_equal(P,Q)
        & not_equal(P,W)
        & not_equal(Q,W) )
     => ( congruent(O,P,O,Q) ) ) ).
