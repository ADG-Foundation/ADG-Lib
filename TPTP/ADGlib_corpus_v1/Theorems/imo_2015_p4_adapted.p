%------------------------------------------------------------------------------
% File     : imo_2015_p4_adapted.p (original name: 2015_p4, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2015, Problem 4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $O1$ is the circumcenter of $BDF$; $O2$ is the
%            circumcenter of $CEG$; $K$, $A$, $B$ are collinear; $L$, $A$, $C$ are collinear; $D$, $B$, $C$
%            are collinear; $E$, $B$, $C$ are collinear; $X$, $F$, $K$ are collinear; $X$, $G$, $L$ are
%            collinear; $AD = AE$; $AD = AF$; $AD = AG$; $FO = AO$; $GO = AO$; $KO1 = BO1$; $LO2 = CO2$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $B$, $D$, $F$ are not collinear, $C$, $E$, $G$
%            are not collinear, \ldots (11 in all). Then $X$, $A$, $O$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2015_p4
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.1 s / 3.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   13
%            Number of premises      :   27 (  16 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, not_collinear, not_equal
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
%          : Newclid statement: a b c = triangle a b c; o = circle o a b c; d = on_line d b c; e = on_line e b
%            c, on_circle e a d; f = on_circle f o a, on_circle f a d; g = on_circle g o a, on_circle g a d;
%            o1 = circle o1 f b d; o2 = circle o2 g c e; k = on_circle k o1 b, on_line k a b; l = on_circle l
%            o2 c, on_line l a c; x = on_line x f k, on_line x l g ? coll x o a
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2015_p4_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 386 -> 27.
fof(c_imo_2015_p4_adapted,conjecture,
    ! [O,A,B,C,O1,D,F,O2,E,G,K,L,X] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(O1,B,D,F)
        & circumcenter(O2,C,E,G)
        & collinear(K,A,B)
        & collinear(L,A,C)
        & collinear(D,B,C)
        & collinear(E,B,C)
        & collinear(X,F,K)
        & collinear(X,G,L)
        & congruent(A,D,A,E)
        & congruent(A,D,A,F)
        & congruent(A,D,A,G)
        & congruent(F,O,A,O)
        & congruent(G,O,A,O)
        & congruent(K,O1,B,O1)
        & congruent(L,O2,C,O2)
        & not_collinear(A,B,C)
        & not_collinear(B,D,F)
        & not_collinear(C,E,G)
        & not_collinear(A,B,F)
        & not_collinear(B,F,K)
        & not_collinear(D,F,G)
        & not_collinear(F,G,X)
        & not_equal(G,L)
        & not_equal(A,X)
        & not_equal(C,L)
        & not_equal(D,E) )
     => ( collinear(X,A,O) ) ) ).
