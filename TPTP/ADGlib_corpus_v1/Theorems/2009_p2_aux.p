%------------------------------------------------------------------------------
% File     : 2009_p2_aux (original name: 2009_p2, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2009, Problem 2, with auxiliary constructions
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $W$ is the circumcenter of $KLM$; $Q$, $A$, $B$ are
%            collinear; $P$, $A$, $C$ are collinear; $P$, $B$, $K$ are collinear; $Q$, $C$, $L$ are collinear;
%            $Q$, $D$, $F$ are collinear; $W$, $E$, $K$ are collinear; $Q$, $M$, $P$ are collinear; $BK = KP$;
%            $CL = LQ$; $DF = DQ$; $DM = KL$; $KM = DL$; $KW = EW$; $MQ = MP$; $MQ \perp MW$. Non-degeneracy:
%            $A$, $B$, $C$ are not collinear, $K$, $L$, $M$ are not collinear, $C$, $F$, $P$ are not
%            collinear, \ldots (52 in all). Order and orientation: $BCO$ and $FOQ$ have the same orientation;
%            \ldots (4 in all). Then $OP = OQ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 2009_p2
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms), 200 s, 48-core server: 23.2 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 16.4 s / 18.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   13
%            Number of premises      :   73 (  17 main;   52 non-degeneracy;    4 order/orientation)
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
%          : Newclid statement: m l k = triangle m l k; w = circle w m l k; q = on_tline q m w m; p = mirror p
%            q m; b = mirror b p k; c = mirror c q l; a = on_line a b q, on_line a c p; o = circle o a b c | d
%            = eqdistance d l m k, eqdistance d m l k; e = mirror e k w; f = mirror f q d ? cong o p o q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/IMO_with_aux_points to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 387 -> 73.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_2009_p2_aux,conjecture,
    ! [O,A,B,C,W,K,L,M,Q,P,D,F,E] :
      ( ( circumcenter(O,A,B,C)
        & circumcenter(W,K,L,M)
        & collinear(Q,A,B)
        & collinear(P,A,C)
        & collinear(P,B,K)
        & collinear(Q,C,L)
        & collinear(Q,D,F)
        & collinear(W,E,K)
        & collinear(Q,M,P)
        & congruent(B,K,K,P)
        & congruent(C,L,L,Q)
        & congruent(D,F,D,Q)
        & congruent(D,M,K,L)
        & congruent(K,M,D,L)
        & congruent(K,W,E,W)
        & congruent(M,Q,M,P)
        & perpendicular(M,Q,M,W)
        & sameOrientation(B,C,O,F,O,Q)
        & sameOrientation(B,O,Q,C,O,F)
        & sameOrientation(C,F,P,K,M,L)
        & sameOrientation(D,K,L,D,K,M)
        & not_collinear(A,B,C)
        & not_collinear(K,L,M)
        & not_collinear(C,F,P)
        & not_collinear(D,K,L)
        & not_collinear(D,K,M)
        & not_collinear(D,L,M)
        & not_collinear(D,M,Q)
        & not_collinear(D,M,W)
        & not_collinear(D,O,Q)
        & not_collinear(E,K,L)
        & not_collinear(F,O,Q)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,K)
        & not_equal(C,L)
        & not_equal(D,F)
        & not_equal(E,K)
        & not_equal(M,P)
        & not_equal(B,Q)
        & not_equal(C,P)
        & not_equal(D,Q)
        & not_equal(K,L)
        & not_equal(K,M)
        & not_equal(K,P)
        & not_equal(K,W)
        & not_equal(L,Q)
        & not_equal(M,Q)
        & not_equal(M,W)
        & not_equal(A,O)
        & not_equal(A,P)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(C,F)
        & not_equal(C,O)
        & not_equal(C,Q)
        & not_equal(D,K)
        & not_equal(D,L)
        & not_equal(D,M)
        & not_equal(D,O)
        & not_equal(D,W)
        & not_equal(E,L)
        & not_equal(E,M)
        & not_equal(E,W)
        & not_equal(F,O)
        & not_equal(F,P)
        & not_equal(F,Q)
        & not_equal(L,M)
        & not_equal(L,W)
        & not_equal(M,O)
        & not_equal(O,Q)
        & not_equal(P,Q) )
     => ( congruent(O,P,O,Q) ) ) ).
