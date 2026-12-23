%------------------------------------------------------------------------------
% File     : imo_sl_2000_g2 (original name: imo_sl_2000_g2, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2000, G2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $C$ are collinear; $P$, $A$, $N$ are collinear; $E$, $B$, $D$ are
%            collinear; $Q$, $B$, $N$ are collinear; $P$, $C$, $D$ are collinear; $Q$, $C$, $D$ are collinear;
%            $AG1 = CG1$; $BG2 = DG2$; $G1M = AG1$; $G1N = AG1$; $G2M = BG2$; $G2N = BG2$; $AB \parallel DM$;
%            $CM \parallel AB$; $AB \perp AG1$; $AB \perp BG2$. Non-degeneracy: $A$, $C$, $N$ are not
%            collinear, $A$, $E$, $N$ are not collinear, $B$, $D$, $M$ are not collinear, \ldots (17 in all).
%            Then $EP = EQ$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2000_g2
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 19.441 s (2026-12-06, last round of unused non-degeneracy premises removed).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 19.206 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.4 s / 3.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   11
%            Number of premises      :   33 (  16 main;   17 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, parallel, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b = segment a b; g1 = on_tline g1 a a b; g2 = on_tline g2 b b a; m =
%            on_circle m g1 a, on_circle m g2 b; n = on_circle n g1 a, on_circle n g2 b; c = on_pline c m a b,
%            on_circle c g1 a; d = on_pline d m a b, on_circle d g2 b; e = on_line e a c, on_line e b d; p =
%            on_line p a n, on_line p c d; q = on_line q b n, on_line q c d ? cong e p e q
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 233 -> 66.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 5 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 66 -> 61.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 61 -> 60.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 60 -> 59.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 59 -> 33.
fof(imo_sl_2000_g2,conjecture,
    ! [E,A,C,P,N,B,D,Q,G1,G2,M] :
      ( ( collinear(E,A,C)
        & collinear(P,A,N)
        & collinear(E,B,D)
        & collinear(Q,B,N)
        & collinear(P,C,D)
        & collinear(Q,C,D)
        & congruent(A,G1,C,G1)
        & congruent(B,G2,D,G2)
        & congruent(G1,M,A,G1)
        & congruent(G1,N,A,G1)
        & congruent(G2,M,B,G2)
        & congruent(G2,N,B,G2)
        & parallel(A,B,D,M)
        & parallel(C,M,A,B)
        & perpendicular(A,B,A,G1)
        & perpendicular(A,B,B,G2)
        & not_collinear(A,C,N)
        & not_collinear(A,E,N)
        & not_collinear(B,D,M)
        & not_collinear(C,M,N)
        & not_collinear(C,N,Q)
        & not_collinear(D,N,P)
        & not_collinear(E,P,Q)
        & not_equal(B,N)
        & not_equal(C,D)
        & not_equal(A,B)
        & not_equal(A,G1)
        & not_equal(B,G2)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(C,M)
        & not_equal(D,E)
        & not_equal(D,M) )
     => ( congruent(E,P,E,Q) ) ) ).
