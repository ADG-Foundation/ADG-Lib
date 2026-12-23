%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_92 (original name: 6_GDD_FULL/81-109/92.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/92
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $OP1 = OA$; $OP = OA$; $PK \parallel F1G1$; $OK = OA$; $F$ is the foot of the
%            perpendicular from $P$ to $AC$; $F1$ is the foot of the perpendicular from $P1$ to $AC$; $G$ is
%            the foot of the perpendicular from $P$ to $AB$; $G1$ is the foot of the perpendicular from $P1$
%            to $AB$. Non-degeneracy: $P1$, $F1$, $G1$ are not collinear, $F1 \neq A$, $G1 \neq A$, \ldots (15
%            in all). Then $KP1 \parallel GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/92.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 257.184 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 88.947 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 38.029 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 92.243 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.081 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 11.392 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.074 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 6.4 s / 6.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 67.0 s.
% Syntax   : Number of points        :   11
%            Number of premises      :   23 (   8 main;   15 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, parallel, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O P1 F1 G1 P F G K; TRIANGLE A B C; CIRCLE O A B C;
%            ON_CIRCLE P1 O A; FOOT F1 P1 A C; FOOT G1 P1 A B; ON_CIRCLE P O A; FOOT F P A C; FOOT G P A B;
%            LINE G1 F1; LINE F G; ON_PLINE P K F1 G1; ON_CIRCLE K O A
%          : JGEX goal: SHOW: PARALLEL K P1 G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,O,P,A,O,P),
%            sameOrientation(A,O,P1,A,O,P1), sameOrientation(K,O,P,K,O,P), sameOrientation(K,O,P1,K,O,P1)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 40 -> 31. Cutting premises makes the conjecture stronger.
%          : 2026-11-23 proved as a whole (Vampire casc, 48 cores, full library, 218.801 s on a 48-core server;
%            timeout on a 4-core laptop); moved from Unknown/vampire_proved_in_parts. Premises: ground cut (points
%            as constants, each premise a hypothesis, only the 25 axioms used) 31 -> 31.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 31 -> 30.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 30 -> 29.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 29 -> 22.
fof(c_6_gdd_full_81_109_92_needed_axioms,conjecture,
    ! [O,P1,A,P,K,F1,G1,F,C,G,B] :
      ( ( congruent(O,P1,O,A)
        & congruent(O,P,O,A)
        & parallel(P,K,F1,G1)
        & congruent(O,K,O,A)
        & foot(F,P,A,C)
        & foot(F1,P1,A,C)
        & foot(G,P,A,B)
        & foot(G1,P1,A,B)
        & not_collinear(P1,F1,G1)
        & not_equal(F1,A)
        & not_equal(G1,A)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,O)
        & not_equal(A,K)
        & not_equal(P1,K)
        & not_equal(P,K)
        & not_equal(F,P)
        & not_equal(G,P)
        & not_equal(G,F)
        & not_equal(F1,G1) )
     => ( parallel(K,P1,G,F) ) ) ).
