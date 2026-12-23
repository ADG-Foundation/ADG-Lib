%------------------------------------------------------------------------------
% File     : imo_2007_p4_adapted.p (original name: 2007_p4, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2007, Problem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $R$, $C$, $K1$ are collinear; $R$, $C$, $L1$ are
%            collinear; $R$, $C$, $P$ are collinear; $R$, $C$, $Q$ are collinear; $P$, $K$, $O$ are collinear;
%            $Q$, $L$, $O$ are collinear; $BR = AR$; $OR = AO$; $K$ is the midpoint of $BC$; $L$ is the
%            midpoint of $AC$; $CR \perp KK1$; $CR \perp LL1$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $A$, $B$, $R$ are not collinear, $C$, $K$, $P$ are not collinear, \ldots (13 in all).
%            Then $\frac{KK1}{LL1} = \frac{QR}{PR}$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2007_p4
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.1 s / 3.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   26 (  13 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, midpoint, perpendicular,
%                                      not_collinear, not_equal, ratio = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; r = on_circle r o a, on_bline r a
%            b; l = midpoint l c a; k = midpoint k c b; p = on_line p o k, on_line p c r; q = on_line q o l,
%            on_line q c r; l1 = foot l1 l c r; k1 = foot k1 k c r ? eqratio k k1 l l1 r q r p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2007_p4_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 217 -> 26.
fof(c_imo_2007_p4_adapted,conjecture,
    ! [O,A,B,C,R,K1,L1,P,Q,K,L] :
      ( ( circumcenter(O,A,B,C)
        & collinear(R,C,K1)
        & collinear(R,C,L1)
        & collinear(R,C,P)
        & collinear(R,C,Q)
        & collinear(P,K,O)
        & collinear(Q,L,O)
        & congruent(B,R,A,R)
        & congruent(O,R,A,O)
        & midpoint(K,B,C)
        & midpoint(L,A,C)
        & perpendicular(C,R,K,K1)
        & perpendicular(C,R,L,L1)
        & not_collinear(A,B,C)
        & not_collinear(A,B,R)
        & not_collinear(C,K,P)
        & not_collinear(C,K,K1)
        & not_collinear(C,L,Q)
        & not_collinear(L,Q,L1)
        & not_collinear(O,P,R)
        & not_equal(K,O)
        & not_equal(L,O)
        & not_equal(C,R)
        & not_equal(K,K1)
        & not_equal(L,L1)
        & not_equal(Q,R) )
     => ( ratio(length(K,K1),length(L,L1)) = ratio(length(Q,R),length(P,R)) ) ) ).
