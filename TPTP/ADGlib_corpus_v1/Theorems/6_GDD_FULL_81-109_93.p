%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_93 (original name: 6_GDD_FULL/81-109/93.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/93
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OD1 = OA$; $OD = OD1$; $O$, $D$, $D1$ are collinear; $F$ is the foot of the
%            perpendicular from $D$ to $AC$; $F1$ is the foot of the perpendicular from $D1$ to $AC$; $G$ is
%            the foot of the perpendicular from $D$ to $AB$; $G1$ is the foot of the perpendicular from $D1$
%            to $AB$. Non-degeneracy: $D \neq D1$, $F \neq A$, $G \neq A$, \ldots (14 in all). Then
%            $G1F1 \perp GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/93.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 90.383 s, urr 127.822 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 11.607 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.057 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 17.324 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.301 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.349 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.299 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.8 s / 4.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 51.5 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   21 (   7 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, foot, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D1 D F G G1 F1; TRIANGLE A B C; CIRCLE O A B C;
%            ON_CIRCLE D1 O A; LINE O D1; ON_CIRCLE D O D1; ON_LINE D D1 O; FOOT F D A C; FOOT G D A B;
%            FOOT G1 D1 A B; FOOT F1 D1 A C; LINE G F; LINE F1 G1
%          : JGEX goal: SHOW: PERPENDICULAR G1 F1 G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 37 -> 25.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 25 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 21.
fof(c_6_gdd_full_81_109_93,conjecture,
    ! [O,A,B,C,D1,D,F,F1,G,G1] :
      ( ( congruent(O,D1,O,A)
        & congruent(O,D,O,D1)
        & collinear(O,D,D1)
        & foot(F,D,A,C)
        & foot(F1,D1,A,C)
        & foot(G,D,A,B)
        & foot(G1,D1,A,B)
        & not_equal(D,D1)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(G1,A)
        & not_equal(F1,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(O,D1)
        & not_equal(D,F)
        & not_equal(D,G)
        & not_equal(D1,F1)
        & not_equal(D1,G1)
        & not_equal(G1,F1)
        & not_equal(G,F) )
     => ( perpendicular(G1,F1,G,F) ) ) ).
