%------------------------------------------------------------------------------
% File     : imo_2005_p5_adapted.p (original name: 2005_p5, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2005, Problem 5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $ADP$; $O2$ is the circumcenter of $BCP$; $P$, $A$, $C$
%            are collinear; $R$, $A$, $C$ are collinear; $F$, $A$, $D$ are collinear; $E$, $B$, $C$ are
%            collinear; $P$, $B$, $D$ are collinear; $Q$, $B$, $D$ are collinear; $Q$, $E$, $F$ are collinear;
%            $R$, $E$, $F$ are collinear; $AD = BC$; $DF = BE$; $O1P = MO1$; $O2P = MO2$. Non-degeneracy: $A$,
%            $D$, $P$ are not collinear, $B$, $C$, $P$ are not collinear, $A$, $M$, $P$ are not collinear,
%            \ldots (10 in all). Order and orientation: $BDM$ and $EFM$ have the same orientation; \ldots (2
%            in all). Then $R$, $M$, $P$, $Q$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2005_p5
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 6.4 s / 14.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   12
%            Number of premises      :   26 (  14 main;   10 non-degeneracy;    2 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, sameOrientation, not_collinear,
%                                      not_equal, concyclic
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
%          : Newclid statement: a b c = triangle a b c; d = eqdistance d a b c; e = on_line e b c; f = on_line
%            f a d, eqdistance f d e b; p = on_line p a c, on_line p b d; q = on_line q e f, on_line q b d; r
%            = on_line r e f, on_line r a c; o1 = circle o1 a p d; o2 = circle o2 b p c; m = on_circle m o1 p,
%            on_circle m o2 p ? cyclic p q r m
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 292 -> 26.
fof(c_imo_2005_p5_adapted,conjecture,
    ! [O1,A,D,P,O2,B,C,R,F,E,Q,M] :
      ( ( circumcenter(O1,A,D,P)
        & circumcenter(O2,B,C,P)
        & collinear(P,A,C)
        & collinear(R,A,C)
        & collinear(F,A,D)
        & collinear(E,B,C)
        & collinear(P,B,D)
        & collinear(Q,B,D)
        & collinear(Q,E,F)
        & collinear(R,E,F)
        & congruent(A,D,B,C)
        & congruent(D,F,B,E)
        & congruent(O1,P,M,O1)
        & congruent(O2,P,M,O2)
        & sameOrientation(B,D,M,E,F,M)
        & sameOrientation(B,E,M,D,F,M)
        & not_collinear(A,D,P)
        & not_collinear(B,C,P)
        & not_collinear(A,M,P)
        & not_collinear(B,C,M)
        & not_collinear(F,M,Q)
        & not_collinear(F,M,R)
        & not_collinear(P,Q,R)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(A,R) )
     => ( (concyclic(R,M,P,Q)) ) ) ).
