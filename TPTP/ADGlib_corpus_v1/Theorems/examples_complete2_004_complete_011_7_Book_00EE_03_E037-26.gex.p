%------------------------------------------------------------------------------
% File     : examples_complete2_004_complete_011_7_Book_00EE_03_E037-26.gex (original name: examples/complete2/004/complete_011_7_Book_00EE_03_E037-26.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_03_E037-26 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $H$ is the circumcenter of $CEG$; $F$, $A$, $E$ are collinear; $G$, $A$, $E$ are
%            collinear; $E$, $B$, $C$ are collinear; $F$, $B$, $D$ are collinear; $G$, $C$, $D$ are collinear;
%            $AB = BC$; $BC = CD$; $AB \parallel CD$. Non-degeneracy: $C$, $E$, $G$ are not collinear,
%            $A \neq E$, $B \neq D$, \ldots (7 in all). Order and orientation: $ABF$ and $BCF$ have the same
%            orientation. Then $CF \perp CH$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/004/complete_011_7_Book_00EE_03_E037-26.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 13.84 s, urr 4.093 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 8.262 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.64 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.474 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.664 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.919 s (2026-12-05, after the removal of a redundant premise).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.732 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.2 s / 4.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 44.5 s; tuned 24-strategy portfolio, 24 cores: 50.8 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (   9 main;    7 non-degeneracy;    1 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, parallel, sameOrientation,
%                                      not_collinear, not_equal, perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c d = isquare a b c d; e = on_line e b c; g = on_line g d c, on_line g a
%            e; f = on_line f b d, on_line f a e; h = circle h g e c ? perp f c c h
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 all 30 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 30 -> 29.
%          : Premises: 2026-12-05 the premise parallel(A,D,B,C) removed: it follows from the others; without it, casc proves
%            the conjecture in 14.1 s (found while making the premises illustratable).
%          : Premises: 2026-12-05 also the premise perpendicular(A,D,C,D) removed: it follows from the others; without it, casc
%            proves the conjecture in 9.1 s, and the premises can be illustrated.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 27 -> 15.
fof(examples_complete2_004_complete_011_7_book_00ee_03_e037_26_gex,conjecture,
    ! [H,C,E,G,F,A,B,D] :
      ( ( circumcenter(H,C,E,G)
        & collinear(F,A,E)
        & collinear(G,A,E)
        & collinear(E,B,C)
        & collinear(F,B,D)
        & collinear(G,C,D)
        & congruent(A,B,B,C)
        & congruent(B,C,C,D)
        & parallel(A,B,C,D)
        & sameOrientation(A,B,F,B,C,F)
        & not_collinear(C,E,G)
        & not_equal(A,E)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(A,B)
        & not_equal(C,F)
        & not_equal(C,H) )
     => ( perpendicular(C,F,C,H) ) ) ).
