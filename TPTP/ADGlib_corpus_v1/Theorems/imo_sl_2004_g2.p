%------------------------------------------------------------------------------
% File     : imo_sl_2004_g2 (original name: imo_sl_2004_g2, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2004, G2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $M$, $A$, $B$ are collinear; $D$, $A$, $C$ are collinear; $G$, $A$, $F$ are
%            collinear; $F$, $B$, $E$ are collinear; $M$, $D$, $F$ are collinear; $BG = BH$; $CO = AO$;
%            $EO = AO$; $GO = AO$; $O$ is the midpoint of $AB$; $AB \perp GH$; $AM \perp DM$; $DE \perp EO$.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $B$, $E$ are not collinear, $A$, $C$, $G$
%            are not collinear, \ldots (19 in all). Order and orientation: $EGO$ and $EGO$ have the same
%            orientation. Then $H$, $C$, $F$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2004_g2
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 104.283 s (2026-12-06, last round of unused non-degeneracy premises removed).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 91.031 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.8 s / 4.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   10
%            Number of premises      :   33 (  13 main;   19 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, perpendicular, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: m d a = r_triangle m d a; b = on_line b a m; o = midpoint o a b; c = on_circle
%            c o a, on_line c a d; e = on_circle e o a, on_dia e o d; f = intersection_ll f b e m d; g =
%            intersection_lc g f o a; h = reflect h g a b ? coll h c f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 179 -> 67.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 6 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 67 -> 61.
%          : Premises: 2026-12-05 cut further (agreed): AG = AH removed, it follows from BG = BH, AB perpendicular to GH and G != H (H is the reflection of G in AB); with the premises unused by the 400 s portfolio proof: 61 -> 55.
%          : Premises: 2026-12-05 cut further: 1 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 55 -> 54.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 54 -> 33.
fof(imo_sl_2004_g2,conjecture,
    ! [M,A,B,D,C,G,F,E,H,O] :
      ( ( collinear(M,A,B)
        & collinear(D,A,C)
        & collinear(G,A,F)
        & collinear(F,B,E)
        & collinear(M,D,F)
        & congruent(B,G,B,H)
        & congruent(C,O,A,O)
        & congruent(E,O,A,O)
        & congruent(G,O,A,O)
        & midpoint(O,A,B)
        & perpendicular(A,B,G,H)
        & perpendicular(A,M,D,M)
        & perpendicular(D,E,E,O)
        & sameOrientation(E,G,O,E,G,O)
        & not_collinear(A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,C,G)
        & not_collinear(A,E,M)
        & not_collinear(C,F,G)
        & not_equal(A,B)
        & not_equal(D,F)
        & not_equal(A,M)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(C,H)
        & not_equal(D,E)
        & not_equal(D,G)
        & not_equal(D,M)
        & not_equal(E,F)
        & not_equal(E,O)
        & not_equal(F,M)
        & not_equal(G,H)
        & not_equal(M,O) )
     => ( collinear(H,C,F) ) ) ).
