%------------------------------------------------------------------------------
% File     : imo_2004_p1_adapted.p (original name: 2004_p1, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2004, Problem 1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $BMR$; $O2$ is the circumcenter of $CNR$; $M$, $A$, $B$
%            are collinear; $N$, $A$, $C$ are collinear; $BO = MO$; $NO = BO$; $O1P = O1R$; $O2P = O2R$;
%            $\angle[AB,AR] = \angle[AR,AC]$; $\angle[MO,OR] = \angle[OR,NO]$; $O$ is the midpoint of $BC$.
%            Non-degeneracy: $AR$ is not perpendicular to $MN$, $B$, $M$, $R$ are not collinear, $C$, $N$, $R$
%            are not collinear, \ldots (36 in all). Order and orientation: $MOR$ and $NRO$ have the same
%            orientation. Then $P$, $B$, $C$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2004_p1
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 2.3 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.0 s / 3.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 141.8 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   48 (  11 main;   36 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., midpoint,
%                                      sameOrientation, not_perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo.txt: Collection of IMO problems gathered for the different benchmarks,
%            notably containing the original imo_ag_30 benchmark from AlphaGeometry. For the problems in the
%            imo_ag_30 with aux constructions. They were either taken from the original paper (including
%            2019_2 suggested by humans), from Newclid's paper (2008_p1b, which contains 2008_p1a,
%            reformulated and suggested by humans), and different points for 2020_p1 suggested by Harmonic's
%            LLM (for a different formulation of the problem: imo_sl_2020_g2) as we could not reproduce the
%            proof in AG's paper.
%          : Newclid statement: a b c = triangle a b c; o = midpoint o b c; m = on_circle m o b, on_line m a
%            b; n = on_circle n o b, on_line n a c; r = angle_bisector r b a c, angle_bisector r m o n; o1 =
%            circle o1 b m r; o2 = circle o2 c n r; p = on_circle p o1 r, on_circle p o2 r | k = on_bline k m
%            n; l = eqdistance l k k a, eqdistance l o o a ? coll p b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2004_p1_1_faithful, imo_2004_p1_2_faithful.
%          : Moved: 2026-12-16 from Unknown/IMO_newclid to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 176 -> 48.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_2004_p1_adapted,conjecture,
    ! [O1,B,M,R,O2,C,N,A,O,P] :
      ( ( circumcenter(O1,B,M,R)
        & circumcenter(O2,C,N,R)
        & collinear(M,A,B)
        & collinear(N,A,C)
        & congruent(B,O,M,O)
        & congruent(N,O,B,O)
        & congruent(O1,P,O1,R)
        & congruent(O2,P,O2,R)
        & fullAngle(A,B,A,R) = fullAngle(A,R,A,C)
        & fullAngle(M,O,O,R) = fullAngle(O,R,N,O)
        & midpoint(O,B,C)
        & sameOrientation(M,O,R,N,R,O)
        & not_perpendicular(A,R,M,N)
        & not_collinear(B,M,R)
        & not_collinear(C,N,R)
        & not_collinear(A,M,N)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(O1,R)
        & not_equal(O2,R)
        & not_equal(A,M)
        & not_equal(A,N)
        & not_equal(A,R)
        & not_equal(B,M)
        & not_equal(B,P)
        & not_equal(B,O1)
        & not_equal(C,N)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,O2)
        & not_equal(M,N)
        & not_equal(M,O)
        & not_equal(M,P)
        & not_equal(M,R)
        & not_equal(M,O1)
        & not_equal(N,O)
        & not_equal(N,P)
        & not_equal(N,R)
        & not_equal(N,O2)
        & not_equal(O,R)
        & not_equal(O,O1)
        & not_equal(O,O2)
        & not_equal(P,R)
        & not_equal(P,O1)
        & not_equal(P,O2)
        & not_equal(O1,O2) )
     => ( collinear(P,B,C) ) ) ).
