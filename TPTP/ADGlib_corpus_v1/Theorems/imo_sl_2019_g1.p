%------------------------------------------------------------------------------
% File     : imo_sl_2019_g1 (original name: imo_sl_2019_g1, imo_sl.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2019, G1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $AFG$; $U$ is the circumcenter of $BDF$; $V$ is the
%            circumcenter of $CEG$; $D$, $A$, $B$ are collinear; $E$, $A$, $C$ are collinear; $F$, $B$, $C$
%            are collinear; $G$, $B$, $C$ are collinear; $DO = AO$; $EO = AO$; $FT \perp FU$; $GT \perp GV$.
%            Non-degeneracy: $A$, $F$, $G$ are not collinear, $B$, $D$, $F$ are not collinear, $C$, $E$, $G$
%            are not collinear, \ldots (11 in all). Then $AT \parallel BC$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/imo_sl.txt, entry imo_sl_2019_g1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.492 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.446 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 7.7 s / 17.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 73.5 s.
% Syntax   : Number of points        :   11
%            Number of premises      :   22 (  11 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset imo_sl.txt: Problems gathered and translated by the Harmonic team from IMO's
%            shortlist.
%          : Newclid dataset imo_sl.txt: Collection of 172 problems from old IMO exams or IMO shortlists
%            gathered by the Harmonic and Newclid teams in the past. This was used for a larger benchmark of
%            problems for the new system. The ones that could not be solved by DDAR alone were filtered and
%            added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid statement: a b c = triangle a b c; f = on_line f b c; g = on_line g b c; o = circle o a f
%            g; d = intersection_lc d b o a; e = intersection_lc e c o a; u = circle u b d f; v = circle v c e
%            g; t = on_tline t f u f, on_tline t g v g ? para a t b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 231 -> 55.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 4 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 55 -> 51.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 51 -> 22.
fof(imo_sl_2019_g1,conjecture,
    ! [O,A,F,G,U,B,D,V,C,E,T] :
      ( ( circumcenter(O,A,F,G)
        & circumcenter(U,B,D,F)
        & circumcenter(V,C,E,G)
        & collinear(D,A,B)
        & collinear(E,A,C)
        & collinear(F,B,C)
        & collinear(G,B,C)
        & congruent(D,O,A,O)
        & congruent(E,O,A,O)
        & perpendicular(F,T,F,U)
        & perpendicular(G,T,G,V)
        & not_collinear(A,F,G)
        & not_collinear(B,D,F)
        & not_collinear(C,E,G)
        & not_equal(B,C)
        & not_equal(F,U)
        & not_equal(G,V)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,T)
        & not_equal(F,T)
        & not_equal(G,T) )
     => ( parallel(A,T,B,C) ) ) ).
