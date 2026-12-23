%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved2_complete_014_7_Book_00EE_08_E061-63f.gex (original name: examples/complete2/unsolved2/complete_014_7_Book_00EE_08_E061-63f.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book_00EE_08_E061-63f (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AD] = 30^\circ$; $E$, $A$, $B$ are collinear; $AC = CD$; $C$ is the
%            midpoint of $AB$; $CD \perp DE$. Non-degeneracy: $A$, $D$, $E$ are not collinear, $A \neq B$,
%            $C \neq D$, \ldots (5 in all). Then $DE = AD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved2/complete_014_7_Book_00EE_08_E061-63f.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.779 s, urr 6.084 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.879 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.477 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.913 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.904 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.208 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.893 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 58.2 s / 45.6 s; tuned 24-strategy portfolio, 24 cores: 3.3 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   10 (   5 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, congruent, midpoint, perpendicular,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: a b = segment a b; c = midpoint c b a; d = s_angle b a d 30o, on_circle d c a;
%            e = lc_tangent e d c, on_line e a b ? cong d a d e
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Rerun: 2026-11-17 premises cut 13 -> 11.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 11 -> 8.
fof(examples_complete2_unsolved2_complete_014_7_book_00ee_08_e061_63f_gex,conjecture,
    ! [A,B,D,E,C] :
      ( ( fullAngle(A,B,A,D) = deg_30
        & collinear(E,A,B)
        & congruent(A,C,C,D)
        & midpoint(C,A,B)
        & perpendicular(C,D,D,E)
        & not_collinear(A,D,E)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(A,D)
        & not_equal(D,E) )
     => ( congruent(D,E,A,D) ) ) ).
