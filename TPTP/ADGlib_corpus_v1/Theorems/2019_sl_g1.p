%------------------------------------------------------------------------------
% File     : 2019_sl_g1 (original name: 2019_sl_g1, larger_imo_eval.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : IMO Shortlist 2019, G1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ADE$; $O2$ is the circumcenter of $BDF$; $O3$ is the
%            circumcenter of $CEG$; $D$, $A$, $B$ are collinear; $E$, $A$, $C$ are collinear; $F$, $B$, $C$
%            are collinear; $G$, $B$, $C$ are collinear; $FO = AO$; $GO = AO$; $FO2 \perp FT$; $GO3 \perp GT$.
%            Non-degeneracy: $A$, $D$, $E$ are not collinear, $B$, $D$, $F$ are not collinear, $C$, $E$, $G$
%            are not collinear, \ldots (10 in all). Then $AT \parallel BC$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/larger_imo_eval.txt, entry 2019_sl_g1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.743 s (2026-12-05, after removing unused non-degeneracy/orientation premises).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.703 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 7.8 s / 8.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 82.5 s.
% Syntax   : Number of points        :   11
%            Number of premises      :   21 (  11 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, not_collinear, not_equal,
%                                      parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset larger_imo_eval.txt: Collection of 172 problems from old IMO exams or IMO
%            shortlists gathered by the Harmonic and Newclid teams in the past. This was used for a larger
%            benchmark of problems for the new system. The ones that could not be solved by DDAR alone were
%            filtered and added to the imo_102_requires_aux benchmark for the LLMs.
%          : Newclid dataset larger_imo_eval.txt: Collection of IMO shortlist problems that were part of the
%            new_benchmark_50 from the original Newclid codebase, but with the JGEX formulations made by the
%            Newclid team.
%          : Newclid statement: a b c = triangle a b c; d = on_line d a b; e = on_line e a c; o = circle o a d
%            e; f = on_line f b c, on_circle f o a; g = on_line g b c, on_circle g o a; o2 = circle o2 b d f;
%            o3 = circle o3 c e g; t = on_tline t f f o2, on_tline t g g o3 ? para a t b c
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-12-05 cut to those used by the 24-strategy portfolio proof: 230 -> 60.
%          : 2026-12-05 moved from Unknown/IMO_shortlist to Theorems (proved by the 24-strategy portfolio).
%          : Premises: 2026-12-05 cut further: 7 non-degeneracy/orientation premises unused by the 400 s portfolio proof removed: 60 -> 53.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 53 -> 21.
fof(c_2019_sl_g1,conjecture,
    ! [O,A,D,E,O2,B,F,O3,C,G,T] :
      ( ( circumcenter(O,A,D,E)
        & circumcenter(O2,B,D,F)
        & circumcenter(O3,C,E,G)
        & collinear(D,A,B)
        & collinear(E,A,C)
        & collinear(F,B,C)
        & collinear(G,B,C)
        & congruent(F,O,A,O)
        & congruent(G,O,A,O)
        & perpendicular(F,O2,F,T)
        & perpendicular(G,O3,G,T)
        & not_collinear(A,D,E)
        & not_collinear(B,D,F)
        & not_collinear(C,E,G)
        & not_collinear(A,F,G)
        & not_equal(B,C)
        & not_equal(F,O2)
        & not_equal(G,O3)
        & not_equal(A,T)
        & not_equal(F,T)
        & not_equal(G,T) )
     => ( parallel(A,T,B,C) ) ) ).
