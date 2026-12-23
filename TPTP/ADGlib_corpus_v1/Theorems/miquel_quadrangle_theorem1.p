%------------------------------------------------------------------------------
% File     : miquel_quadrangle_theorem1 (original name: miquel_quadrangle_theorem1, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Miquel quadrangle theorem1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O1$ is the circumcenter of $BCE$; $O2$ is the circumcenter of $CDF$; $E$, $A$, $B$
%            are collinear; $F$, $A$, $D$ are collinear; $E$, $C$, $D$ are collinear; $CO1 = MO1$;
%            $MO2 = CO2$. Non-degeneracy: $A$, $B$, $F$ are not collinear, $B$, $C$, $E$ are not collinear,
%            $C$, $D$, $F$ are not collinear, \ldots (7 in all). Then $M$, $A$, $B$, $F$ are concyclic.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry miquel_quadrangle_theorem1
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 26.638 s, urr 388.32 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 10.344 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 11.925 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 12.509 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.120 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.816 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.867 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.8 s / 2.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 15.8 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   14 (   7 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, collinear, congruent, not_collinear, not_equal, concyclic
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: a b c d = quadrangle a b c d; e = on_line e a b, on_line e c d; f = on_line f
%            b c, on_line f a d; o1 = circle o1 b c e; o2 = circle o2 c d f; o3 = circle o3 a d e; o4 = circle
%            o4 a b f; m = intersection_cc m o1 o2 c ? cyclic m a b f
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 229 -> 29. Cutting premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 25 -> 24.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 14.
fof(miquel_quadrangle_theorem1,conjecture,
    ! [O1,B,C,E,O2,D,F,A,M] :
      ( ( circumcenter(O1,B,C,E)
        & circumcenter(O2,C,D,F)
        & collinear(E,A,B)
        & collinear(F,A,D)
        & collinear(E,C,D)
        & congruent(C,O1,M,O1)
        & congruent(M,O2,C,O2)
        & not_collinear(A,B,F)
        & not_collinear(B,C,E)
        & not_collinear(C,D,F)
        & not_equal(A,M)
        & not_equal(B,M)
        & not_equal(C,M)
        & not_equal(F,M) )
     => ( concyclic(M,A,B,F) ) ) ).
