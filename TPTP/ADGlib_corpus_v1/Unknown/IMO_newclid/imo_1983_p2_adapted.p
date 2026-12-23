%------------------------------------------------------------------------------
% File     : imo_1983_p2_adapted.p (original name: 1983_p2, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 1983, Problem 2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AO1 = O1P1$; $AO1 = O1Q1$; $AO2 = O2P2$; $AO2 = O2Q2$; $M1$ is the midpoint of
%            $P1Q1$; $M2$ is the midpoint of $P2Q2$; $O1P1 \perp P1P2$; $O1Q1 \perp Q1Q2$; $O2P2 \perp P1P2$;
%            $O2Q2 \perp Q1Q2$. Non-degeneracy: $A$, $M1$, $O1$ are not collinear, $A$, $M1$, $P1$ are not
%            collinear, $A$, $M1$, $Q1$ are not collinear, \ldots (114 in all). Then
%            $\angle[AM1,AM2] = \angle[AO1,AO2]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 1983_p2
%
% Status   : Unknown
% Syntax   : Number of points        :    9
%            Number of premises      :  124 (  10 main;  114 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, midpoint, perpendicular, not_collinear, not_equal, fullAngle =
%                                      ...
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid dataset imo.txt: 102 problems from larger_imo_eval.txt that could not be solved by DDAR
%            alone. They were used as a large benchmark for the developing of LLMs that recommend auxiliary
%            constructions to aid DDAR solutions.
%          : Newclid dataset imo.txt: Collection of 172 problems from old IMO exams or IMO shortlists gathered
%            by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of problems
%            for the new system. The ones that could not be solved by DDAR alone were filtered and added to
%            the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a o1 o2 = triangle a o1 o2; p1 p2 q1 q2 = cc_tangent p1 p2 q1 q2 o1 a o2 a; m1
%            = midpoint m1 p1 q1; m2 = midpoint m2 p2 q2 ? eqangle a o1 a o2 a m1 a m2
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_1983_p2_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_1983_p2_adapted,conjecture,
    ! [A,O1,P1,Q1,O2,P2,Q2,M1,M2] :
      ( ( congruent(A,O1,O1,P1)
        & congruent(A,O1,O1,Q1)
        & congruent(A,O2,O2,P2)
        & congruent(A,O2,O2,Q2)
        & midpoint(M1,P1,Q1)
        & midpoint(M2,P2,Q2)
        & perpendicular(O1,P1,P1,P2)
        & perpendicular(O1,Q1,Q1,Q2)
        & perpendicular(O2,P2,P1,P2)
        & perpendicular(O2,Q2,Q1,Q2)
        & not_collinear(A,M1,O1)
        & not_collinear(A,M1,P1)
        & not_collinear(A,M1,Q1)
        & not_collinear(A,M1,M2)
        & not_collinear(A,M1,O2)
        & not_collinear(A,M1,P2)
        & not_collinear(A,M1,Q2)
        & not_collinear(A,O1,P1)
        & not_collinear(A,O1,Q1)
        & not_collinear(A,O1,M2)
        & not_collinear(A,O1,O2)
        & not_collinear(A,O1,P2)
        & not_collinear(A,O1,Q2)
        & not_collinear(A,P1,Q1)
        & not_collinear(A,P1,M2)
        & not_collinear(A,P1,O2)
        & not_collinear(A,P1,P2)
        & not_collinear(A,P1,Q2)
        & not_collinear(A,Q1,M2)
        & not_collinear(A,Q1,O2)
        & not_collinear(A,Q1,P2)
        & not_collinear(A,Q1,Q2)
        & not_collinear(A,M2,O2)
        & not_collinear(A,M2,P2)
        & not_collinear(A,M2,Q2)
        & not_collinear(A,O2,P2)
        & not_collinear(A,O2,Q2)
        & not_collinear(A,P2,Q2)
        & not_collinear(M1,O1,P1)
        & not_collinear(M1,O1,Q1)
        & not_collinear(M1,O1,P2)
        & not_collinear(M1,O1,Q2)
        & not_collinear(M1,P1,M2)
        & not_collinear(M1,P1,O2)
        & not_collinear(M1,P1,P2)
        & not_collinear(M1,P1,Q2)
        & not_collinear(M1,Q1,M2)
        & not_collinear(M1,Q1,O2)
        & not_collinear(M1,Q1,P2)
        & not_collinear(M1,Q1,Q2)
        & not_collinear(M1,M2,P2)
        & not_collinear(M1,M2,Q2)
        & not_collinear(M1,O2,P2)
        & not_collinear(M1,O2,Q2)
        & not_collinear(M1,P2,Q2)
        & not_collinear(O1,P1,Q1)
        & not_collinear(O1,P1,M2)
        & not_collinear(O1,P1,O2)
        & not_collinear(O1,P1,P2)
        & not_collinear(O1,P1,Q2)
        & not_collinear(O1,Q1,M2)
        & not_collinear(O1,Q1,O2)
        & not_collinear(O1,Q1,P2)
        & not_collinear(O1,Q1,Q2)
        & not_collinear(O1,M2,P2)
        & not_collinear(O1,M2,Q2)
        & not_collinear(O1,O2,P2)
        & not_collinear(O1,O2,Q2)
        & not_collinear(O1,P2,Q2)
        & not_collinear(P1,Q1,M2)
        & not_collinear(P1,Q1,O2)
        & not_collinear(P1,Q1,P2)
        & not_collinear(P1,Q1,Q2)
        & not_collinear(P1,M2,O2)
        & not_collinear(P1,M2,P2)
        & not_collinear(P1,M2,Q2)
        & not_collinear(P1,O2,P2)
        & not_collinear(P1,O2,Q2)
        & not_collinear(P1,P2,Q2)
        & not_collinear(Q1,M2,O2)
        & not_collinear(Q1,M2,P2)
        & not_collinear(Q1,M2,Q2)
        & not_collinear(Q1,O2,P2)
        & not_collinear(Q1,O2,Q2)
        & not_collinear(Q1,P2,Q2)
        & not_collinear(M2,O2,P2)
        & not_collinear(M2,O2,Q2)
        & not_collinear(O2,P2,Q2)
        & not_equal(A,O1)
        & not_equal(A,O2)
        & not_equal(O1,O2)
        & not_equal(P1,Q1)
        & not_equal(P2,Q2)
        & not_equal(A,M1)
        & not_equal(A,P1)
        & not_equal(A,Q1)
        & not_equal(A,M2)
        & not_equal(A,P2)
        & not_equal(A,Q2)
        & not_equal(M1,O1)
        & not_equal(M1,P1)
        & not_equal(M1,Q1)
        & not_equal(M1,M2)
        & not_equal(M1,O2)
        & not_equal(M1,P2)
        & not_equal(M1,Q2)
        & not_equal(O1,P1)
        & not_equal(O1,Q1)
        & not_equal(O1,M2)
        & not_equal(O1,P2)
        & not_equal(O1,Q2)
        & not_equal(P1,M2)
        & not_equal(P1,O2)
        & not_equal(P1,P2)
        & not_equal(P1,Q2)
        & not_equal(Q1,M2)
        & not_equal(Q1,O2)
        & not_equal(Q1,P2)
        & not_equal(Q1,Q2)
        & not_equal(M2,O2)
        & not_equal(M2,P2)
        & not_equal(M2,Q2)
        & not_equal(O2,P2)
        & not_equal(O2,Q2) )
     => ( fullAngle(A,M1,A,M2) = fullAngle(A,O1,A,O2) ) ) ).
