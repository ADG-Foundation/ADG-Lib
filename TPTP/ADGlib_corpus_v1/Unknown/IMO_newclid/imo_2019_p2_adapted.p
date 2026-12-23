%------------------------------------------------------------------------------
% File     : imo_2019_p2_adapted.p (original name: 2019_p2, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2019, Problem 2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P$, $A$, $A1$ are collinear; $C$, $A$, $B1$ are collinear; $C$, $A1$, $B$ are
%            collinear; $Q1$, $A1$, $Q$ are collinear; $Q$, $B$, $B1$ are collinear; $P1$, $B1$, $P$ are
%            collinear; $\angle[AB,AC] = \angle[PP1,CP1]$; $\angle[AB,BC] = \angle[QQ1,CQ1]$;
%            $AB \parallel PQ$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $P$ are not
%            collinear, $A$, $B$, $Q$ are not collinear, \ldots (114 in all). Then $Q1$, $P$, $P1$, $Q$ are
%            concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2019_p2
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  123 (   9 main;  114 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., parallel, not_collinear, not_equal,
%                                      concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: a b c = triangle a b c; a1 = on_line a1 b c; b1 = on_line b1 a c; p = on_line
%            p a a1; q = on_line q b b1, on_pline q p a b; p1 = on_line p1 p b1, eqangle3 p1 p c a b c; q1 =
%            on_line q1 q a1, eqangle3 q1 c q b c a | o = circle o a b c; a2 = on_circle a2 o a, on_line a2 a
%            a1; b2 = on_circle b2 o b, on_line b2 b b1 ? cyclic p q p1 q1
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2019_p2_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_2019_p2_adapted,conjecture,
    ! [P,A,A1,C,B1,B,Q1,Q,P1] :
      ( ( collinear(P,A,A1)
        & collinear(C,A,B1)
        & collinear(C,A1,B)
        & collinear(Q1,A1,Q)
        & collinear(Q,B,B1)
        & collinear(P1,B1,P)
        & fullAngle(A,B,A,C) = fullAngle(P,P1,C,P1)
        & fullAngle(A,B,B,C) = fullAngle(Q,Q1,C,Q1)
        & parallel(A,B,P,Q)
        & not_collinear(A,B,C)
        & not_collinear(A,B,P)
        & not_collinear(A,B,Q)
        & not_collinear(A,B,A1)
        & not_collinear(A,B,B1)
        & not_collinear(A,B,P1)
        & not_collinear(A,B,Q1)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,A1)
        & not_collinear(A,C,P1)
        & not_collinear(A,C,Q1)
        & not_collinear(A,P,Q)
        & not_collinear(A,P,B1)
        & not_collinear(A,P,P1)
        & not_collinear(A,P,Q1)
        & not_collinear(A,Q,A1)
        & not_collinear(A,Q,B1)
        & not_collinear(A,Q,P1)
        & not_collinear(A,Q,Q1)
        & not_collinear(A,A1,B1)
        & not_collinear(A,A1,P1)
        & not_collinear(A,A1,Q1)
        & not_collinear(A,B1,P1)
        & not_collinear(A,B1,Q1)
        & not_collinear(A,P1,Q1)
        & not_collinear(B,C,P)
        & not_collinear(B,C,Q)
        & not_collinear(B,C,B1)
        & not_collinear(B,C,P1)
        & not_collinear(B,C,Q1)
        & not_collinear(B,P,Q)
        & not_collinear(B,P,A1)
        & not_collinear(B,P,B1)
        & not_collinear(B,P,P1)
        & not_collinear(B,P,Q1)
        & not_collinear(B,Q,A1)
        & not_collinear(B,Q,P1)
        & not_collinear(B,Q,Q1)
        & not_collinear(B,A1,B1)
        & not_collinear(B,A1,P1)
        & not_collinear(B,A1,Q1)
        & not_collinear(B,B1,P1)
        & not_collinear(B,B1,Q1)
        & not_collinear(B,P1,Q1)
        & not_collinear(C,P,Q)
        & not_collinear(C,P,A1)
        & not_collinear(C,P,B1)
        & not_collinear(C,P,P1)
        & not_collinear(C,P,Q1)
        & not_collinear(C,Q,A1)
        & not_collinear(C,Q,B1)
        & not_collinear(C,Q,P1)
        & not_collinear(C,Q,Q1)
        & not_collinear(C,A1,B1)
        & not_collinear(C,A1,P1)
        & not_collinear(C,A1,Q1)
        & not_collinear(C,B1,P1)
        & not_collinear(C,B1,Q1)
        & not_collinear(C,P1,Q1)
        & not_collinear(P,Q,A1)
        & not_collinear(P,Q,B1)
        & not_collinear(P,Q,P1)
        & not_collinear(P,Q,Q1)
        & not_collinear(P,A1,B1)
        & not_collinear(P,A1,P1)
        & not_collinear(P,A1,Q1)
        & not_collinear(P,B1,Q1)
        & not_collinear(P,P1,Q1)
        & not_collinear(Q,A1,B1)
        & not_collinear(Q,A1,P1)
        & not_collinear(Q,B1,P1)
        & not_collinear(Q,B1,Q1)
        & not_collinear(Q,P1,Q1)
        & not_collinear(A1,B1,P1)
        & not_collinear(A1,B1,Q1)
        & not_collinear(A1,P1,Q1)
        & not_collinear(B1,P1,Q1)
        & not_equal(A,A1)
        & not_equal(A,B1)
        & not_equal(A1,B)
        & not_equal(A1,Q)
        & not_equal(B,B1)
        & not_equal(B1,P)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,P1)
        & not_equal(A,Q1)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,P1)
        & not_equal(B,Q1)
        & not_equal(C,A1)
        & not_equal(C,B1)
        & not_equal(C,P1)
        & not_equal(C,Q1)
        & not_equal(P,Q)
        & not_equal(P,A1)
        & not_equal(P,P1)
        & not_equal(P,Q1)
        & not_equal(Q,B1)
        & not_equal(Q,P1)
        & not_equal(Q,Q1)
        & not_equal(A1,B1)
        & not_equal(A1,P1)
        & not_equal(A1,Q1)
        & not_equal(B1,P1)
        & not_equal(B1,Q1)
        & not_equal(P1,Q1) )
     => ( (concyclic(Q1,P,P1,Q)) ) ) ).
