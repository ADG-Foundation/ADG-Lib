%------------------------------------------------------------------------------
% File     : imo_sl_2020_g3b (original name: imo_sl_2020_g3b, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2020, G3b
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $W$ is the circumcenter of $DFL$; $L$, $A$, $F$ are collinear; $L$, $B$, $D$ are
%            collinear; $DF = AD$; $DX = AD$; $AX \perp BD$. Non-degeneracy: $D$, $F$, $L$ are not collinear,
%            $A$, $F$, $X$ are not collinear, $B \neq D$, \ldots (5 in all). Then $WX = DW$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2020_g3b
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.145 s (2026-12-05, after removing a redundant main premise).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.105 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            127.6 s / not proved; 24 / 48 cores: 10.3 s / 3.0 s; tuned 24-strategy portfolio, 24 cores: 2.9 s.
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
%            circle w d f l; x = reflect x a b d ? cong w x w d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 236 -> 24; points no longer occurring removed: O, E, C.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : A sub-lemma of IMO Shortlist 2020 G3 from the Newclid dataset (goal WX = DW), not the full problem.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 24 -> 23.
%          : Premises: 2026-12-05 cut further (agreed): K, on line BD and occurring nowhere else (it belongs to circle BEK of G3a), removed; with the premises unused by the 400 s portfolio proof: 23 -> 20; points no longer occurring removed: K.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 11.
fof(imo_sl_2020_g3b,conjecture,
    ! [B,W,D,F,L,A,X] :
      ( ( circumcenter(W,D,F,L)
        & collinear(L,A,F)
        & collinear(L,B,D)
        & congruent(D,F,A,D)
        & congruent(D,X,A,D)
        & perpendicular(A,X,B,D)
        & not_collinear(D,F,L)
        & not_collinear(A,F,X)
        & not_equal(B,D)
        & not_equal(A,X)
        & not_equal(L,X) )
     => ( congruent(W,X,D,W) ) ) ).
