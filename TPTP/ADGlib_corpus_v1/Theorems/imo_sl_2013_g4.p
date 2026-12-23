%------------------------------------------------------------------------------
% File     : imo_sl_2013_g4 (original name: imo_sl_2013_g4, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2013, G4
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $P$, $A$, $C$ are collinear; $Q$, $A$, $C$ are
%            collinear; $R$, $A$, $D$ are collinear; $Q$, $B$, $D$ are collinear; $BP = DP$; $OR = AO$;
%            $\angle[AB,BP] = \angle[AC,BC]$; $\angle[AB,BQ] = \angle[BC,AC]$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $A$, $B$, $P$ are not collinear, $A$, $B$, $R$ are not collinear, \ldots (13
%            in all). Order and orientation: $ADP$ and $CDP$ have the same orientation. Then $QR = BQ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2013_g4
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 95.061 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 64.556 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 124.1 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   23 (   9 main;   13 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; p = on_line p a c, on_aline p b a b c a; q = on_line q
%            a c, on_aline q b a a c b; d = on_line d b q, on_circle d p b; o = circle o a b c; r =
%            intersection_lc r d o a ? cong q b q r
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 93 -> 43.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 3 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 43 -> 40.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 40 -> 18.
fof(imo_sl_2013_g4,conjecture,
    ! [O,A,B,C,P,Q,R,D] :
      ( ( circumcenter(O,A,B,C)
        & collinear(P,A,C)
        & collinear(Q,A,C)
        & collinear(R,A,D)
        & collinear(Q,B,D)
        & congruent(B,P,D,P)
        & congruent(O,R,A,O)
        & fullAngle(A,B,B,P) = fullAngle(A,C,B,C)
        & fullAngle(A,B,B,Q) = fullAngle(B,C,A,C)
        & sameOrientation(A,D,P,C,D,P)
        & not_collinear(A,B,C)
        & not_collinear(A,B,P)
        & not_collinear(A,B,R)
        & not_collinear(B,Q,R)
        & not_collinear(D,Q,R)
        & not_equal(B,D)
        & not_equal(C,Q)
        & not_equal(C,R)
        & not_equal(A,B)
        & not_equal(B,P)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,Q) )
     => ( congruent(Q,R,B,Q) ) ) ).
