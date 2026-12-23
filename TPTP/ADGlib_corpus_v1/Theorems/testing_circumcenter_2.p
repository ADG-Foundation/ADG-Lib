%------------------------------------------------------------------------------
% File     : testing_circumcenter_2 (original name: testing_circumcenter, examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Testing circumcenter (part 2 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $D$, $A$, $B$, $C$ are concyclic; $E$, $B$, $C$,
%            $D$ are concyclic; $F$, $C$, $D$, $E$ are concyclic. Non-degeneracy: $A$, $B$, $C$ are not
%            collinear, $B \neq D$, $C \neq D$, \ldots (7 in all). Then $O$ is the circumcenter of $DEF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/examples.txt, entry testing_circumcenter
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.158 s, urr 0.795 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.276 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.287 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.213 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.382 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.340 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.392 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.3 s / 0.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            85.6 s / 86.1 s; 24 / 48 cores: 3.8 s / 1.7 s; tuned 24-strategy portfolio, 24 cores: 2.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   11 (   4 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, concyclic, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset examples.txt: Smaller problems designed during the development of Newclid,
%            typically to test singular features. Now part of the regression tests
%          : Newclid statement: a b c = triangle a b c; d = on_circum d a b c; e = on_circum e c b d; f =
%            on_circum f c d e; o = circle o a b c ? circle o a b c; circle o c d e; circle o d e f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 2 of 2: the goal of testing_circumcenter (a conjunction of 2 atoms) split into single atoms
%          : Rerun: 2026-11-17 all 12 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 12 -> 11.
fof(testing_circumcenter_2,conjecture,
    ! [O,A,B,C,D,E,F] :
      ( ( circumcenter(O,A,B,C)
        & concyclic(D,A,B,C)
        & concyclic(E,B,C,D)
        & concyclic(F,C,D,E)
        & not_collinear(A,B,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E)
        & not_equal(D,F)
        & not_equal(E,F) )
     => ( (circumcenter(O,D,E,F)) ) ) ).
