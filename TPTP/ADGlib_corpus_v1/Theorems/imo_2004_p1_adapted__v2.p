%------------------------------------------------------------------------------
% File     : imo_2004_p1_adapted__v2.p (original name: imo_2004_p1, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2004, Problem 1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $BMR$; $O2$ is the circumcenter of $CNR$; $M$, $A$, $B$
%            are collinear; $N$, $A$, $C$ are collinear; $AK = KL$; $BO = MO$; $KN = KM$; $LO = AO$;
%            $NO = BO$; $O1P = O1R$; $O2P = O2R$; $\angle[AB,AR] = \angle[AR,AC]$;
%            $\angle[MO,OR] = \angle[OR,NO]$; $O$ is the midpoint of $BC$. Non-degeneracy: $AR$ is not
%            perpendicular to $MN$, $B$, $M$, $R$ are not collinear, $C$, $N$, $R$ are not collinear, \ldots
%            (33 in all). Order and orientation: $MOR$ and $NRO$ have the same orientation. Then $P$, $B$, $C$
%            are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry imo_2004_p1
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 6.6 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.9 s / 2.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 128.1 s; tuned 24-strategy portfolio, 24 cores: 182.8 s.
% Syntax   : Number of points        :   12
%            Number of premises      :   48 (  14 main;   33 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., midpoint,
%                                      sameOrientation, not_perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c = triangle a b c; o = midpoint o b c; m = on_circle m o b, on_line m a
%            b; n = on_circle n o b, on_line n a c; r = angle_bisector r b a c, angle_bisector r m o n; o1 =
%            circle o1 b m r; o2 = circle o2 c n r; p = on_circle p o1 r, on_circle p o2 r; k = on_bline k m
%            n; l = eqdistance l k k a, eqdistance l o o a ? coll p b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2004_p1_1_faithful, imo_2004_p1_2_faithful.
%          : Moved: 2026-12-16 from Unknown/IMO_newclid to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 299 -> 48.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_imo_2004_p1_adapted__v2,conjecture,
    ! [O1,B,M,R,O2,C,N,A,K,L,O,P] :
      ( ( circumcenter(O1,B,M,R)
        & circumcenter(O2,C,N,R)
        & collinear(M,A,B)
        & collinear(N,A,C)
        & congruent(A,K,K,L)
        & congruent(B,O,M,O)
        & congruent(K,N,K,M)
        & congruent(L,O,A,O)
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
        & not_equal(M,N)
        & not_equal(O1,R)
        & not_equal(O2,R)
        & not_equal(A,M)
        & not_equal(A,N)
        & not_equal(A,R)
        & not_equal(B,M)
        & not_equal(B,P)
        & not_equal(B,O1)
        & not_equal(C,N)
        & not_equal(C,P)
        & not_equal(C,O2)
        & not_equal(M,O)
        & not_equal(M,P)
        & not_equal(M,R)
        & not_equal(M,O1)
        & not_equal(N,O)
        & not_equal(N,P)
        & not_equal(N,R)
        & not_equal(N,O2)
        & not_equal(O,R)
        & not_equal(P,R)
        & not_equal(P,O1)
        & not_equal(P,O2)
        & not_equal(O1,O2) )
     => ( collinear(P,B,C) ) ) ).
