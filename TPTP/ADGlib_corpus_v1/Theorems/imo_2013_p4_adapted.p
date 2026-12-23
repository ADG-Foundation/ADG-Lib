%------------------------------------------------------------------------------
% File     : imo_2013_p4_adapted.p (original name: 2013_p4, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2013, Problem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $BNW$; $O2$ is the circumcenter of $CMW$; $N$, $A$, $B$
%            are collinear; $M$, $A$, $C$ are collinear; $W$, $B$, $C$ are collinear; $M$, $B$, $H$ are
%            collinear; $N$, $C$, $H$ are collinear; $X$, $O1$, $W$ are collinear; $Y$, $O2$, $W$ are
%            collinear; $O1W = O1X$; $O2Y = O2W$; $AB \perp CH$; $AC \perp BH$. Non-degeneracy: $B$, $N$, $W$
%            are not collinear, $C$, $M$, $W$ are not collinear, $A$, $H$, $M$ are not collinear, \ldots (13
%            in all). Order and orientation: $ABW$ and $CYH$ have the same orientation; \ldots (2 in all).
%            Then $Y$, $H$, $X$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2013_p4
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 9.0 s / 10.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   28 (  13 main;   13 non-degeneracy;    2 order/orientation)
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
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; m = on_line m h b, on_line m
%            a c; n = on_line n h c, on_line n a b; w = on_line w b c; o1 = circle o1 b n w; o2 = circle o2 c
%            m w; x = on_line x o1 w, on_circle x o1 w; y = on_line y o2 w, on_circle y o2 w ? coll x h y
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2013_p4_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 234 -> 28.
fof(c_imo_2013_p4_adapted,conjecture,
    ! [O1,B,N,W,O2,C,M,A,H,X,Y] :
      ( ( circumcenter(O1,B,N,W)
        & circumcenter(O2,C,M,W)
        & collinear(N,A,B)
        & collinear(M,A,C)
        & collinear(W,B,C)
        & collinear(M,B,H)
        & collinear(N,C,H)
        & collinear(X,O1,W)
        & collinear(Y,O2,W)
        & congruent(O1,W,O1,X)
        & congruent(O2,Y,O2,W)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,H)
        & sameOrientation(A,B,W,C,Y,H)
        & sameOrientation(A,N,W,H,N,X)
        & not_collinear(B,N,W)
        & not_collinear(C,M,W)
        & not_collinear(A,H,M)
        & not_collinear(B,W,X)
        & not_collinear(C,M,Y)
        & not_collinear(C,W,Y)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,H)
        & not_equal(C,H)
        & not_equal(A,H)
        & not_equal(B,M) )
     => ( collinear(Y,H,X) ) ) ).
