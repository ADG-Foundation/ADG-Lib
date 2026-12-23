%------------------------------------------------------------------------------
% File     : imo_sl_2021_g1 (original name: imo_sl_2021_g1, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2021, G1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ACD$; $W$ is the circumcenter of $APQ$; $P$, $A$, $B$ are
%            collinear; $X$, $A$, $Q$ are collinear; $X$, $C$, $D$ are collinear; $R$, $C$, $P$ are collinear;
%            $Q$, $D$, $P$ are collinear; $AC = BC$; $AD = BC$; $OQ = AO$; $RW = AW$; $AB \parallel CD$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $P$, $Q$ are not collinear, $C$, $Q$, $X$
%            are not collinear, \ldots (14 in all). Then $X$, $B$, $R$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2021_g1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.642 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.139 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.9 s / 2.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   26 (  12 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, parallel, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: c a b = iso_triangle c a b; d = parallelogram d a b c; p = on_line p a b; o =
%            circle o a c d; q = on_line q p d, on_circle q o a; w = circle w a p q; r = on_line r p c,
%            on_circle r w a; x = on_line x c d, on_line x a q ? coll x b r
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 178 -> 53.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 2 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 53 -> 51.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 51 -> 26.
fof(imo_sl_2021_g1,conjecture,
    ! [O,A,C,D,W,P,Q,B,X,R] :
      ( ( circumcenter(O,A,C,D)
        & circumcenter(W,A,P,Q)
        & collinear(P,A,B)
        & collinear(X,A,Q)
        & collinear(X,C,D)
        & collinear(R,C,P)
        & collinear(Q,D,P)
        & congruent(A,C,B,C)
        & congruent(A,D,B,C)
        & congruent(O,Q,A,O)
        & congruent(R,W,A,W)
        & parallel(A,B,C,D)
        & not_collinear(A,B,C)
        & not_collinear(A,P,Q)
        & not_collinear(C,Q,X)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(A,D)
        & not_equal(A,R)
        & not_equal(B,C)
        & not_equal(B,R)
        & not_equal(C,R)
        & not_equal(D,Q)
        & not_equal(P,R)
        & not_equal(Q,R)
        & not_equal(R,X) )
     => ( collinear(X,B,R) ) ) ).
