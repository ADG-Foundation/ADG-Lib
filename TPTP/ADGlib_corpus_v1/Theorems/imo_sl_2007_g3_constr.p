%------------------------------------------------------------------------------
% File     : imo_sl_2007_g3_constr (original name: imo_sl_2007_g3_constr, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2007, G3 (constr)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P$, $A$, $C$ are collinear; $P$, $B$, $D$ are collinear; $Q1$, $P$, $Q$ are
%            collinear; $\angle[AQ,DQ] = \angle[CQ,BQ]$; $AD \parallel BC$; $DQ1 \parallel BQ$.
%            Non-degeneracy: $A$, $D$, $P$ are not collinear, $A$, $Q$, $Q1$ are not collinear, $B$, $P$, $Q$
%            are not collinear, \ldots (12 in all). Order and orientation: $APQ1$ and $CPQ$ have the same
%            orientation. Then $\angle[AD,AQ] = \angle[BQ,PQ]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2007_g3_constr
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 76.143 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 60.890 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 56.3 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   19 (   6 main;   12 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., parallel, sameOrientation, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid statement: a q d = triangle a q d; c = free c; b = on_pline b c a d, on_aline b q c d q
%            a; p = intersection_ll p a c b d; q1 = on_pline q1 d b q, on_line q1 p q ? eqangle b q q p d a a
%            q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 64 -> 27.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : The Newclid formulation contains auxiliary points (given by the source, not added by us);
%            an adapted shortlist problem, not a faithful IMO formulation.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 27 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 15.
fof(imo_sl_2007_g3_constr,conjecture,
    ! [P,A,C,B,D,Q1,Q] :
      ( ( collinear(P,A,C)
        & collinear(P,B,D)
        & collinear(Q1,P,Q)
        & fullAngle(A,Q,D,Q) = fullAngle(C,Q,B,Q)
        & parallel(A,D,B,C)
        & parallel(D,Q1,B,Q)
        & sameOrientation(A,P,Q1,C,P,Q)
        & not_collinear(A,D,P)
        & not_collinear(A,Q,Q1)
        & not_collinear(B,P,Q)
        & not_collinear(D,Q,Q1)
        & not_equal(A,D)
        & not_equal(B,Q)
        & not_equal(B,C)
        & not_equal(D,Q1)
        & not_equal(A,Q)
        & not_equal(D,Q)
        & not_equal(C,Q)
        & not_equal(P,Q) )
     => ( fullAngle(A,D,A,Q) = fullAngle(B,Q,P,Q) ) ) ).
