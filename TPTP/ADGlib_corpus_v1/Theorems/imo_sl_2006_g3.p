%------------------------------------------------------------------------------
% File     : imo_sl_2006_g3 (original name: imo_sl_2006_g3, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2006, G3
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P$, $A$, $M$ are collinear; $P$, $B$, $D$ are collinear; $M$, $C$, $D$ are
%            collinear; $P$, $C$, $E$ are collinear; $\angle[AB,AC] = \angle[AC,AD]$;
%            $\angle[AB,BC] = \angle[AC,CD]$; $\angle[AC,AD] = \angle[AD,AE]$;
%            $\angle[AC,CD] = \angle[AD,DE]$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $C$, $M$
%            are not collinear, $A$, $D$, $M$ are not collinear, \ldots (15 in all). Order and orientation:
%            $ABD$ and $ACE$ have the same orientation. Then $CM = DM$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2006_g3
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 220.385 s (2026-12-05, after the second removal of unused non-degeneracy premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 230.447 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 131.2 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   24 (   8 main;   15 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., sameOrientation, not_collinear,
%                                      not_equal, congruent
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = on_aline d a c c a b, on_aline d c a c b a; e =
%            on_aline e a d d a c, on_aline e d a d c a; p = intersection_ll p b d c e; m = intersection_ll m
%            a p c d ? cong c m m d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 70 -> 36.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 2 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 36 -> 34.
%          : Premises: 2026-12-05 cut further: 2 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 34 -> 32.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 32 -> 17.
fof(imo_sl_2006_g3,conjecture,
    ! [P,A,M,B,D,C,E] :
      ( ( collinear(P,A,M)
        & collinear(P,B,D)
        & collinear(M,C,D)
        & collinear(P,C,E)
        & fullAngle(A,B,A,C) = fullAngle(A,C,A,D)
        & fullAngle(A,B,B,C) = fullAngle(A,C,C,D)
        & fullAngle(A,C,A,D) = fullAngle(A,D,A,E)
        & fullAngle(A,C,C,D) = fullAngle(A,D,D,E)
        & sameOrientation(A,B,D,A,C,E)
        & not_collinear(A,B,C)
        & not_collinear(A,C,M)
        & not_collinear(A,D,M)
        & not_collinear(A,D,P)
        & not_collinear(C,D,E)
        & not_equal(B,P)
        & not_equal(C,P)
        & not_equal(M,P)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(A,E)
        & not_equal(D,E) )
     => ( congruent(C,M,D,M) ) ) ).
