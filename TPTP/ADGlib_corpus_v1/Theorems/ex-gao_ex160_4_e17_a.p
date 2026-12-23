%------------------------------------------------------------------------------
% File     : ex-gao_ex160_4_e17_a (original name: ex-gao/ex160/4/e17_a.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example ex-gao/ex160/4/e17_a
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB = BC$; $AB \parallel CD$; $AD \parallel BC$; $AB \perp BC$; $C$, $E$, $A$ are
%            collinear; $F$ is the foot of the perpendicular from $E$ to $AD$; $G$ is the foot of the
%            perpendicular from $E$ to $DC$; $H$ is the foot of the perpendicular from $E$ to $BC$.
%            Non-degeneracy: $A$, $F$, $H$ are not collinear, $H \neq B$, $A \neq B$, \ldots (8 in all). Order
%            and orientation: $AFG$ and $BFE$ have the same orientation; \ldots (2 in all). Then $FG = BE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/ex-gao/ex160/4/e17_a.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 265.222 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 268.913 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 156.009 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 691.682 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 195.844 s (premise-cut version, last round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 385.470 s (constructive form 12-06 (square/parallelogram given by its defining properties only)).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 273.254 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.4 s / 5.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :    8
%            Number of premises      :   18 (   8 main;    8 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, parallel, perpendicular, collinear, sameOrientation, foot,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; SQUARE A B C D; LINE A C; ON_LINE E A C; FOOT F E A D;
%            FOOT G E D C; LINE B E; LINE F G; FOOT H E B C
%          : JGEX goal: SHOW: EQDISTANCE F G B E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 179.11 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 95 -> 40. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 265.222 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 40 -> 38.
%          : Premises: 2026-12-04 (last round) premises not used by the portfolio proof of the final-round version removed: 38 -> 37.
%          : Premises: 2026-12-06 (agreed) the JGEX construction(s) kept in constructive form only (the translator expands them into
%            more properties than needed): SQUARE ABCD: removed congruent(B,C,C,D), perpendicular(A,C,B,D); added congruent(A,B,B,C).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 36 -> 18.
fof(ex_gao_ex160_4_e17_a,conjecture,
    ! [A,B,C,D,E,F,G,H] :
      ( ( congruent(A,B,B,C)
        & parallel(A,B,C,D)
        & parallel(A,D,B,C)
        & perpendicular(A,B,B,C)
        & collinear(C,E,A)
        & sameOrientation(A,F,G,B,F,E)
        & sameOrientation(A,C,G,A,H,C)
        & foot(F,E,A,D)
        & foot(G,E,D,C)
        & foot(H,E,B,C)
        & not_collinear(A,F,H)
        & not_equal(H,B)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(E,G)
        & not_equal(E,H) )
     => ( congruent(F,G,B,E) ) ) ).
