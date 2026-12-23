%------------------------------------------------------------------------------
% File     : examples_complete2_009_complete_003_6_GDD_FULL_more_E022-12.gex (original name: examples/complete2/009/complete_003_6_GDD_FULL_more_E022-12.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL_more_E022-12 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $A$, $B$ are collinear; $AE = BE$; $CE = BE$; $\angle[AC,CD] = \angle[CD,BC]$;
%            $AC \parallel DF$; $CE \perp CF$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $C$, $D$, $F$
%            are not collinear, $A \neq C$, \ldots (9 in all). Then $CF = BD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/009/complete_003_6_GDD_FULL_more_E022-12.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 33.437 s, urr 941.663 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 22.981 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 22.9 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 31.906 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 18.200 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 19.138 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 19.000 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 138.6 s; tuned 24-strategy portfolio, 24 cores: 5.3 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, fullAngle = ..., parallel, perpendicular,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b c = triangle a b c; e = circumcenter e a b c; d = on_line d a b,
%            angle_bisector d a c b; f = on_tline f c c e, on_pline f d a c ? cong c f d b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 premises cut 44 -> 24.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 24 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 13.
fof(examples_complete2_009_complete_003_6_gdd_full_more_e022_12_gex,conjecture,
    ! [D,A,B,E,C,F] :
      ( ( collinear(D,A,B)
        & congruent(A,E,B,E)
        & congruent(C,E,B,E)
        & fullAngle(A,C,C,D) = fullAngle(C,D,B,C)
        & parallel(A,C,D,F)
        & perpendicular(C,E,C,F)
        & not_collinear(A,B,C)
        & not_collinear(C,D,F)
        & not_equal(A,C)
        & not_equal(C,E)
        & not_equal(B,D)
        & not_equal(C,F)
        & not_equal(D,F)
        & not_equal(C,D)
        & not_equal(B,C) )
     => ( congruent(C,F,B,D) ) ) ).
