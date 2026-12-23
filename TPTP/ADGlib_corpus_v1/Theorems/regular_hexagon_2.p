%------------------------------------------------------------------------------
% File     : regular_hexagon_2 (original name: regular_hexagon, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Regular hexagon (part 2 of 2)
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = AO$; $AB = BC$; $BC = CD$; $BO = AO$; $CO = AO$; $DE = CD$; $DE = EF$; $D$,
%            $A$, $B$, $C$ are concyclic; $E$, $B$, $C$, $D$ are concyclic; $F$, $C$, $D$, $E$ are concyclic.
%            Non-degeneracy: $A$, $B$, $C$ are not collinear, $B$, $C$, $D$ are not collinear, $C$, $D$, $E$
%            are not collinear, \ldots (5 in all). Then $AB = AF$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry regular_hexagon
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 11.426 s, urr 95.459 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 20.190 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 26.503 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.128 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 7.485 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.972 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 7.022 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 81.8 s / 83.1 s; tuned 24-strategy portfolio, 24 cores: 56.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (  10 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, concyclic, not_collinear, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: o a = segment o a; b = eqdistance b a o a, eqdistance b o o a; c = on_circle c
%            o a, eqdistance c b a b; d = on_circum d a b c, eqdistance d c b c; e = on_circum e b c d,
%            eqdistance e d c d; f = on_circum f e d c, eqdistance f e e d ? cong a b f a; aconst f a a b
%            1pi/3
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Part: 2 of 2: the goal of regular_hexagon (a conjunction of 2 atoms) split into single atoms
%          : Reduced: 2026-11-12 dropped 33 premises that the Vampire proof does not use (reduced version
%            proved again)
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 38 -> 36; proved
%            again with the full ADGlib (6.775 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 36 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 36 -> 32.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 32 -> 31.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 31 -> 15.
fof(regular_hexagon_2,conjecture,
    ! [A,B,O,C,D,E,F] :
      ( ( congruent(A,B,A,O)
        & congruent(A,B,B,C)
        & congruent(B,C,C,D)
        & congruent(B,O,A,O)
        & congruent(C,O,A,O)
        & congruent(D,E,C,D)
        & congruent(D,E,E,F)
        & concyclic(D,A,B,C)
        & concyclic(E,B,C,D)
        & concyclic(F,C,D,E)
        & not_collinear(A,B,C)
        & not_collinear(B,C,D)
        & not_collinear(C,D,E)
        & not_collinear(A,B,F)
        & not_equal(D,F) )
     => ( congruent(A,B,A,F) ) ) ).
