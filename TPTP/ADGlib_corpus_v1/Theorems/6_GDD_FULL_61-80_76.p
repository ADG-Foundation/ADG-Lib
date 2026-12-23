%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_61-80_76 (original name: 6_GDD_FULL/61-80/76.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/61-80/76
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $G$ is the midpoint of $CB$; $G$, $E$, $O$ are
%            collinear; $OE = OA$; $N$ is the circumcenter of $KGH$; $H$ is the foot of the perpendicular from
%            $A$ to $OG$; $K$ is the foot of the perpendicular from $E$ to $AB$. Non-degeneracy: $A$, $B$, $C$
%            are not collinear, $A$, $K$, $H$ are not collinear, $B$, $G$, $E$ are not collinear, \ldots (10
%            in all). Then $EK \perp KN$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/61-80/76.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 471.7 s, urr 252.69 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 50.533 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 69.142 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 39.112 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 18.310 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 13.739 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 13.666 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 4.0 s / 4.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 18.2 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, midpoint, collinear, congruent, foot, not_collinear,
%                                      not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O G E K H N; TRIANGLE A B C; CIRCLE O A B C; MIDPOINT G C B;
%            LINE O G; ON_LINE E O G; ON_CIRCLE E O A; FOOT K E A B; FOOT H A O G; CIRCLE N K G H
%          : JGEX goal: SHOW: PERPENDICULAR E K K N
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 3160.97 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 125 -> 34. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 471.7 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 34 -> 33.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 33 -> 32.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 32 -> 16.
fof(c_6_gdd_full_61_80_76,conjecture,
    ! [O,A,B,C,G,E,N,K,H] :
      ( ( circumcenter(O,A,B,C)
        & midpoint(G,C,B)
        & collinear(G,E,O)
        & congruent(O,E,O,A)
        & circumcenter(N,K,G,H)
        & foot(H,A,O,G)
        & foot(K,E,A,B)
        & not_collinear(A,B,C)
        & not_collinear(A,K,H)
        & not_collinear(B,G,E)
        & not_collinear(G,K,H)
        & not_equal(A,B)
        & not_equal(B,K)
        & not_equal(O,G)
        & not_equal(E,K)
        & not_equal(E,H)
        & not_equal(K,N) )
     => ( perpendicular(E,K,K,N) ) ) ).
