%------------------------------------------------------------------------------
% File     : euler_simplified (original name: euler_simplified, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Euler simplified
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $G3$, $A$, $B$ are collinear; $G2$, $A$, $C$ are
%            collinear; $G2$, $B$, $G$ are collinear; $G3$, $C$, $G$ are collinear; $AG2 = CG2$; $BG3 = AG3$;
%            $AB \perp CH$; $AC \perp BH$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A \neq B$,
%            $A \neq C$, \ldots (7 in all). Order and orientation: $CGH$ and $GOG3$ have the same orientation;
%            \ldots (3 in all). Then $O$, $G$, $H$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry euler_simplified
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 976.019 s, urr 50.47 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 257.117 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 466.274 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 140.009 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 213.857 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 202.511 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 172.670 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 84.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   19 (   9 main;    7 non-degeneracy;    3 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; g1 g2 g3 g = centroid g1 g2
%            g3 g a b c; o = circle o a b c ? coll h g o
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 120
%            most used axioms: 133 -> 42; proved again with the full ADGlib (32.643 s). Cutting premises makes
%            the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 42 -> 40.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 40 -> 39.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 39 -> 37.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 37 -> 19.
fof(euler_simplified,conjecture,
    ! [O,A,B,C,G3,G2,G,H] :
      ( ( circumcenter(O,A,B,C)
        & collinear(G3,A,B)
        & collinear(G2,A,C)
        & collinear(G2,B,G)
        & collinear(G3,C,G)
        & congruent(A,G2,C,G2)
        & congruent(B,G3,A,G3)
        & perpendicular(A,B,C,H)
        & perpendicular(A,C,B,H)
        & sameOrientation(C,G,H,G,O,G3)
        & sameOrientation(B,C,G,G,G2,G3)
        & sameOrientation(B,C,H,G2,G3,O)
        & not_collinear(A,B,C)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,G2)
        & not_equal(A,G3)
        & not_equal(B,H)
        & not_equal(C,H) )
     => ( collinear(O,G,H) ) ) ).
