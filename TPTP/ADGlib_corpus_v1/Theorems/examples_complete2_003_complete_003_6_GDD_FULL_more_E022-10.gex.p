%------------------------------------------------------------------------------
% File     : examples_complete2_003_complete_003_6_GDD_FULL_more_E022-10.gex (original name: examples/complete2/003/complete_003_6_GDD_FULL_more_E022-10.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_more_E022-10 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $B$, $D$ are collinear; $F$, $C$, $E$ are collinear; $AB = AE$; $AC = AB$;
%            $AD = AB$; $BG = FG$; $FG = EG$; $FG \perp FH$. Non-degeneracy: $B$, $E$, $F$ are not collinear,
%            $B$, $C$, $D$ are not collinear, $B$, $C$, $E$ are not collinear, \ldots (7 in all). Then
%            $FH \parallel CD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/003/complete_003_6_GDD_FULL_more_E022-10.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 14.185 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.708 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 13.375 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.614 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.511 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.562 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.509 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.8 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 15.2 s / 7.8 s; tuned 24-strategy portfolio, 24 cores: 6.5 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   15 (   8 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, not_collinear, not_equal, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_circle c a b; e = on_circle e a b; d = on_circle d a
%            b; f = on_line f c e, on_line f b d; g = circumcenter g e f b; h = on_tline h f f g ? para h f c
%            d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 premises cut 97 -> 27.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 27 -> 26.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 26 -> 25.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 14.
fof(examples_complete2_003_complete_003_6_gdd_full_more_e022_10_gex,conjecture,
    ! [F,B,D,C,E,A,G,H] :
      ( ( collinear(F,B,D)
        & collinear(F,C,E)
        & congruent(A,B,A,E)
        & congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & congruent(B,G,F,G)
        & congruent(F,G,E,G)
        & perpendicular(F,G,F,H)
        & not_collinear(B,E,F)
        & not_collinear(B,C,D)
        & not_collinear(B,C,E)
        & not_equal(A,B)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(C,D) )
     => ( parallel(F,H,C,D) ) ) ).
