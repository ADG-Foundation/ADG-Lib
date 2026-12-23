%------------------------------------------------------------------------------
% File     : examples_complete2_007_complete_013_7_Book_00EE_07_E059-54-1.gex (original name: examples/complete2/007/complete_013_7_Book_00EE_07_E059-54-1.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_07_E059-54-1 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $E$ are collinear; $D$, $B$, $C$ are collinear; $G$, $B$, $F$ are
%            collinear; $G$, $D$, $E$ are collinear; $AC = CE$; $BC = BD$; $BC = BE$; $C$ is the midpoint of
%            $AB$; $AB \perp BF$. Non-degeneracy: $E$, $F$, $G$ are not collinear, $A \neq E$, $B \neq C$,
%            \ldots (7 in all). Then $FG = EG$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/007/complete_013_7_Book_00EE_07_E059-54-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 11.328 s, urr 3.761 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.653 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.356 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.456 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.258 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.309 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.306 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 69.3 s / 57.1 s; tuned 24-strategy portfolio, 24 cores: 32.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   9 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, perpendicular, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = midpoint c b a; d = mirror d c b; e = on_circle e c a,
%            on_circle e b c; f = on_tline f b a b, on_line f a e; g = on_line g b f, on_line g d e ? cong e g
%            g f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 26 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 26 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 16.
fof(examples_complete2_007_complete_013_7_book_00ee_07_e059_54_1_gex,conjecture,
    ! [F,A,E,D,B,C,G] :
      ( ( collinear(F,A,E)
        & collinear(D,B,C)
        & collinear(G,B,F)
        & collinear(G,D,E)
        & congruent(A,C,C,E)
        & congruent(B,C,B,D)
        & congruent(B,C,B,E)
        & midpoint(C,A,B)
        & perpendicular(A,B,B,F)
        & not_collinear(E,F,G)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,F)
        & not_equal(D,E)
        & not_equal(A,B)
        & not_equal(C,D) )
     => ( congruent(F,G,E,G) ) ) ).
