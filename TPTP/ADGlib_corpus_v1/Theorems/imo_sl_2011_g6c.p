%------------------------------------------------------------------------------
% File     : imo_sl_2011_g6c (original name: imo_sl_2011_g6c, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2011, G6c
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $K$, $B$, $D$ are collinear; $I$, $B$, $E$ are collinear; $AC = AB$; $E$, $B$, $C$,
%            $D$ are concyclic; $\angle[AB,AE] = \angle[AE,AC]$; $D$ is the midpoint of $AC$. Non-degeneracy:
%            $B$, $C$, $D$ are not collinear, $B \neq I$, $B \neq K$, \ldots (7 in all). Order and
%            orientation: $ABE$ and $AEC$ have the same orientation. Then $\angle[AB,BI] = \angle[BI,BK]$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry imo_sl_2011_g6c
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.973 s (premise-cut version, 2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.496 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 1.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 24.1 s / 7.6 s; tuned 24-strategy portfolio, 24 cores: 5.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   6 main;    7 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, concyclic, fullAngle = ..., midpoint,
%                                      sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = iso_triangle a b c; d = midpoint d a c; e = angle_bisector e b a c,
%            on_circum e b c d; f = on_line f b d, on_circum f a e b; i = intersection_ll i a f b e; k =
%            intersection_ll k c i b d ? eqangle a b b i i b b k
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 91 -> 24.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 11.
fof(imo_sl_2011_g6c,conjecture,
    ! [I,A,B,D,K,E,C] :
      ( ( collinear(K,B,D)
        & collinear(I,B,E)
        & congruent(A,C,A,B)
        & concyclic(E,B,C,D)
        & fullAngle(A,B,A,E) = fullAngle(A,E,A,C)
        & midpoint(D,A,C)
        & sameOrientation(A,B,E,A,E,C)
        & not_collinear(B,C,D)
        & not_equal(B,I)
        & not_equal(B,K)
        & not_equal(D,E)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(A,C) )
     => ( fullAngle(A,B,B,I) = fullAngle(B,I,B,K) ) ) ).
