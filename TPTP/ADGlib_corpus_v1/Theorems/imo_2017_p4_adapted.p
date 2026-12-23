%------------------------------------------------------------------------------
% File     : imo_2017_p4_adapted.p (original name: 2017_p4, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2017, Problem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $JST$; $K$, $A$, $J$ are collinear; $T$, $R$, $S$ are
%            collinear; $AO1 = O1S$; $JO = OS$; $KO = OS$; $OR = OS$; $RS = ST$; $AR \perp OR$.
%            Non-degeneracy: $J$, $S$, $T$ are not collinear, $J$, $K$, $R$ are not collinear, $K$, $R$, $S$
%            are not collinear, \ldots (8 in all). Order and orientation: $AST$ and $KTR$ have the same
%            orientation. Then $KT \perp O1T$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2017_p4
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.6 s / 2.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 62.7 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   18 (   9 main;    8 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, sameOrientation,
%                                      not_collinear, not_equal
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
%          : Newclid statement: r s = segment r s; t = mirror t r s; o = on_bline o r s; j = on_circle j o s;
%            o1 = circle o1 j s t; a = on_tline a r o r, on_circle a o1 s; b = on_tline b r o r, on_circle b
%            o1 s; k = on_line k j a, on_circle k o s ? perp k t o1 t
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2017_p4_faithful.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 17 -> 16.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 144 -> 17.
fof(c_imo_2017_p4_adapted,conjecture,
    ! [O1,J,S,T,K,A,R,O] :
      ( ( circumcenter(O1,J,S,T)
        & collinear(K,A,J)
        & collinear(T,R,S)
        & congruent(A,O1,O1,S)
        & congruent(J,O,O,S)
        & congruent(K,O,O,S)
        & congruent(O,R,O,S)
        & congruent(R,S,S,T)
        & perpendicular(A,R,O,R)
        & sameOrientation(A,S,T,K,T,R)
        & not_collinear(J,S,T)
        & not_collinear(J,K,R)
        & not_collinear(K,R,S)
        & not_equal(A,J)
        & not_equal(O,R)
        & not_equal(A,R)
        & not_equal(K,T)
        & not_equal(O1,T) )
     => ( perpendicular(K,T,O1,T) ) ) ).
