%------------------------------------------------------------------------------
% File     : examples_complete2_006_complete_003_6_GDD_FULL_more_E022-11.gex (original name: examples/complete2/006/complete_003_6_GDD_FULL_more_E022-11.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_more_E022-11 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $G$, $A$, $C$ are collinear; $G$, $D$, $F$ are collinear; $AD = BD$; $CD = BD$;
%            $AB \perp DF$; $BD \perp BE$; $CD \perp CE$. Non-degeneracy: $A$, $B$, $C$ are not collinear,
%            $B$, $C$, $G$ are not collinear, $B$, $E$, $G$ are not collinear, \ldots (11 in all). Then
%            $AB \parallel EG$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/006/complete_003_6_GDD_FULL_more_E022-11.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 19.844 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.380 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 9.365 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.329 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.330 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.837 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.746 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 163.7 s / 46.1 s; tuned 24-strategy portfolio, 24 cores: 7.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   18 (   7 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, not_collinear, not_equal, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = circumcenter d a b c; f = foot f d a b; e =
%            on_tline e c c d, on_tline e b b d; g = on_line g d f, on_line g a c ? para g e a b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 120
%            most used axioms: 64 -> 27; proved again with the full ADGlib (33.104 s). Cutting premises makes
%            the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 27 -> 26.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 26 -> 22.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 16.
fof(examples_complete2_006_complete_003_6_gdd_full_more_e022_11_gex,conjecture,
    ! [F,A,B,G,C,D,E] :
      ( ( collinear(G,A,C)
        & collinear(G,D,F)
        & congruent(A,D,B,D)
        & congruent(C,D,B,D)
        & perpendicular(A,B,D,F)
        & perpendicular(B,D,B,E)
        & perpendicular(C,D,C,E)
        & not_collinear(A,B,C)
        & not_collinear(B,C,G)
        & not_collinear(B,E,G)
        & not_equal(A,B)
        & not_equal(D,F)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,G)
        & not_equal(B,E)
        & not_equal(E,G) )
     => ( parallel(A,B,E,G) ) ) ).
