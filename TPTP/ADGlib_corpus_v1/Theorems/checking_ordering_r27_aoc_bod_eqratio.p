%------------------------------------------------------------------------------
% File     : checking_ordering_r27_aoc_bod_eqratio (original name: checking_ordering_r27_aoc_bod_eqratio, large_examples.txt) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : Checking ordering r27 aoc bod eqratio
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$, $A$, $A1$ are collinear; $O$, $A$, $C$ are collinear; $O$, $B$, $B1$ are
%            collinear; $O$, $B$, $D$ are collinear; $Y$, $D$, $O$ are collinear; $A1O = AO$; $BO = BY$;
%            $BO = B1O$; $BY = DY$; $\frac{AO}{CO} = \frac{1}{3}$; $\frac{BO}{DO} = \frac{1}{3}$.
%            Non-degeneracy: $D \neq O$, $C \neq A1$, $D \neq B1$, \ldots (7 in all). Order and orientation:
%            $B1$ lies between $D$ and $O$ exactly when $D$ lies between $B1$ and $Y$; \ldots (2 in all). Then
%            $\frac{A1C}{A1O} = \frac{B1D}{B1O}$.
%
% Refs     : [SXF+24] Sicca et al., Newclid: A User-Friendly Replacement for AlphaGeometry, 2024;
%            https://github.com/Newclid/Newclid (commit ac65507).
% Source   : [SXF+24] newclid/problems_datasets/large_examples.txt, entry
%            checking_ordering_r27_aoc_bod_eqratio
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.08 s, urr 3.201 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.871 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.728 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.217 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.647 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.645 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.585 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            198.0 s / 198.4 s; 24 / 48 cores: 2.8 s / 2.3 s; tuned 24-strategy portfolio, 24 cores: 0.5 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   20 (  11 main;    7 non-degeneracy;    2 order/orientation)
%            Predicates used         : collinear, congruent, ratio = ..., sameBetweenness, not_equal
%
% Comments : Source: Newclid.
%          : Newclid dataset large_examples.txt: Larger problems previously part of examples, they were
%            developed to check individual features of the engine or try olympiad problems. Now part of the
%            regression tests.
%          : Newclid statement: o c = segment o c; d = free d; a x = trisegment a x o c; b y = trisegment b y
%            o d; a1 = mirror a1 a o; c1 = mirror c1 c o; b1 = mirror b1 b o; d1 = mirror d1 d o ? eqratio o
%            a1 a1 c o b1 b1 d
%          : Newclid diagram seed: 0
%          : Built by Newclid's JGEXProblemBuilder, translated automatically.
%          : Rerun: 2026-11-17 all 27 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 27 -> 20.
fof(checking_ordering_r27_aoc_bod_eqratio,conjecture,
    ! [O,A,A1,C,B,B1,D,Y] :
      ( ( collinear(O,A,A1)
        & collinear(O,A,C)
        & collinear(O,B,B1)
        & collinear(O,B,D)
        & collinear(Y,D,O)
        & congruent(A1,O,A,O)
        & congruent(B,O,B,Y)
        & congruent(B,O,B1,O)
        & congruent(B,Y,D,Y)
        & ratio(length(A,O),length(C,O)) = r_1_3
        & ratio(length(B,O),length(D,O)) = r_1_3
        & sameBetweenness(D,B1,O,B1,D,Y)
        & sameBetweenness(A1,O,C,B1,Y,D)
        & not_equal(D,O)
        & not_equal(C,A1)
        & not_equal(D,B1)
        & not_equal(O,A1)
        & not_equal(Y,B1)
        & not_equal(C,O)
        & not_equal(B,O) )
     => ( ratio(length(A1,C),length(A1,O)) = ratio(length(B1,D),length(B1,O)) ) ) ).
