%------------------------------------------------------------------------------
% File     : examples_complete2_005_complete_000_rebuilt_example_9point.gex (original name: examples/complete2/005/complete_000_rebuilt, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Examples/complete2/005/complete 000 rebuilt
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $B$, $C$ are collinear; $E$ is the midpoint of $AB$; $F$ is the midpoint of
%            $BC$; $G$ is the midpoint of $AC$; $AD \perp BC$. Non-degeneracy: $D$, $E$, $F$ are not
%            collinear, $B \neq C$, $A \neq B$, \ldots (8 in all). Then $G$, $D$, $E$, $F$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/005/complete_000_rebuilt
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 8.346 s, urr 22.671 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.734 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.888 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.537 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.359 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.410 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.399 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.5 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 60.4 s / 64.3 s; tuned 24-strategy portfolio, 24 cores: 11.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   5 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, midpoint, perpendicular, not_collinear, not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; d = foot d a b c; e = midpoint e b a; f = midpoint f c
%            b; g = midpoint g a c; o = circumcenter o e f g ? cyclic d g e f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 87 -> 19. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 19 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 19 -> 18.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 13.
fof(examples_complete2_005_complete_000_rebuilt_example_9point_gex_needed_axioms,conjecture,
    ! [D,B,C,E,F,G,A] :
      ( ( collinear(D,B,C)
        & midpoint(E,A,B)
        & midpoint(F,B,C)
        & midpoint(G,A,C)
        & perpendicular(A,D,B,C)
        & not_collinear(D,E,F)
        & not_equal(B,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(C,D)
        & not_equal(C,G)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( concyclic(G,D,E,F) ) ) ).
