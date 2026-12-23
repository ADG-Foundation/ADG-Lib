%------------------------------------------------------------------------------
% File     : imo_2012_p1_adapted.p (original name: 2012_p1, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2012, Problem 1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $K$, $A$, $B$ are collinear; $L$, $A$, $C$ are collinear; $S$, $A$, $F$ are
%            collinear; $T$, $A$, $G$ are collinear; $M$, $B$, $C$ are collinear; $S$, $B$, $C$ are collinear;
%            $T$, $B$, $C$ are collinear; $J$, $B$, $F$ are collinear; $J$, $C$, $G$ are collinear; $M$, $F$,
%            $L$ are collinear; $M$, $G$, $K$ are collinear; $JK = JL$; $JL = JM$; $AB \perp JK$;
%            $AC \perp JL$; $BC \perp JM$. Non-degeneracy: $A$, $B$, $S$ are not collinear, $A$, $G$, $K$ are
%            not collinear, $B$, $K$, $M$ are not collinear, \ldots (19 in all). Then $MT = MS$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2012_p1
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.8 s / 4.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   35 (  16 main;   19 non-degeneracy;    0 order/orientation)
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
%          : Newclid dataset imo.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo.txt: Collection of 172 problems from old IMO exams or IMO shortlists gathered
%            by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of problems
%            for the new system. The ones that could not be solved by DDAR alone were filtered and added to
%            the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; m l k j = excenter2 m l k j a b c; f = on_line f m l,
%            on_line f b j; g = on_line g m k, on_line g c j; s = on_line s f a, on_line s b c; t = on_line t
%            g a, on_line t c b ? cong m s m t
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2012_p1_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 227 -> 35.
fof(c_imo_2012_p1_adapted,conjecture,
    ! [K,A,B,L,C,S,F,T,G,M,J] :
      ( ( collinear(K,A,B)
        & collinear(L,A,C)
        & collinear(S,A,F)
        & collinear(T,A,G)
        & collinear(M,B,C)
        & collinear(S,B,C)
        & collinear(T,B,C)
        & collinear(J,B,F)
        & collinear(J,C,G)
        & collinear(M,F,L)
        & collinear(M,G,K)
        & congruent(J,K,J,L)
        & congruent(J,L,J,M)
        & perpendicular(A,B,J,K)
        & perpendicular(A,C,J,L)
        & perpendicular(B,C,J,M)
        & not_collinear(A,B,S)
        & not_collinear(A,G,K)
        & not_collinear(B,K,M)
        & not_collinear(C,L,M)
        & not_collinear(F,J,L)
        & not_collinear(F,M,S)
        & not_collinear(K,L,M)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(B,C)
        & not_equal(A,L)
        & not_equal(A,T)
        & not_equal(G,J)
        & not_equal(J,K)
        & not_equal(J,L)
        & not_equal(J,M)
        & not_equal(M,T)
        & not_equal(S,T) )
     => ( congruent(M,T,M,S) ) ) ).
