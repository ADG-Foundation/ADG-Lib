%------------------------------------------------------------------------------
% File     : imo_sl_2002_g1 (original name: imo_sl_2002_g1, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2002, G1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $U$ is the circumcenter of $BCD$; $W$, $D$, $O$ are collinear; $BO = DO$; $CW = DW$;
%            $AB \perp BO$; $AC \perp CW$. Non-degeneracy: $B$, $C$, $D$ are not collinear, $A$, $B$, $U$ are
%            not collinear, $B \neq O$, \ldots (6 in all). Then $U$, $A$, $B$, $C$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2002_g1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.245 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.154 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 9.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   12 (   6 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, not_collinear,
%                                      not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: o b d = iso_triangle o b d; a = lc_tangent a b o; w = on_line w o d; c x =
%            tangent c x a w d; u = circle u b c d ? cyclic u a b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 93 -> 25; points no longer occurring removed: X.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 25 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 12.
fof(imo_sl_2002_g1,conjecture,
    ! [U,B,C,D,W,O,A] :
      ( ( circumcenter(U,B,C,D)
        & collinear(W,D,O)
        & congruent(B,O,D,O)
        & congruent(C,W,D,W)
        & perpendicular(A,B,B,O)
        & perpendicular(A,C,C,W)
        & not_collinear(B,C,D)
        & not_collinear(A,B,U)
        & not_equal(B,O)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(C,W) )
     => ( (concyclic(U,A,B,C)) ) ) ).
