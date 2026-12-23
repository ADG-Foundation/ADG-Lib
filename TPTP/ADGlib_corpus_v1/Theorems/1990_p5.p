%------------------------------------------------------------------------------
% File     : 1990_p5 (original name: 1990_p5, usamo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : USAMO 1990, Problem 5
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C1$, $A$, $B$ are collinear; $C$, $A$, $B1$ are collinear; $P$, $B$, $B1$ are
%            collinear; $Q$, $B$, $B1$ are collinear; $M$, $C$, $C1$ are collinear; $N$, $C$, $C1$ are
%            collinear; $MO = AO$; $NO = AO$; $O2P = AO2$; $O2Q = AO2$; $O$ is the midpoint of $AB$; $O2$ is
%            the midpoint of $AC$; $AB \perp CC1$; $AC \perp BB1$. Non-degeneracy: $A$, $B$, $M$ are not
%            collinear, $A$, $B$, $N$ are not collinear, $A$, $B$, $B1$ are not collinear, \ldots (86 in all).
%            Order and orientation: $AB1M$ and $B1CN$ have the same orientation; \ldots (2 in all). Then $Q$,
%            $M$, $N$, $P$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/usamo.txt, entry 1990_p5
%
% Status   : Theorem
% Proved   : Larus/geo (larus -egeo; Larus 82d3d2c9 + ADGlib renames, all axioms, then SInE -e3 in the remaining time), 200 s, 48-core server: 176.6 s;
%            the proofs are checked by Rocq 9.3 (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 130.0 s / 127.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :  102 (  14 main;   86 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, perpendicular, sameOrientation,
%                                      not_collinear, not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset usamo.txt: Collection of problems from the USAMO that were used to build
%            different benchmarks for Newclid.
%          : Newclid statement: a b c = triangle a b c; o = midpoint o a b; c1 = foot c1 c a b; m = on_circle
%            m o a, on_line m c c1; n = on_circle n o a, on_line n c c1; o2 = midpoint o2 a c; b1 = foot b1 b
%            a c; p = on_circle p o2 a, on_line p b b1; q = on_circle q o2 a, on_line q b b1 ? cyclic m n p q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Moved: 2026-12-16 from Unknown/newclid_proved_vampire_failed to Theorems: proved by Larus/geo (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 231 -> 102.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

fof(c_1990_p5,conjecture,
    ! [C1,A,B,C,B1,P,Q,M,N,O,O2] :
      ( ( collinear(C1,A,B)
        & collinear(C,A,B1)
        & collinear(P,B,B1)
        & collinear(Q,B,B1)
        & collinear(M,C,C1)
        & collinear(N,C,C1)
        & congruent(M,O,A,O)
        & congruent(N,O,A,O)
        & congruent(O2,P,A,O2)
        & congruent(O2,Q,A,O2)
        & midpoint(O,A,B)
        & midpoint(O2,A,C)
        & perpendicular(A,B,C,C1)
        & perpendicular(A,C,B,B1)
        & sameOrientation(A,B1,M,B1,C,N)
        & sameOrientation(O2,P,Q,O2,P,Q)
        & not_collinear(A,B,M)
        & not_collinear(A,B,N)
        & not_collinear(A,B,B1)
        & not_collinear(A,C,M)
        & not_collinear(A,C,N)
        & not_collinear(A,C,P)
        & not_collinear(A,C,Q)
        & not_collinear(A,C,C1)
        & not_collinear(A,M,O)
        & not_collinear(A,M,P)
        & not_collinear(A,M,B1)
        & not_collinear(A,M,C1)
        & not_collinear(A,N,B1)
        & not_collinear(A,P,B1)
        & not_collinear(A,P,C1)
        & not_collinear(A,Q,B1)
        & not_collinear(A,Q,C1)
        & not_collinear(B,M,O)
        & not_collinear(B,M,B1)
        & not_collinear(B,M,C1)
        & not_collinear(B,N,C1)
        & not_collinear(B,P,C1)
        & not_collinear(B,Q,C1)
        & not_collinear(C,M,B1)
        & not_collinear(C,N,B1)
        & not_collinear(C,P,B1)
        & not_collinear(C,P,C1)
        & not_collinear(C,P,O2)
        & not_collinear(M,N,O)
        & not_collinear(M,N,P)
        & not_collinear(M,N,B1)
        & not_collinear(P,Q,C1)
        & not_equal(A,B)
        & not_equal(A,B1)
        & not_equal(B,B1)
        & not_equal(C,C1)
        & not_equal(A,C)
        & not_equal(A,O)
        & not_equal(A,O2)
        & not_equal(A,M)
        & not_equal(A,N)
        & not_equal(A,P)
        & not_equal(A,Q)
        & not_equal(A,C1)
        & not_equal(B,C)
        & not_equal(B,M)
        & not_equal(B,N)
        & not_equal(B,O)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(B,C1)
        & not_equal(B,O2)
        & not_equal(C,M)
        & not_equal(C,N)
        & not_equal(C,O)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(C,B1)
        & not_equal(C,O2)
        & not_equal(M,N)
        & not_equal(M,O)
        & not_equal(M,P)
        & not_equal(M,Q)
        & not_equal(M,B1)
        & not_equal(M,C1)
        & not_equal(M,O2)
        & not_equal(N,O)
        & not_equal(N,P)
        & not_equal(N,Q)
        & not_equal(N,B1)
        & not_equal(N,C1)
        & not_equal(N,O2)
        & not_equal(O,P)
        & not_equal(O,Q)
        & not_equal(O,B1)
        & not_equal(O,C1)
        & not_equal(O,O2)
        & not_equal(P,Q)
        & not_equal(P,B1)
        & not_equal(P,C1)
        & not_equal(P,O2)
        & not_equal(Q,B1)
        & not_equal(Q,C1)
        & not_equal(Q,O2)
        & not_equal(B1,O2)
        & not_equal(C1,O2) )
     => ( (concyclic(Q,M,N,P)) ) ) ).
