%------------------------------------------------------------------------------
% File     : imo_2010_p4_adapted.p (original name: 2010_p4, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2010, Problem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $S$, $A$, $B$ are collinear; $P$, $A$, $K$ are collinear; $P$, $B$, $L$ are
%            collinear; $P$, $C$, $M$ are collinear; $CO = AO$; $CO = BO$; $CO = LO$; $CO = MO$; $CS = PS$;
%            $KO = CO$; $CO \perp CS$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $L$ are not
%            collinear, $A$, $C$, $M$ are not collinear, \ldots (9 in all). Order and orientation: $APS$ and
%            $BPS$ have the same orientation. Then $KM = LM$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2010_p4
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.1 s / 4.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 122.8 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   21 (  11 main;    9 non-degeneracy;    1 order/orientation)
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
%          : Newclid dataset imo.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo.txt: Collection of 172 problems from old IMO exams or IMO shortlists gathered
%            by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of problems
%            for the new system. The ones that could not be solved by DDAR alone were filtered and added to
%            the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: s c p = iso_triangle s c p; o = on_tline o c s c; a = on_circle a o c; b =
%            on_circle b o c, on_line b s a; m = on_line m c p, on_circle m o c; l = on_line l b p, on_circle
%            l o c; k = on_line k a p, on_circle k o c ? cong m k m l
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2010_p4_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 136 -> 21.
fof(c_imo_2010_p4_adapted,conjecture,
    ! [S,A,B,P,K,L,C,M,O] :
      ( ( collinear(S,A,B)
        & collinear(P,A,K)
        & collinear(P,B,L)
        & collinear(P,C,M)
        & congruent(C,O,A,O)
        & congruent(C,O,B,O)
        & congruent(C,O,L,O)
        & congruent(C,O,M,O)
        & congruent(C,S,P,S)
        & congruent(K,O,C,O)
        & perpendicular(C,O,C,S)
        & sameOrientation(A,P,S,B,P,S)
        & not_collinear(A,B,C)
        & not_collinear(A,B,L)
        & not_collinear(A,C,M)
        & not_collinear(A,C,S)
        & not_collinear(A,K,M)
        & not_collinear(K,L,M)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,S) )
     => ( congruent(K,M,L,M) ) ) ).
