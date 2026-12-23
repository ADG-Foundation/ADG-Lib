%------------------------------------------------------------------------------
% File     : examples_complete2_unsolved_ex-gao_ex160_104.gex (original name: examples/complete2/unsolved/ex-gao_ex160_104.gex, jgex_ag_231.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao_ex160_104 (from jgex_ag_231)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $Y$, $A$, $B$ are collinear; $E$, $A$, $C$ are collinear; $X$, $A$, $D$ are
%            collinear; $X$, $A$, $F$ are collinear; $D$, $B$, $C$ are collinear; $G$, $B$, $C$ are collinear;
%            $F$, $B$, $E$ are collinear; $\angle[AC,AX] = \angle[AX,AY]$; $AC \parallel FG$; $AC \perp BE$;
%            $AY \perp BC$. Non-degeneracy: $A$, $B$, $E$ are not collinear, $B$, $D$, $F$ are not collinear,
%            $A \neq C$, \ldots (11 in all). Then $CG = BD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/jgex_ag_231.txt, entry
%            examples/complete2/unsolved/ex-gao_ex160_104.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 257.604 s, urr 776.252 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 74.682 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 97.649 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 42.723 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 32.664 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.660 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.531 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 1.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 61.5 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   22 (  11 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., parallel, perpendicular, not_collinear,
%                                      not_equal, congruent
%
% Comments : Source: Newclid.
%          : Newclid dataset jgex_ag_231.txt: Original collection of simpler problems studied in the AG1
%            paper.
%          : Newclid statement: c a y = triangle c a y; b = foot b c a y; x = angle_bisector x c a y; e = foot
%            e b a c; d = on_line d a x, on_line d c b; f = on_line f a x, on_line f b e; g = on_line g c b,
%            on_pline g f a c ? cong b d c g
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameside(B,C,G,B,E,F)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 124 -> 35. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 35 -> 34.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 34 -> 33.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 33 -> 22.
fof(examples_complete2_unsolved_ex_gao_ex160_104_gex_needed_axioms,conjecture,
    ! [Y,A,B,E,C,X,D,F,G] :
      ( ( collinear(Y,A,B)
        & collinear(E,A,C)
        & collinear(X,A,D)
        & collinear(X,A,F)
        & collinear(D,B,C)
        & collinear(G,B,C)
        & collinear(F,B,E)
        & fullAngle(A,C,A,X) = fullAngle(A,X,A,Y)
        & parallel(A,C,F,G)
        & perpendicular(A,C,B,E)
        & perpendicular(A,Y,B,C)
        & not_collinear(A,B,E)
        & not_collinear(B,D,F)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(A,X)
        & not_equal(A,Y)
        & not_equal(C,E)
        & not_equal(C,G)
        & not_equal(E,F)
        & not_equal(F,G) )
     => ( congruent(C,G,B,D) ) ) ).
