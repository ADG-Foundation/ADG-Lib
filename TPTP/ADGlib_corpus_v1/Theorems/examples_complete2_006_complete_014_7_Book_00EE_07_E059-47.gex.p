%------------------------------------------------------------------------------
% File     : examples_complete2_006_complete_014_7_Book_00EE_07_E059-47.gex (original name: examples/complete2/006/complete_014_7_Book_00EE_07_E059-47.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_07_E059-47 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$, $A$, $C$ are collinear; $E$, $B$, $D$ are collinear; $AB = CD$; $AC = BD$; $F$
%            is the midpoint of $DE$; $G$ is the midpoint of $AE$. Non-degeneracy: $E$, $F$, $G$ are not
%            collinear, $A \neq D$, $A \neq E$, \ldots (4 in all). Order and orientation: $ABC$ and $BCD$ have
%            the same orientation; \ldots (2 in all). Then $BG = CF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/006/complete_014_7_Book_00EE_07_E059-47.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 74.542 s, urr 72.758 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 27.229 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 25.698 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 39.79 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 19.254 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 22.178 s (2026-12-05, after the removal of a redundant premise).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 22.199 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.3 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 15.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   12 (   6 main;    4 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, congruent, midpoint, sameOrientation, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c d = rectangle a b c d; e = on_line e b d, on_line e a c; f = midpoint f
%            e d; g = midpoint g e a ? cong f c g b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 27 premises used.
%          : Premises: 2026-12-05 the premise parallel(A,B,C,D) removed: it follows from the others; without it, casc proves
%            the conjecture in 33.4 s (found while making the premises illustratable).
%          : Premises: 2026-12-05 also the premise parallel(A,D,B,C) removed: it follows from the others; without it, casc
%            proves the conjecture in 93.7 s, and the premises can be illustrated.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 12.
fof(examples_complete2_006_complete_014_7_book_00ee_07_e059_47_gex,conjecture,
    ! [E,A,C,B,D,F,G] :
      ( ( collinear(E,A,C)
        & collinear(E,B,D)
        & congruent(A,B,C,D)
        & congruent(A,C,B,D)
        & midpoint(F,D,E)
        & midpoint(G,A,E)
        & sameOrientation(A,B,C,B,C,D)
        & sameOrientation(A,B,G,C,D,F)
        & not_collinear(E,F,G)
        & not_equal(A,D)
        & not_equal(A,E)
        & not_equal(D,E) )
     => ( congruent(B,G,C,F) ) ) ).
