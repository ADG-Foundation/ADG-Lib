%------------------------------------------------------------------------------
% File     : examples_complete2_003_complete_008_ex-gao_ex160_206.gex (original name: examples/complete2/003/complete_008_ex-gao_ex160_206.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao_ex160_206 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $H$, $A$, $D$ are collinear; $H$, $B$, $E$ are collinear; $AB = AE$; $AC = CF$;
%            $FG = AG$; $FG = CF$; $DE \parallel AB$; $EI \parallel AG$; $GI \parallel AE$; $AB \perp AE$;
%            $AC \perp CF$; $AD \perp BE$. Non-degeneracy: $A$, $E$, $G$ are not collinear, $A \neq D$,
%            $B \neq E$, \ldots (13 in all). Order and orientation: $CEH$ and $DHI$ have the same orientation;
%            \ldots (5 in all). Then $CH \perp HI$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/003/complete_008_ex-gao_ex160_206.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 344.417 s, urr 130.829 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 381.946 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 271.771 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 324.342 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 164.147 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 179.680 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 162.496 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 6.5 s / 6.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    9
%            Number of premises      :   30 (  12 main;   13 non-degeneracy;    5 order/orientation)
%            Predicates used         : collinear, congruent, parallel, perpendicular, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; e d = square e d b a; f g = square f g a c; h =
%            on_line h b e, on_line h a d; i = on_pline i e a g, on_pline i g a e ? perp c h h i
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 148 -> 55. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 667.375 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 47 axioms used) 55 -> 48.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 48 -> 27.
fof(examples_complete2_003_complete_008_ex_gao_ex160_206_gex_needed_axioms,conjecture,
    ! [H,A,D,B,E,C,F,G,I] :
      ( ( collinear(H,A,D)
        & collinear(H,B,E)
        & congruent(A,B,A,E)
        & congruent(A,C,C,F)
        & congruent(F,G,A,G)
        & congruent(F,G,C,F)
        & parallel(D,E,A,B)
        & parallel(E,I,A,G)
        & parallel(G,I,A,E)
        & perpendicular(A,B,A,E)
        & perpendicular(A,C,C,F)
        & perpendicular(A,D,B,E)
        & sameOrientation(C,E,H,D,H,I)
        & sameOrientation(A,D,I,B,E,C)
        & sameOrientation(A,F,I,B,C,G)
        & sameOrientation(A,B,G,A,E,C)
        & sameOrientation(C,E,F,E,I,F)
        & not_collinear(A,E,G)
        & not_equal(A,D)
        & not_equal(B,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(A,G)
        & not_equal(C,F)
        & not_equal(E,I)
        & not_equal(G,I)
        & not_equal(D,E)
        & not_equal(C,H)
        & not_equal(H,I) )
     => ( perpendicular(C,H,H,I) ) ) ).
