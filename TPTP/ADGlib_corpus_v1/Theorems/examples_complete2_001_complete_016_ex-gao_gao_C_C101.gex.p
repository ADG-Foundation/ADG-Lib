%------------------------------------------------------------------------------
% File     : examples_complete2_001_complete_016_ex-gao_gao_C_C101.gex (original name: examples/complete2/001/complete_016_ex-gao_gao_C_C101.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao_gao_C_C101 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $B$ are collinear; $G$, $A$, $E$ are collinear; $G$, $C$, $F$ are
%            collinear; $H$, $C$, $F$ are collinear; $AD = BD$; $AD = CD$; $DH = CD$; $AB \perp CF$;
%            $AE \perp BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$, $C$, $H$ are not collinear,
%            $A \neq B$, \ldots (10 in all). Then $FG = FH$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/001/complete_016_ex-gao_gao_C_C101.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 18.68 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 16.657 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 16.135 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 30.346 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 7.061 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.711 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.409 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 87.5 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (   9 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; e = foot e a b c; f = foot f c a b; d = on_bline d a
%            c, on_bline d a b; g = on_line g c f, on_line g a e; h = on_line h c f, on_circle h d c ? cong g
%            f f h
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 90 -> 28. Cutting premises makes the conjecture stronger.
%          : 2026-11-19: premises cut from 28 to 27, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 27 -> 26.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 26 -> 18.
fof(examples_complete2_001_complete_016_ex_gao_gao_c_c101_gex_needed_axioms,conjecture,
    ! [F,A,B,G,E,C,H,D] :
      ( ( collinear(F,A,B)
        & collinear(G,A,E)
        & collinear(G,C,F)
        & collinear(H,C,F)
        & congruent(A,D,B,D)
        & congruent(A,D,C,D)
        & congruent(D,H,C,D)
        & perpendicular(A,B,C,F)
        & perpendicular(A,E,B,C)
        & not_collinear(A,B,C)
        & not_collinear(A,C,H)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(C,F)
        & not_equal(C,D)
        & not_equal(A,F)
        & not_equal(F,G)
        & not_equal(F,H)
        & not_equal(B,C) )
     => ( congruent(F,G,F,H) ) ) ).
