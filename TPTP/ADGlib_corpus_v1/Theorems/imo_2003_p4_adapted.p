%------------------------------------------------------------------------------
% File     : imo_2003_p4_adapted.p (original name: 2003_p4, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2003, Problem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $R$, $A$, $B$ are collinear; $Q$, $A$, $C$ are
%            collinear; $X$, $A$, $C$ are collinear; $X$, $B$, $B1$ are collinear; $P$, $B$, $C$ are
%            collinear; $X$, $D$, $D1$ are collinear; $AB1 = B1C$; $AD1 = CD1$; $B1O = AO$; $DO = AO$;
%            $D1O = AO$; $AB \perp DR$; $AC \perp DQ$; $BC \perp DP$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $D$ are not collinear, $A$, $B$, $B1$ are not collinear, \ldots (21 in all).
%            Then $QR = PQ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2003_p4
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.0 s / 3.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   36 (  15 main;   21 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, not_collinear,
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
%          : Newclid dataset imo.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo.txt: Collection of 172 problems from old IMO exams or IMO shortlists gathered
%            by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of problems
%            for the new system. The ones that could not be solved by DDAR alone were filtered and added to
%            the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; b1 = on_circle b1 o a, on_bline b1
%            c a; d1 = on_circle d1 o a, on_bline d1 c a; x = on_line x b b1, on_line x a c; d = on_line d d1
%            x, on_circle d o a; p = foot p d b c; q = foot q d c a; r = foot r d a b ? cong p q q r
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2003_p4_1_faithful, imo_2003_p4_2_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 234 -> 36.
fof(c_imo_2003_p4_adapted,conjecture,
    ! [O,A,B,C,R,Q,X,B1,P,D,D1] :
      ( ( circumcenter(O,A,B,C)
        & collinear(R,A,B)
        & collinear(Q,A,C)
        & collinear(X,A,C)
        & collinear(X,B,B1)
        & collinear(P,B,C)
        & collinear(X,D,D1)
        & congruent(A,B1,B1,C)
        & congruent(A,D1,C,D1)
        & congruent(B1,O,A,O)
        & congruent(D,O,A,O)
        & congruent(D1,O,A,O)
        & perpendicular(A,B,D,R)
        & perpendicular(A,C,D,Q)
        & perpendicular(B,C,D,P)
        & not_collinear(A,B,C)
        & not_collinear(A,B,D)
        & not_collinear(A,B,B1)
        & not_collinear(A,B,D1)
        & not_collinear(A,D,Q)
        & not_collinear(A,D,R)
        & not_collinear(C,D,P)
        & not_collinear(C,D,Q)
        & not_collinear(D,P,Q)
        & not_collinear(D,Q,R)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(D,D1)
        & not_equal(A,X)
        & not_equal(B,X)
        & not_equal(C,X)
        & not_equal(D,P)
        & not_equal(D,Q)
        & not_equal(D,R)
        & not_equal(D,X) )
     => ( congruent(Q,R,P,Q) ) ) ).
