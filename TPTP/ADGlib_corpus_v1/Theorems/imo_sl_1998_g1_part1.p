%------------------------------------------------------------------------------
% File     : imo_sl_1998_g1_part1 (original name: imo_sl_1998_g1_part1, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 1998, G1 (part1)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P$, $B$, $F1$ are collinear; $P$, $D$, $F2$ are collinear; $AP = BP$; $CP = DP$;
%            $D$, $A$, $B$, $C$ are concyclic; $AC \perp BD$; $AF1 \perp BP$; $CF2 \perp DP$. Non-degeneracy:
%            $AB \nparallel CD$, $A$, $B$, $C$ are not collinear, $D \neq F2$, \ldots (12 in all). Then
%            $\frac{AF1}{CF2} = \frac{DP}{BP}$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_1998_g1_part1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 106.049 s (2026-12-06, last round of unused non-degeneracy premises removed).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 106.653 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 10.2 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   20 (   8 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, concyclic, perpendicular, not_parallel, not_collinear,
%                                      not_equal, ratio = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = on_circum d a b c, on_tline d b a c; p = on_bline
%            p a b, on_bline p c d; f1 = foot f1 a b p; f2 = foot f2 c d p ? eqratio a f1 c f2 d p b p
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 64 -> 31.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 3 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 31 -> 28.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 28 -> 27.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 27 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 20.
fof(imo_sl_1998_g1_part1,conjecture,
    ! [P,B,F1,D,F2,A,C] :
      ( ( collinear(P,B,F1)
        & collinear(P,D,F2)
        & congruent(A,P,B,P)
        & congruent(C,P,D,P)
        & concyclic(D,A,B,C)
        & perpendicular(A,C,B,D)
        & perpendicular(A,F1,B,P)
        & perpendicular(C,F2,D,P)
        & not_parallel(A,B,C,D)
        & not_collinear(A,B,C)
        & not_equal(D,F2)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(A,F1)
        & not_equal(B,D)
        & not_equal(B,P)
        & not_equal(C,F2)
        & not_equal(D,P)
        & not_equal(P,F1)
        & not_equal(P,F2) )
     => ( ratio(length(A,F1),length(C,F2)) = ratio(length(D,P),length(B,P)) ) ) ).
