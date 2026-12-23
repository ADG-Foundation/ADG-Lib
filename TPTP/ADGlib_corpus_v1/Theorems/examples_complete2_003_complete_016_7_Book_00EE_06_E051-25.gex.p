%------------------------------------------------------------------------------
% File     : examples_complete2_003_complete_016_7_Book_00EE_06_E051-25.gex (original name: examples/complete2/003/complete_016_7_Book_00EE_06_E051-25.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_06_E051-25 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $H$, $A$, $G$ are collinear; $I$, $B$, $C$ are collinear; $F$, $B$, $D$ are
%            collinear; $F$, $C$, $E$ are collinear; $I$, $F$, $H$ are collinear; $AG = CG$; $BG = CG$;
%            $GH = AG$; $AB \perp CE$; $AC \perp BD$. Non-degeneracy: $A \neq G$, $B \neq D$, $C \neq E$,
%            \ldots (6 in all). Order and orientation: $BCF$ and $BHC$ have the same orientation; \ldots (2 in
%            all). Then $HI = FI$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/003/complete_016_7_Book_00EE_06_E051-25.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 78.134 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 40.408 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 218.388 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 10.411 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 9.217 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 28.235 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 19.878 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.0 s / 3.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 42.8 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   18 (  10 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, sameOrientation, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = foot d b a c; e = foot e c a b; g = circumcenter g
%            b c a; h = intersection_lc h g g a; f = on_line f b d, on_line f c e; i = on_line i b c, on_line
%            i f h ? cong f i i h
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,B,G,A,B,G),
%            sameOrientation(B,G,H,B,G,H), sameOrientation(A,C,G,A,C,G), sameOrientation(C,G,H,C,G,H)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 40 -> 30. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 86.781 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 24 axioms used) 30 -> 30.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 18.
fof(examples_complete2_003_complete_016_7_book_00ee_06_e051_25_gex_needed_axioms,conjecture,
    ! [H,A,G,I,B,C,F,D,E] :
      ( ( collinear(H,A,G)
        & collinear(I,B,C)
        & collinear(F,B,D)
        & collinear(F,C,E)
        & collinear(I,F,H)
        & congruent(A,G,C,G)
        & congruent(B,G,C,G)
        & congruent(G,H,A,G)
        & perpendicular(A,B,C,E)
        & perpendicular(A,C,B,D)
        & sameOrientation(B,C,F,B,H,C)
        & sameOrientation(B,H,I,C,F,I)
        & not_equal(A,G)
        & not_equal(B,D)
        & not_equal(C,E)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,H) )
     => ( congruent(H,I,F,I) ) ) ).
