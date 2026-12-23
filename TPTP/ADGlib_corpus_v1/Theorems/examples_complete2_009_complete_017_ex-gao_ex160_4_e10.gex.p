%------------------------------------------------------------------------------
% File     : examples_complete2_009_complete_017_ex-gao_ex160_4_e10.gex (original name: examples/complete2/009/complete_017_ex-gao_ex160_4_e10.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao_ex160_4_e10 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $B$, $D$ are collinear; $F$, $C$, $D$ are collinear; $BC = BE$;
%            $AB \parallel CD$; $AD \parallel BC$; $AC \perp BD$; $AD \perp CD$; $BD \perp EF$.
%            Non-degeneracy: $C$, $E$, $F$ are not collinear, $D$, $E$, $F$ are not collinear, $B \neq D$,
%            \ldots (9 in all). Then $DE = CF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/009/complete_017_ex-gao_ex160_4_e10.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 5.953 s, urr 4.724 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.960 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.602 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.389 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.003 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.952 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.001 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 138.2 s; tuned 24-strategy portfolio, 24 cores: 10.5 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   17 (   8 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, parallel, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c d = isquare a b c d; e = on_line e b d, on_circle e b c; f = on_tline f
%            e b d, on_line f d c ? cong e d c f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 premises cut 24 -> 22.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 22 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 14.
fof(examples_complete2_009_complete_017_ex_gao_ex160_4_e10_gex,conjecture,
    ! [E,B,D,F,C,A] :
      ( ( collinear(E,B,D)
        & collinear(F,C,D)
        & congruent(B,C,B,E)
        & parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & perpendicular(A,C,B,D)
        & perpendicular(A,D,C,D)
        & perpendicular(B,D,E,F)
        & not_collinear(C,E,F)
        & not_collinear(D,E,F)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(A,C)
        & not_equal(E,F) )
     => ( congruent(D,E,C,F) ) ) ).
