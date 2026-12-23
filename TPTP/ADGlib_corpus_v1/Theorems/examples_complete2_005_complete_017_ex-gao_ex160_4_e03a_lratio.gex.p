%------------------------------------------------------------------------------
% File     : examples_complete2_005_complete_017_ex-gao_ex160_4_e03a_lratio.gex (original name: examples/complete2/005/complete_017_ex-gao_ex160_4_e03a_lratio.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao_ex160_4_e03a_lratio (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $G$, $A$, $D$ are collinear; $D$, $B$, $C$ are
%            collinear; $X$, $B$, $C$ are collinear; $G$, $C$, $F$ are collinear; $AC = BC$; $BX = DX$;
%            $DX = CD$; $EF = BE$; $E$ is the midpoint of $BC$. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $C$, $F$, $X$ are not collinear, $A \neq D$, \ldots (11 in all). Then $FG = CG$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/005/complete_017_ex-gao_ex160_4_e03a_lratio.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: not proved (in Unknown/newclid_proved_vampire_failed).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 62.290 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 712.485 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 696.31 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 9.038 s (premise-cut version, final round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.345 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 20.359 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.7 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 84.4 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   21 (  10 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: c a b = iso_triangle c a b; e = midpoint e b c; f = on_line f a b, on_circle f
%            e b; d x = trisegment d x c b; g = on_line g c f, on_line g a d ? cong c g g f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameside(E,B,C,X,B,D), sameside(B,C,D,B,E,X),
%            sameside(B,C,X,C,B,D), sameside(B,D,E,C,E,X)
%          : Moved: 2026-12-02 from Unknown/newclid_proved_vampire_failed to Theorems (proved by casc with the full point-only library).
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 92 -> 37.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 37 -> 30.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 21.
fof(examples_complete2_005_complete_017_ex_gao_ex160_4_e03a_lratio_gex,conjecture,
    ! [F,A,B,G,D,C,X,E] :
      ( ( collinear(F,A,B)
        & collinear(G,A,D)
        & collinear(D,B,C)
        & collinear(X,B,C)
        & collinear(G,C,F)
        & congruent(A,C,B,C)
        & congruent(B,X,D,X)
        & congruent(D,X,C,D)
        & congruent(E,F,B,E)
        & midpoint(E,B,C)
        & not_collinear(A,B,C)
        & not_collinear(C,F,X)
        & not_equal(A,D)
        & not_equal(B,E)
        & not_equal(A,F)
        & not_equal(B,D)
        & not_equal(B,F)
        & not_equal(B,X)
        & not_equal(C,G)
        & not_equal(D,G)
        & not_equal(F,G) )
     => ( congruent(F,G,C,G) ) ) ).
