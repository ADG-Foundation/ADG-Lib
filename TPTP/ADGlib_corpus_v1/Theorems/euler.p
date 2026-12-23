%------------------------------------------------------------------------------
% File     : euler (original name: euler, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Euler
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $G3$, $A$, $B$ are collinear; $G1$, $A$, $G$ are
%            collinear; $G1$, $B$, $C$ are collinear; $G3$, $C$, $G$ are collinear; $BG3 = AG3$; $CG1 = BG1$;
%            $AB \perp CH$; $AH \perp BC$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $C$, $G1$, $G3$
%            are not collinear, $G$, $G1$, $G3$ are not collinear, \ldots (9 in all). Order and orientation:
%            $CGH$ and $GOG3$ have the same orientation; \ldots (2 in all). Then $O$, $G$, $H$ are collinear.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry euler
%
% Status   : Theorem
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.4 s / 2.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 27.6 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   20 (   9 main;    9 non-degeneracy;    2 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, perpendicular, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c = triangle a b c; h = orthocenter h a b c; h1 = foot h1 a b c; h2 = foot
%            h2 b c a; h3 = foot h3 c a b; g1 g2 g3 g = centroid g1 g2 g3 g a b c; o = circle o a b c ? coll h
%            g o
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameside(G2,A,C,G3,A,B)
%          : 2026-11-25 proved in parts: all 55 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop, the failed ones again on 2026-11-24 on a 48-core server, 300 s); as a whole not proved (casc,
%            48 cores, 1000 s, full library, on a 48-core server); moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 22 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 296 -> 22.
fof(euler,conjecture,
    ! [O,A,B,C,G3,G1,G,H] :
      ( ( circumcenter(O,A,B,C)
        & collinear(G3,A,B)
        & collinear(G1,A,G)
        & collinear(G1,B,C)
        & collinear(G3,C,G)
        & congruent(B,G3,A,G3)
        & congruent(C,G1,B,G1)
        & perpendicular(A,B,C,H)
        & perpendicular(A,H,B,C)
        & sameOrientation(C,G,H,G,O,G3)
        & sameOrientation(A,G3,O,B,O,G3)
        & not_collinear(A,B,C)
        & not_collinear(C,G1,G3)
        & not_collinear(G,G1,G3)
        & not_collinear(O,G1,G3)
        & not_equal(A,B)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(A,H)
        & not_equal(C,H) )
     => ( collinear(O,G,H) ) ) ).
