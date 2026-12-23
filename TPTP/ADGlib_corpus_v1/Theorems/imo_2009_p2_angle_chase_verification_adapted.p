%------------------------------------------------------------------------------
% File     : imo_2009_p2_angle_chase_verification_adapted.p (original name: imo_2009_p2_angle_chase_verification, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO 2009, Problem 2 (angle chase verification)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $Q$, $A$, $B$ are collinear; $P$, $A$, $C$ are
%            collinear; $P$, $B$, $K$ are collinear; $Q$, $C$, $L$ are collinear; $Q$, $M$, $P$ are collinear;
%            $BK = KP$; $CL = LQ$; $DM = KL$; $KM = DL$; $MQ = MP$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $B \neq K$, $C \neq L$, \ldots (12 in all). Order and orientation: $DLM$ and $KLM$
%            have the same orientation. Then $\angle[BO,BQ] = \angle[CO,DL]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry imo_2009_p2_angle_chase_verification
%
% Status   : Unknown
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 2.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 197.0 s; tuned 24-strategy portfolio, 24 cores: 21.5 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   24 (  11 main;   12 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, sameOrientation, not_collinear,
%                                      not_equal, fullAngle = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: m l k = triangle m l k; w = circle w m l k; q = on_tline q m w m; p = mirror p
%            q m; b = mirror b p k; c = mirror c q l; a = on_line a b q, on_line a c p; o = circle o a b c; d
%            = eqdistance d l m k, eqdistance d m l k ? eqangle l d c o q b b o
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Adapted: Newclid/AlphaGeometry formulation (constructions, diagram facts as premises),
%            not the original statement; faithful formulation: Unknown/IMO_faithful/imo_2009_p2_faithful.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 35 -> 21.
fof(c_imo_2009_p2_angle_chase_verification_adapted,conjecture,
    ! [O,A,B,C,Q,P,K,L,M,D] :
      ( ( circumcenter(O,A,B,C)
        & collinear(Q,A,B)
        & collinear(P,A,C)
        & collinear(P,B,K)
        & collinear(Q,C,L)
        & collinear(Q,M,P)
        & congruent(B,K,K,P)
        & congruent(C,L,L,Q)
        & congruent(D,M,K,L)
        & congruent(K,M,D,L)
        & congruent(M,Q,M,P)
        & sameOrientation(D,L,M,K,L,M)
        & not_collinear(A,B,C)
        & not_equal(B,K)
        & not_equal(C,L)
        & not_equal(M,P)
        & not_equal(B,P)
        & not_equal(P,Q)
        & not_equal(C,Q)
        & not_equal(B,Q)
        & not_equal(C,P)
        & not_equal(B,O)
        & not_equal(C,O)
        & not_equal(D,L) )
     => ( fullAngle(B,O,B,Q) = fullAngle(C,O,D,L) ) ) ).
