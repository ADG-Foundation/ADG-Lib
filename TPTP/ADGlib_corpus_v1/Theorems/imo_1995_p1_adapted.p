%------------------------------------------------------------------------------
% File     : imo_1995_p1_adapted.p (original name: 1995_p1, imo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 1995, Problem 1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$, $A$, $B$ are collinear; $D$, $A$, $B$ are collinear; $Q$, $A$, $M$ are
%            collinear; $Z$, $B$, $C$ are collinear; $P$, $B$, $N$ are collinear; $P$, $C$, $M$ are collinear;
%            $Q$, $D$, $N$ are collinear; $Y$, $P$, $X$ are collinear; $Z$, $X$, $Y$ are collinear;
%            $AO1 = MO1$; $AO1 = O1X$; $NO2 = BO2$; $O1Y = AO1$; $O2X = BO2$; $O2Y = BO2$; $O1$ is the
%            midpoint of $AC$; $O2$ is the midpoint of $BD$. Non-degeneracy: $A$, $C$, $M$ are not collinear,
%            $A$, $C$, $X$ are not collinear, $A$, $C$, $Y$ are not collinear, \ldots (60 in all). Order and
%            orientation: $BO2X$ and $BO2X$ have the same orientation; \ldots (2 in all). Then $Y$, $Q$, $X$
%            are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
%          : [TWL+24] Trinh, Wu, Le, He, Luong, Solving olympiad geometry without human demonstrations,
%            Nature 625, 2024.
% Source   : [SXF+24] newclid/problems_datasets/imo.txt, entry 1995_p1
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 7.7 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 7.5 s / 14.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 113.8 s.
% Syntax   : Number of points        :   13
%            Number of premises      :   79 (  17 main;   60 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, sameOrientation, not_collinear,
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
%          : Newclid dataset imo.txt: Collection of 172 problems from old IMO exams or IMO shortlists gathered
%            by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of problems
%            for the new system. The ones that could not be solved by DDAR alone were filtered and added to
%            the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b = segment a b; c = on_line c a b; d = on_line d a b; o1 = midpoint o1 a c;
%            o2 = midpoint o2 b d; x = on_circle x o1 a, on_circle x o2 b; y = on_circle y o1 a, on_circle y
%            o2 b; z = on_line z x y, on_line z b c; p = on_line p x y; m = on_circle m o1 a, on_line m c p; n
%            = on_line n b p, on_circle n o2 b; q = on_line q a m, on_line q d n ? coll q x y
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_1995_p1_faithful.
%          : Moved: 2026-12-16 from Unknown/IMO_newclid to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 344 -> 79.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_1995_p1_adapted,conjecture,
    ! [C,A,B,D,Q,M,Z,P,N,Y,X,O1,O2] :
      ( ( collinear(C,A,B)
        & collinear(D,A,B)
        & collinear(Q,A,M)
        & collinear(Z,B,C)
        & collinear(P,B,N)
        & collinear(P,C,M)
        & collinear(Q,D,N)
        & collinear(Y,P,X)
        & collinear(Z,X,Y)
        & congruent(A,O1,M,O1)
        & congruent(A,O1,O1,X)
        & congruent(N,O2,B,O2)
        & congruent(O1,Y,A,O1)
        & congruent(O2,X,B,O2)
        & congruent(O2,Y,B,O2)
        & midpoint(O1,A,C)
        & midpoint(O2,B,D)
        & sameOrientation(B,O2,X,B,O2,X)
        & sameOrientation(O1,O2,X,O1,Y,O2)
        & not_collinear(A,C,M)
        & not_collinear(A,C,X)
        & not_collinear(A,C,Y)
        & not_collinear(A,X,O1)
        & not_collinear(A,Y,O1)
        & not_collinear(B,D,N)
        & not_collinear(B,D,X)
        & not_collinear(B,M,N)
        & not_collinear(B,X,O2)
        & not_collinear(C,X,O1)
        & not_collinear(D,X,O2)
        & not_collinear(D,Y,O2)
        & not_collinear(N,P,Q)
        & not_collinear(Y,O1,O2)
        & not_equal(A,B)
        & not_equal(A,M)
        & not_equal(B,C)
        & not_equal(B,N)
        & not_equal(C,M)
        & not_equal(D,N)
        & not_equal(P,X)
        & not_equal(X,Y)
        & not_equal(A,C)
        & not_equal(A,O1)
        & not_equal(B,D)
        & not_equal(B,O2)
        & not_equal(A,D)
        & not_equal(A,Q)
        & not_equal(A,Y)
        & not_equal(B,X)
        & not_equal(B,Y)
        & not_equal(C,D)
        & not_equal(C,N)
        & not_equal(C,X)
        & not_equal(C,Y)
        & not_equal(C,Z)
        & not_equal(C,O1)
        & not_equal(C,O2)
        & not_equal(D,Y)
        & not_equal(D,O2)
        & not_equal(M,N)
        & not_equal(M,P)
        & not_equal(M,Q)
        & not_equal(M,Y)
        & not_equal(M,O1)
        & not_equal(N,P)
        & not_equal(N,Q)
        & not_equal(N,Y)
        & not_equal(N,O2)
        & not_equal(P,Q)
        & not_equal(P,Y)
        & not_equal(P,Z)
        & not_equal(Q,X)
        & not_equal(X,Z)
        & not_equal(X,O1)
        & not_equal(X,O2)
        & not_equal(Y,Z)
        & not_equal(Y,O1)
        & not_equal(Y,O2)
        & not_equal(O1,O2) )
     => ( collinear(Y,Q,X) ) ) ).
