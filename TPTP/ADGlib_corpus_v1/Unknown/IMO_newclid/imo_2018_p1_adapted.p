%------------------------------------------------------------------------------
% File     : imo_2018_p1_adapted.p (original name: 2018_p1, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2018, Problem 1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $D$, $A$, $B$ are collinear; $E$, $A$, $C$ are
%            collinear; $AD = AE$; $BF = DF$; $EG = CG$; $FO = AO$; $GO = AO$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $A$, $B$, $E$ are not collinear, $A$, $B$, $F$ are not collinear, \ldots (82
%            in all). Order and orientation: $D$ lies strictly between $A$ and $B$; \ldots (4 in all). Then
%            $DE \parallel FG$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2018_p1
%
% Status   : Unknown
% Syntax   : Number of points        :    8
%            Number of premises      :   94 (   8 main;   82 non-degeneracy;    4 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, not_collinear, not_equal, between,
%                                      sameOrientation, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; d = on_line d a b; e = on_line e a
%            c, on_circle e a d; f = on_bline f b d, on_circle f o a; g = on_bline g e c, on_circle g o a | i
%            = on_circle i d a, on_circle i f a; j = on_circle j e a, on_circle j g a ? para d e f g
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Fixed: 2026-11-12 added the conditions of the IMO statement that Newclid's formulation drops: D
%            strictly between A and B: between(A,D,B); E strictly between A and C: between(A,E,C); F on the
%            arc AB not containing C: sameOrientation(A,B,F,A,C,B); G on the arc AC not containing B:
%            sameOrientation(A,C,G,A,B,C). Without them F, G may be the other intersection points and the
%            goal is false. 'Acute' is not needed (numerical check: 2406 random configurations, 1774 obtuse).
%            Newclid's own diagram (seed 0) has D, E beyond A, so it does not satisfy the new premises.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2018_p1_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_2018_p1_adapted,conjecture,
    ! [O,A,B,C,D,E,F,G] :
      ( ( circumcenter(O,A,B,C)
        & collinear(D,A,B)
        & collinear(E,A,C)
        & congruent(A,D,A,E)
        & congruent(B,F,D,F)
        & congruent(E,G,C,G)
        & congruent(F,O,A,O)
        & congruent(G,O,A,O)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(A,B,G)
        & not_collinear(A,B,O)
        & not_collinear(A,C,D)
        & not_collinear(A,C,F)
        & not_collinear(A,C,G)
        & not_collinear(A,C,O)
        & not_collinear(A,D,E)
        & not_collinear(A,D,F)
        & not_collinear(A,D,G)
        & not_collinear(A,D,O)
        & not_collinear(A,E,F)
        & not_collinear(A,E,G)
        & not_collinear(A,E,O)
        & not_collinear(A,F,G)
        & not_collinear(A,F,O)
        & not_collinear(A,G,O)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_collinear(B,C,G)
        & not_collinear(B,C,O)
        & not_collinear(B,D,E)
        & not_collinear(B,D,F)
        & not_collinear(B,D,G)
        & not_collinear(B,D,O)
        & not_collinear(B,E,F)
        & not_collinear(B,E,G)
        & not_collinear(B,E,O)
        & not_collinear(B,F,G)
        & not_collinear(B,F,O)
        & not_collinear(B,G,O)
        & not_collinear(C,D,E)
        & not_collinear(C,D,F)
        & not_collinear(C,D,G)
        & not_collinear(C,D,O)
        & not_collinear(C,E,F)
        & not_collinear(C,E,G)
        & not_collinear(C,E,O)
        & not_collinear(C,F,G)
        & not_collinear(C,F,O)
        & not_collinear(C,G,O)
        & not_collinear(D,E,F)
        & not_collinear(D,E,G)
        & not_collinear(D,E,O)
        & not_collinear(D,F,G)
        & not_collinear(D,F,O)
        & not_collinear(D,G,O)
        & not_collinear(E,F,G)
        & not_collinear(E,F,O)
        & not_collinear(E,G,O)
        & not_collinear(F,G,O)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,O)
        & not_equal(B,D)
        & not_equal(C,E)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(B,G)
        & not_equal(B,O)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(C,G)
        & not_equal(C,O)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D,O)
        & not_equal(E,F)
        & not_equal(E,G)
        & not_equal(E,O)
        & not_equal(F,G)
        & not_equal(F,O)
        & not_equal(G,O) 
        & between(A,D,B)
        & between(A,E,C)
        & sameOrientation(A,B,F,A,C,B)
        & sameOrientation(A,C,G,A,B,C))
     => ( parallel(D,E,F,G) ) ) ).
