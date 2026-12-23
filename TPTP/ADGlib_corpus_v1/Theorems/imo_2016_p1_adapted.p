%------------------------------------------------------------------------------
% File     : imo_2016_p1_adapted.p (original name: 2016_p1, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2016, Problem 1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $C$ are collinear; $Z$, $A$, $D$ are collinear; $Y$, $E$, $M$ are
%            collinear; $Y$, $F$, $X$ are collinear; $AD = CD$; $BF = AF$; $DE = AE$;
%            $\angle[AB,AF] = \angle[AF,AZ]$; $\angle[AC,AD] = \angle[AD,AE]$; $M$ is the midpoint of $CF$;
%            $AM \parallel EX$; $MX \parallel AE$; $BC \perp BF$. Non-degeneracy: $A$, $C$, $D$ are not
%            collinear, $D$, $M$, $X$ are not collinear, $D$, $M$, $Y$ are not collinear, \ldots (17 in all).
%            Order and orientation: $ABD$ and $AFE$ have the same orientation; \ldots (2 in all). Then $Y$,
%            $B$, $D$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2016_p1
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 12.1 s / 5.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   32 (  13 main;   17 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., midpoint, parallel, perpendicular,
%                                      sameOrientation, not_collinear, not_equal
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
%          : Newclid statement: a b z = triangle a b z; f = angle_bisector f b a z, on_bline f a b; c =
%            on_tline c b f b, on_line c a f; d = on_line d a z, on_bline d a c; e = angle_mirror e c a d,
%            on_bline e a d; m = midpoint m c f; x = parallelogram x e a m; y = on_line y f x, on_line y e m ?
%            coll y b d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2016_p1_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 176 -> 28.
fof(c_imo_2016_p1_adapted,conjecture,
    ! [F,A,C,Z,D,Y,E,M,X,B] :
      ( ( collinear(F,A,C)
        & collinear(Z,A,D)
        & collinear(Y,E,M)
        & collinear(Y,F,X)
        & congruent(A,D,C,D)
        & congruent(B,F,A,F)
        & congruent(D,E,A,E)
        & fullAngle(A,B,A,F) = fullAngle(A,F,A,Z)
        & fullAngle(A,C,A,D) = fullAngle(A,D,A,E)
        & midpoint(M,C,F)
        & parallel(A,M,E,X)
        & parallel(M,X,A,E)
        & perpendicular(B,C,B,F)
        & sameOrientation(A,B,D,A,F,E)
        & sameOrientation(B,C,D,D,E,F)
        & not_collinear(A,C,D)
        & not_collinear(D,M,X)
        & not_collinear(D,M,Y)
        & not_collinear(E,F,X)
        & not_collinear(E,M,X)
        & not_collinear(M,X,Y)
        & not_equal(A,Z)
        & not_equal(B,F)
        & not_equal(A,E)
        & not_equal(A,M)
        & not_equal(B,C)
        & not_equal(E,X)
        & not_equal(M,X)
        & not_equal(A,B)
        & not_equal(A,F)
        & not_equal(A,C)
        & not_equal(A,D) )
     => ( collinear(Y,B,D) ) ) ).
