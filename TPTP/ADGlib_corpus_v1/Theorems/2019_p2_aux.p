%------------------------------------------------------------------------------
% File     : 2019_p2_aux (original name: 2019_p2, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2019, Problem 2, with auxiliary constructions
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $A2$, $A$, $A1$ are collinear; $P$, $A$, $A1$ are
%            collinear; $C$, $A$, $B1$ are collinear; $C$, $A1$, $B$ are collinear; $Q1$, $A1$, $Q$ are
%            collinear; $B2$, $B$, $B1$ are collinear; $Q$, $B$, $B1$ are collinear; $P1$, $B1$, $P$ are
%            collinear; $A2O = AO$; $B2O = BO$; $\angle[AB,AC] = \angle[PP1,CP1]$;
%            $\angle[AB,BC] = \angle[QQ1,CQ1]$; $AB \parallel PQ$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $A2$ are not collinear, $A$, $B$, $B2$ are not collinear, \ldots (53 in
%            all). Then $Q1$, $P$, $P1$, $Q$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2019_p2
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 6.4 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.2 s / 3.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 124.3 s.
% Syntax   : Number of points        :   12
%            Number of premises      :   67 (  14 main;   53 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., parallel,
%                                      not_collinear, not_equal, concyclic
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
%          : Moved: 2026-12-16 from Unknown/IMO_with_aux_points to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 292 -> 67.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2019_p2_aux,conjecture,
    ! [O,A,B,C,A2,A1,P,B1,Q1,Q,B2,P1] :
      ( ( circumcenter(O,A,B,C)
        & collinear(A2,A,A1)
        & collinear(P,A,A1)
        & collinear(C,A,B1)
        & collinear(C,A1,B)
        & collinear(Q1,A1,Q)
        & collinear(B2,B,B1)
        & collinear(Q,B,B1)
        & collinear(P1,B1,P)
        & congruent(A2,O,A,O)
        & congruent(B2,O,B,O)
        & fullAngle(A,B,A,C) = fullAngle(P,P1,C,P1)
        & fullAngle(A,B,B,C) = fullAngle(Q,Q1,C,Q1)
        & parallel(A,B,P,Q)
        & not_collinear(A,B,C)
        & not_collinear(A,B,A2)
        & not_collinear(A,B,B2)
        & not_collinear(C,A1,Q1)
        & not_collinear(C,B1,P1)
        & not_collinear(P,Q,P1)
        & not_collinear(P,Q,A2)
        & not_collinear(P,P1,Q1)
        & not_collinear(P,P1,B2)
        & not_collinear(P,A2,B2)
        & not_collinear(Q,Q1,A2)
        & not_collinear(A1,Q1,A2)
        & not_collinear(B1,P1,B2)
        & not_equal(A,A1)
        & not_equal(A,B1)
        & not_equal(A1,B)
        & not_equal(A1,Q)
        & not_equal(B,B1)
        & not_equal(B1,P)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,O)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(A,A2)
        & not_equal(A,B2)
        & not_equal(B,A2)
        & not_equal(B,B2)
        & not_equal(C,O)
        & not_equal(C,A1)
        & not_equal(C,B1)
        & not_equal(C,P1)
        & not_equal(C,Q1)
        & not_equal(C,A2)
        & not_equal(C,B2)
        & not_equal(O,A2)
        & not_equal(O,B2)
        & not_equal(P,Q)
        & not_equal(P,P1)
        & not_equal(P,Q1)
        & not_equal(P,A2)
        & not_equal(Q,P1)
        & not_equal(Q,Q1)
        & not_equal(Q,A2)
        & not_equal(Q,B2)
        & not_equal(A1,Q1)
        & not_equal(A1,A2)
        & not_equal(B1,P1)
        & not_equal(B1,B2)
        & not_equal(P1,Q1)
        & not_equal(P1,B2)
        & not_equal(Q1,A2)
        & not_equal(A2,B2) )
     => ( (concyclic(Q1,P,P1,Q)) ) ) ).
