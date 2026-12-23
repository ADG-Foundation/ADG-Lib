%------------------------------------------------------------------------------
% File     : 2010_sl_g1 (original name: 2010_sl_g1, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2010, G1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $F$, $A$, $B$ are collinear; $E$, $A$, $C$ are
%            collinear; $D$, $B$, $C$ are collinear; $Q$, $B$, $P$ are collinear; $Q$, $D$, $F$ are collinear;
%            $P$, $E$, $F$ are collinear; $OP = AO$; $AB \perp CF$; $AC \perp BE$; $AD \perp BC$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $F$, $Q$ are not collinear, $A$, $P$, $Q$
%            are not collinear, \ldots (16 in all). Then $AP = AQ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry 2010_sl_g1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.644 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.537 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 36.4 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   27 (  11 main;   16 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid dataset larger_imo_eval.txt: Collection of IMO shortlist problems that were part of the
%            new_benchmark_50 from the original Newclid codebase, but with the JGEX formulations made by the
%            Newclid team.
%          : Newclid statement: a b c = triangle a b c; d = foot d a b c; e = foot e b a c; f = foot f c a b;
%            o = circle o a b c; p = on_line p e f, on_circle p o a; q = on_line q b p, on_line q d f ? cong a
%            p a q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 128 -> 40.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 40 -> 39.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 39 -> 27.
fof(c_2010_sl_g1,conjecture,
    ! [O,A,B,C,F,E,D,Q,P] :
      ( ( circumcenter(O,A,B,C)
        & collinear(F,A,B)
        & collinear(E,A,C)
        & collinear(D,B,C)
        & collinear(Q,B,P)
        & collinear(Q,D,F)
        & collinear(P,E,F)
        & congruent(O,P,A,O)
        & perpendicular(A,B,C,F)
        & perpendicular(A,C,B,E)
        & perpendicular(A,D,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A,F,Q)
        & not_collinear(A,P,Q)
        & not_collinear(B,C,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,P)
        & not_equal(D,F)
        & not_equal(E,F)
        & not_equal(A,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(F,P) )
     => ( congruent(A,P,A,Q) ) ) ).
