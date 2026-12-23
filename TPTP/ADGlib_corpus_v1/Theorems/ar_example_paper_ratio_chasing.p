%------------------------------------------------------------------------------
% File     : ar_example_paper_ratio_chasing (original name: ar_example_paper_ratio_chasing, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Ar example paper ratio chasing
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$, $A$, $C$ are collinear; $E$, $B$, $D$ are collinear;
%            $\angle[AB,AE] = \angle[AE,AC]$; $D$ is the midpoint of $AC$; $BF \parallel CE$. Non-degeneracy:
%            $A$, $B$, $D$ are not collinear, $C$, $D$, $E$ are not collinear, $A \neq C$, \ldots (10 in all).
%            Then $AB = CF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry ar_example_paper_ratio_chasing
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 30.985 s, urr 105.311 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 16.849 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 9.574 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.134 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.815 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.938 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.866 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / 128.6 s; 24 / 48 cores: 13.5 s / 8.8 s; tuned 24-strategy portfolio, 24 cores: 6.8 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   5 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, fullAngle = ..., midpoint, parallel, not_collinear,
%                                      not_equal, congruent
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b c = triangle a b c; d = midpoint d a c; e = angle_bisector e b a c,
%            on_line e b d; f = on_pline f b e c, on_line f a c ? cong f c a b
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Reduced: 2026-11-12 dropped 1 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 18 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 13.
fof(ar_example_paper_ratio_chasing,conjecture,
    ! [F,A,C,E,B,D] :
      ( ( collinear(F,A,C)
        & collinear(E,B,D)
        & fullAngle(A,B,A,E) = fullAngle(A,E,A,C)
        & midpoint(D,A,C)
        & parallel(B,F,C,E)
        & not_collinear(A,B,D)
        & not_collinear(C,D,E)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,E)
        & not_equal(B,F)
        & not_equal(C,F)
        & not_equal(D,F)
        & not_equal(A,B)
        & not_equal(C,E) )
     => ( congruent(A,B,C,F) ) ) ).
