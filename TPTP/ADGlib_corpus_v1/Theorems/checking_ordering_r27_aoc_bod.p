%------------------------------------------------------------------------------
% File     : checking_ordering_r27_aoc_bod (original name: checking_ordering_r27_aoc_bod, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Checking ordering r27 aoc bod
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$, $A$, $A1$ are collinear; $O$, $A$, $C$ are collinear; $O$, $B$, $B1$ are
%            collinear; $O$, $B$, $D$ are collinear; $A1O = AO$; $BO = B1O$; $\frac{AO}{CO} = \frac{1}{3}$;
%            $\frac{BO}{DO} = \frac{1}{3}$. Non-degeneracy: $A \neq A1$, $B \neq B1$, $A1 \neq B1$, \ldots (4
%            in all). Order and orientation: $ABO$ and $CDO$ have the same orientation. Then
%            $A1B1 \parallel CD$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry checking_ordering_r27_aoc_bod
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 19.02 s, urr 39.75 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 12.789 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 15.11 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 11.301 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.451 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.041 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.001 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 1.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 187.8 s / 43.4 s; tuned 24-strategy portfolio, 24 cores: 4.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   8 main;    4 non-degeneracy;    1 order/orientation)
%            Predicates used         : collinear, congruent, ratio = ..., sameOrientation, not_equal, parallel
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: o c = segment o c; d = free d; a x = trisegment a x o c; b y = trisegment b y
%            o d; a1 = mirror a1 a o; c1 = mirror c1 c o; b1 = mirror b1 b o; d1 = mirror d1 d o ? para a1 b1
%            c d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 205 -> 27; proved
%            again with the full ADGlib (31.685 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 27 -> 23.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 23 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 12.
fof(checking_ordering_r27_aoc_bod,conjecture,
    ! [O,A,A1,C,B,B1,D] :
      ( ( collinear(O,A,A1)
        & collinear(O,A,C)
        & collinear(O,B,B1)
        & collinear(O,B,D)
        & congruent(A1,O,A,O)
        & congruent(B,O,B1,O)
        & ratio(length(A,O),length(C,O)) = r_1_3
        & ratio(length(B,O),length(D,O)) = r_1_3
        & sameOrientation(A,B,O,C,D,O)
        & not_equal(A,A1)
        & not_equal(B,B1)
        & not_equal(A1,B1)
        & not_equal(C,D) )
     => ( parallel(A1,B1,C,D) ) ) ).
