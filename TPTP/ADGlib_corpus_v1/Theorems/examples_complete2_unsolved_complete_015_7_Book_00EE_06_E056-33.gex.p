%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved_complete_015_7_Book_00EE_06_E056-33.gex (original name: examples/complete2/unsolved/complete_015_7_Book_00EE_06_E056-33.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_06_E056-33 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AD] = 30^\circ$; $\angle[AB,AE] = 60^\circ$; $G$, $A$, $D$ are collinear;
%            $F$, $A$, $E$ are collinear; $F$, $B$, $C$ are collinear; $G$, $B$, $C$ are collinear; $AC = AB$;
%            $AB \perp AC$. Non-degeneracy: $A$, $B$, $F$ are not collinear, $A$, $C$, $G$ are not collinear,
%            $A$, $F$, $G$ are not collinear, \ldots (9 in all). Then $BG = CF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved/complete_015_7_Book_00EE_06_E056-33.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 61.888 s, urr 763.295 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.044 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.882 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 16.163 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.151 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.317 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.280 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 104.3 s / not proved; tuned 24-strategy portfolio, 24 cores: 97.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   17 (   8 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, congruent, perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_tline c a a b, on_circle c a b; e = s_angle b a e
%            60o, on_circle e a b; d = s_angle b a d 30o, on_circle d a b; f = on_line f a e, on_line f b c; g
%            = on_line g a d, on_line g b c ? cong c f g b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 61 -> 25. Cutting premises makes the conjecture stronger.
%          : 2026-11-18: premises cut from 25 to 23, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 17.
fof(examples_complete2_unsolved_complete_015_7_book_00ee_06_e056_33_gex_needed_axioms,conjecture,
    ! [A,B,D,E,G,F,C] :
      ( ( fullAngle(A,B,A,D) = deg_30
        & fullAngle(A,B,A,E) = deg_60
        & collinear(G,A,D)
        & collinear(F,A,E)
        & collinear(F,B,C)
        & collinear(G,B,C)
        & congruent(A,C,A,B)
        & perpendicular(A,B,A,C)
        & not_collinear(A,B,F)
        & not_collinear(A,C,G)
        & not_collinear(A,F,G)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,G)
        & not_equal(C,F) )
     => ( congruent(B,G,C,F) ) ) ).
