%------------------------------------------------------------------------------
% File     : obm_1fase_2006_p15 (original name: obm_1fase_2006_p15, new_problems.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : OBM 2006 (Brazil), first phase, Problem 15
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = AE$; $AB = BE$; $AC = AD$; $AC = CD$; $F$ is the midpoint of $AE$; $G$ is the
%            midpoint of $AC$. Order and orientation: $ABD$ and $AFG$ have the same orientation; \ldots (2 in
%            all). Then $\frac{BD}{FG} = \frac{2}{1}$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/new_problems.txt, entry obm_1fase_2006_p15
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 73.431 s, urr 45.057 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 43.390 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 58.435 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 40.348 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 22.091 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 15.144 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 15.073 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.1 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 140.8 s / 140.5 s; tuned 24-strategy portfolio, 24 cores: 31.4 s.
% Syntax   : Number of points        :    7
%            Number of premises      :    8 (   6 main;    0 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, midpoint, sameOrientation, ratio = ...
%
% Comments : Source: Newclid.
%          : Newclid dataset new_problems.txt: Collection of problems that could not be tested on the original
%            AG1, but that could be addressed by the original development of Newclid.
%          : Newclid statement: a b c = triangle a b c; d = eqdistance d a a c, eqdistance d c c a; e =
%            eqdistance e a a b, eqdistance e b b a; f = midpoint f a e; g = midpoint g a c ? rconst b d f g
%            2/1
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 64 -> 22; proved
%            again with the full ADGlib (2.432 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 22 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 8.
fof(obm_1fase_2006_p15,conjecture,
    ! [A,B,E,C,D,F,G] :
      ( ( congruent(A,B,A,E)
        & congruent(A,B,B,E)
        & congruent(A,C,A,D)
        & congruent(A,C,C,D)
        & midpoint(F,A,E)
        & midpoint(G,A,C)
        & sameOrientation(A,B,D,A,F,G)
        & sameOrientation(A,B,E,A,D,C) )
     => ( ratio(length(B,D),length(F,G)) = r_2_1 ) ) ).
