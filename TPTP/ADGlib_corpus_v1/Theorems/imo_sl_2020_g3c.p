%------------------------------------------------------------------------------
% File     : imo_sl_2020_g3c (original name: imo_sl_2020_g3c, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2020, G3c
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $BEK$; $W$ is the circumcenter of $DFL$; $K$, $A$, $E$ are
%            collinear; $L$, $A$, $F$ are collinear; $K$, $B$, $D$ are collinear; $L$, $B$, $D$ are collinear;
%            $AB = BE$; $BX = AB$; $DF = AD$; $DX = AD$; $\angle[AB,AD] = \angle[CD,BC]$; $AE \perp BC$;
%            $AF \perp CD$. Non-degeneracy: $B$, $E$, $K$ are not collinear, $D$, $F$, $L$ are not collinear,
%            $A$, $E$, $X$ are not collinear, \ldots (12 in all). Then $X$, $O$, $W$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2020_g3c
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 11.938 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 12.204 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.0 s / 3.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 96.6 s.
% Syntax   : Number of points        :   11
%            Number of premises      :   25 (  13 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, fullAngle = ..., perpendicular,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; d = eqangle2 d a b c; e = reflect e a b c; f = reflect
%            f a c d; k = intersection_ll k a e b d; l = intersection_ll l a f b d; o = circle o b e k; w =
%            circle w d f l; x = reflect x a b d ? coll o w x
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 239 -> 58.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 4 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 58 -> 54.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 54 -> 23.
fof(imo_sl_2020_g3c,conjecture,
    ! [O,B,E,K,W,D,F,L,A,C,X] :
      ( ( circumcenter(O,B,E,K)
        & circumcenter(W,D,F,L)
        & collinear(K,A,E)
        & collinear(L,A,F)
        & collinear(K,B,D)
        & collinear(L,B,D)
        & congruent(A,B,B,E)
        & congruent(B,X,A,B)
        & congruent(D,F,A,D)
        & congruent(D,X,A,D)
        & fullAngle(A,B,A,D) = fullAngle(C,D,B,C)
        & perpendicular(A,E,B,C)
        & perpendicular(A,F,C,D)
        & not_collinear(B,E,K)
        & not_collinear(D,F,L)
        & not_collinear(A,E,X)
        & not_collinear(B,K,X)
        & not_collinear(F,L,X)
        & not_equal(A,E)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(A,B)
        & not_equal(A,D) )
     => ( collinear(X,O,W) ) ) ).
