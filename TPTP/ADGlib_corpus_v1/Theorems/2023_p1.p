%------------------------------------------------------------------------------
% File     : 2023_p1 (original name: 2023_p1, usamo.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : USAMO 2023, Problem 1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABP$; $P$, $A$, $M$ are collinear; $Q$, $B$, $C$ are
%            collinear; $OQ = AO$; $M$ is the midpoint of $BC$; $N$ is the midpoint of $AQ$; $AM \perp CP$.
%            Non-degeneracy: $A$, $B$, $P$ are not collinear, $A$, $M$, $Q$ are not collinear, $A \neq M$,
%            \ldots (18 in all). Order and orientation: $AMN$ and $BPC$ have the same orientation. Then
%            $CN = BN$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/usamo.txt, entry 2023_p1
%
% Status   : Theorem
% Proved   : ADGlibProver (Larus/geo core, Tarski2IMO da0f4ab9, default strategy), 40 s, one core: 18.3 s;
%            the proof is checked by Rocq from Tarski's axioms (2026-12-16).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.7 s / 2.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 92.0 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   26 (   7 main;   18 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, midpoint, perpendicular,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset usamo.txt: Collection of problems from the USAMO that were used to build
%            different benchmarks for Newclid.
%          : Newclid statement: a b c = triangle a b c; m = midpoint m b c; p = foot p c a m; o = circle o a b
%            p; q = on_line q b c, on_circle q o a; n = midpoint n a q ? cong n b n c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 91 -> 32. Cutting premises makes the conjecture stronger.
%          : 2026-11-25 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 32 -> 29.
%          : Moved: 2026-12-16 from Unknown/vampire_proved_in_parts to Theorems: proved by ADGlibProver (see the Proved line).
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 29 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
fof(c_2023_p1,conjecture,
    ! [O,A,B,P,M,Q,C,N] :
      ( ( circumcenter(O,A,B,P)
        & collinear(P,A,M)
        & collinear(Q,B,C)
        & congruent(O,Q,A,O)
        & midpoint(M,B,C)
        & midpoint(N,A,Q)
        & perpendicular(A,M,C,P)
        & sameOrientation(A,M,N,B,P,C)
        & not_collinear(A,B,P)
        & not_collinear(A,M,Q)
        & not_equal(A,M)
        & not_equal(B,C)
        & not_equal(A,Q)
        & not_equal(A,N)
        & not_equal(A,P)
        & not_equal(B,M)
        & not_equal(B,P)
        & not_equal(B,Q)
        & not_equal(C,M)
        & not_equal(C,P)
        & not_equal(C,Q)
        & not_equal(M,N)
        & not_equal(M,P)
        & not_equal(M,Q)
        & not_equal(N,Q)
        & not_equal(P,Q) )
     => ( congruent(C,N,B,N) ) ) ).
