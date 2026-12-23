%------------------------------------------------------------------------------
% File     : examples_complete2_013_complete_001_6_GDD_FULL_61-80_67.gex (original name: examples/complete2/013/complete_001_6_GDD_FULL_61-80_67.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_61-80_67 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $I_B$, $B$, $I$ are collinear; $I_C$, $C$, $I$ are collinear; $BO = IO$; $CO = IO$;
%            $A$ is the midpoint of $I_BI_C$; $BI \perp BI_C$; $CI \perp CI_B$. Non-degeneracy: $B$, $I_B$,
%            $I_C$ are not collinear, $B \neq I$, $C \neq I$, \ldots (9 in all). Then $AB \perp BO$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/013/complete_001_6_GDD_FULL_61-80_67.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 59.411 s, urr 737.635 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.001 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 12.062 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 18.211 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.150 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.949 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.099 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.5 s / 1.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 134.7 s; tuned 24-strategy portfolio, 24 cores: 26.4 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   7 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: m b c = triangle m b c; i = incenter i m b c; i_b = on_tline i_b c c i,
%            on_line i_b b i; i_c = on_tline i_c b b i, on_line i_c c i; a = midpoint a i_b i_c; o =
%            circumcenter o b i c ? perp a b b o
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 155.644 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 90 -> 32. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 59.411 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 32 -> 27.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 27 -> 16.
fof(examples_complete2_013_complete_001_6_gdd_full_61_80_67_gex,conjecture,
    ! [I_B,B,I,I_C,C,O,A] :
      ( ( collinear(I_B,B,I)
        & collinear(I_C,C,I)
        & congruent(B,O,I,O)
        & congruent(C,O,I,O)
        & midpoint(A,I_B,I_C)
        & perpendicular(B,I,B,I_C)
        & perpendicular(C,I,C,I_B)
        & not_collinear(B,I_B,I_C)
        & not_equal(B,I)
        & not_equal(C,I)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(B,O)
        & not_equal(B,I_C)
        & not_equal(C,I_B)
        & not_equal(C,I_C) )
     => ( perpendicular(A,B,B,O) ) ) ).
