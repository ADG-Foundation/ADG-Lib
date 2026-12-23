%------------------------------------------------------------------------------
% File     : examples_complete2_001_complete_017_ex-gao_gao_L_L189-2.gex (original name: examples/complete2/001/complete_017_ex-gao_gao_L_L189-2.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao_gao_L_L189-2 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = BC$; $E$ is the midpoint of $AC$; $F$ is the midpoint of $BC$; $G$ is the
%            midpoint of $BD$; $H$ is the midpoint of $AD$; $AC \parallel BD$; $AD \parallel BC$.
%            Non-degeneracy: $D$, $G$, $H$ are not collinear, $A \neq B$, $A \neq C$, \ldots (9 in all). Then
%            $EF \perp EH$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/001/complete_017_ex-gao_gao_L_L189-2.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.581 s, urr 11.233 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 2.808 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.704 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.912 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.769 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.210 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.207 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.0 s / 4.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 6.6 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   7 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, midpoint, parallel, not_collinear, not_equal, perpendicular
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = on_bline c a b; e = midpoint e c a; f = midpoint f b c;
%            d = on_pline d b a c, on_pline d a b c; g = midpoint g d b; h = midpoint h a d ? perp h e e f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 20 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 16.
fof(examples_complete2_001_complete_017_ex_gao_gao_l_l189_2_gex,conjecture,
    ! [A,C,B,E,F,G,D,H] :
      ( ( congruent(A,C,B,C)
        & midpoint(E,A,C)
        & midpoint(F,B,C)
        & midpoint(G,B,D)
        & midpoint(H,A,D)
        & parallel(A,C,B,D)
        & parallel(A,D,B,C)
        & not_collinear(D,G,H)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(E,H) )
     => ( perpendicular(E,F,E,H) ) ) ).
