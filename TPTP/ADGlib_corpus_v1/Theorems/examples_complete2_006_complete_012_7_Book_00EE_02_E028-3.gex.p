%------------------------------------------------------------------------------
% File     : examples_complete2_006_complete_012_7_Book_00EE_02_E028-3.gex (original name: examples/complete2/006/complete_012_7_Book_00EE_02_E028-3.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_02_E028-3 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$ is the circumcenter of $BDE$; $G$, $A$, $E$ are collinear; $E$, $B$, $C$ are
%            collinear; $AC = BC$; $BF = FG$; $D$ is the midpoint of $AB$; $AC \perp BC$. Non-degeneracy: $B$,
%            $D$, $E$ are not collinear, $C$, $D$, $G$ are not collinear, $B \neq C$, \ldots (8 in all). Then
%            $AE \perp CG$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/006/complete_012_7_Book_00EE_02_E028-3.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 42.603 s, urr 482.993 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.957 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 24.304 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 25.581 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.413 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.345 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.411 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 14.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   7 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, midpoint, perpendicular, not_collinear,
%                                      not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: c a b = risos c a b; d = midpoint d b a; e = on_line e b c; f = circle f d b
%            e; g = on_line g a e, on_circle g f b ? perp c g a e
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(B,D,F,B,D,F),
%            sameOrientation(D,F,G,D,F,G), sameOrientation(E,F,G,E,F,G)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 29 -> 25. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 25 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 13.
fof(examples_complete2_006_complete_012_7_book_00ee_02_e028_3_gex_needed_axioms,conjecture,
    ! [F,B,D,E,G,A,C] :
      ( ( circumcenter(F,B,D,E)
        & collinear(G,A,E)
        & collinear(E,B,C)
        & congruent(A,C,B,C)
        & congruent(B,F,F,G)
        & midpoint(D,A,B)
        & perpendicular(A,C,B,C)
        & not_collinear(B,D,E)
        & not_collinear(C,D,G)
        & not_equal(B,C)
        & not_equal(A,C)
        & not_equal(A,G)
        & not_equal(E,G)
        & not_equal(A,E)
        & not_equal(C,G) )
     => ( perpendicular(A,E,C,G) ) ) ).
