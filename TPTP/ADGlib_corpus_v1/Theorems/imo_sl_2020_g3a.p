%------------------------------------------------------------------------------
% File     : imo_sl_2020_g3a (original name: imo_sl_2020_g3a, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2020, G3a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $BEK$; $K$, $A$, $E$ are collinear; $K$, $B$, $D$ are
%            collinear; $AB = BE$; $BX = AB$; $AX \perp BD$. Non-degeneracy: $B$, $E$, $K$ are not collinear,
%            $A$, $E$, $X$ are not collinear, $B \neq D$, \ldots (5 in all). Then $BO = OX$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2020_g3a
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.093 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.205 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            127.5 s / 183.1 s; 24 / 48 cores: 8.4 s / 3.1 s; tuned 24-strategy portfolio, 24 cores: 3.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   11 (   6 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = eqangle2 d a b c; e = reflect e a b c; f = reflect
%            f a c d; k = intersection_ll k a e b d; l = intersection_ll l a f b d; o = circle o b e k; w =
%            circle w d f l; x = reflect x a b d ? cong o x o b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 236 -> 21; points no longer occurring removed: W, F, L, C.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : A sub-lemma of IMO Shortlist 2020 G3 from the Newclid dataset (goal BO = OX), not the full problem.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 21 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 11.
fof(imo_sl_2020_g3a,conjecture,
    ! [O,B,E,K,D,A,X] :
      ( ( circumcenter(O,B,E,K)
        & collinear(K,A,E)
        & collinear(K,B,D)
        & congruent(A,B,B,E)
        & congruent(B,X,A,B)
        & perpendicular(A,X,B,D)
        & not_collinear(B,E,K)
        & not_collinear(A,E,X)
        & not_equal(B,D)
        & not_equal(A,X)
        & not_equal(K,X) )
     => ( congruent(B,O,O,X) ) ) ).
