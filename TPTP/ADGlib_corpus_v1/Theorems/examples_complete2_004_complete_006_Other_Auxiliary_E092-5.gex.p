%------------------------------------------------------------------------------
% File     : examples_complete2_004_complete_006_Other_Auxiliary_E092-5.gex (original name: examples/complete2/004/complete_006_Other_Auxiliary_E092-5.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other_Auxiliary_E092-5 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $E$ are collinear; $G$, $B$, $F$ are collinear; $H$, $C$, $G$ are
%            collinear; $H$, $D$, $E$ are collinear; $AB = CD$; $\angle[AB,AE] = \angle[AE,AD]$;
%            $AB \parallel CD$; $AE \perp BF$; $AE \perp DE$; $BF \perp CG$. Non-degeneracy: $A$, $B$, $F$ are
%            not collinear, $E$, $F$, $H$ are not collinear, $A \neq E$, \ldots (13 in all). Order and
%            orientation: $ADE$ and $EFG$ have the same orientation; \ldots (2 in all). Then
%            $AB \parallel EG$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/004/complete_006_Other_Auxiliary_E092-5.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 174.916 s, urr 42.507 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 105.186 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 108.199 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 155.227 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 126.814 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 116.122 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 88.325 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 87.9 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   25 (  10 main;   13 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., parallel, perpendicular,
%                                      sameOrientation, sameBetweenness, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = parallelogram d a b c; e = angle_bisector e d a b,
%            on_dia e a d; f = foot f b a e; g = foot g c b f; h = on_line h d e, on_line h c g ? para e g a b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 120
%            most used axioms: 97 -> 37; proved again with the full ADGlib (29.582 s). Cutting premises makes
%            the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 37 -> 34.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 34 -> 32.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 32 -> 31.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 31 -> 23.
fof(examples_complete2_004_complete_006_other_auxiliary_e092_5_gex,conjecture,
    ! [F,A,E,G,B,H,C,D] :
      ( ( collinear(F,A,E)
        & collinear(G,B,F)
        & collinear(H,C,G)
        & collinear(H,D,E)
        & congruent(A,B,C,D)
        & fullAngle(A,B,A,E) = fullAngle(A,E,A,D)
        & parallel(A,B,C,D)
        & perpendicular(A,E,B,F)
        & perpendicular(A,E,D,E)
        & perpendicular(B,F,C,G)
        & sameOrientation(A,D,E,E,F,G)
        & sameBetweenness(E,A,F,E,D,H)
        & not_collinear(A,B,F)
        & not_collinear(E,F,H)
        & not_equal(A,E)
        & not_equal(B,F)
        & not_equal(C,G)
        & not_equal(D,E)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(C,H)
        & not_equal(D,H)
        & not_equal(G,H)
        & not_equal(A,D)
        & not_equal(E,G) )
     => ( parallel(A,B,E,G) ) ) ).
