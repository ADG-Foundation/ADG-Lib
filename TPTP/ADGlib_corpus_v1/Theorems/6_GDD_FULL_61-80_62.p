%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_62 (original name: 6_GDD_FULL/61-80/62.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/62
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the circumcenter of $ABC$; $DE = DA$; $F$ is the midpoint of $CE$; $G$ is the
%            midpoint of $AE$; $FH = FE$; $GH = GE$; $B$, $I$, $A$ are collinear; $GI = GE$; $J$ is the
%            midpoint of $BE$; $FK = FE$; $JK = JB$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $A$,
%            $E$, $I$ are not collinear, $A$, $H$, $I$ are not collinear, \ldots (10 in all). Then $K$, $I$,
%            $H$ are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/62.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 32.686 s (2026-11-26).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 30.519 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 29.401 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 32.018 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 26.495 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.079 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.204 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 8.3 s / 8.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 108.1 s.
% Syntax   : Number of points        :   11
%            Number of premises      :   21 (  11 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, midpoint, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I J K; CIRCLE D A B C; ON_CIRCLE E D A;
%            QUADRANGLE A B C E; MIDPOINT F C E; MIDPOINT G A E; CIRCLE F E; CIRCLE G E; ON_CIRCLE H F E;
%            ON_CIRCLE H G E; ON_LINE I A B; ON_CIRCLE I G E; LINE B E; MIDPOINT J B E; CIRCLE J B;
%            ON_CIRCLE K F E; ON_CIRCLE K J B
%          : JGEX goal: SHOW: COLLINEAR I H K
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-25 proved in parts: all 63 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop; failed ones again on 2026-11-24 on a 48-core server, 300 s; the last one, step 38, on
%            2026-11-25 on the same server, 1000 s: urr 23.1 s, casc 302.9 s); as a whole not proved earlier on a
%            laptop, not yet tried on the 48-core server; moved from Unknown/newclid_proved_vampire_failed.
%          : 2026-11-26 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 234 -> 36; the cut conjecture proved as a whole with the full library (casc, 48-core
%            server, 32.686 s); moved from Unknown/vampire_proved_in_parts.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 36 -> 34.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 34 -> 21.
fof(c_6_gdd_full_61_80_62,conjecture,
    ! [D,A,B,C,E,F,G,H,I,J,K] :
      ( ( circumcenter(D,A,B,C)
        & congruent(D,E,D,A)
        & midpoint(F,C,E)
        & midpoint(G,A,E)
        & congruent(F,H,F,E)
        & congruent(G,H,G,E)
        & collinear(B,I,A)
        & congruent(G,I,G,E)
        & midpoint(J,B,E)
        & congruent(F,K,F,E)
        & congruent(J,K,J,B)
        & not_collinear(A,B,C)
        & not_collinear(A,E,I)
        & not_collinear(A,H,I)
        & not_collinear(E,H,K)
        & not_equal(A,G)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(E,F)
        & not_equal(E,J)
        & not_equal(F,J) )
     => ( collinear(K,I,H) ) ) ).
