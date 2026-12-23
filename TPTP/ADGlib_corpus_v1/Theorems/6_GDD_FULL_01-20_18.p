%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_18 (original name: 6_GDD_FULL/01-20/18.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/18
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ACK$; $ON = OA$; $K$, $B$, $A$ are collinear; $N$, $B$,
%            $C$ are collinear; $G$ is the circumcenter of $ACB$; $O1$ is the circumcenter of $KNB$;
%            $GM = GA$; $O1M = O1K$. Non-degeneracy: $A$, $C$, $K$ are not collinear, $A$, $C$, $B$ are not
%            collinear, $A$, $O$, $M$ are not collinear, \ldots (9 in all). Then $BM \perp MO$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/18.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 182.293 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 96.512 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 134.326 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 188.601 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4 with 7 constant facts moved to unused, 1000 s, 48-core server: 14.299 s (premise-cut version, last round of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.239 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.098 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.3 s / 3.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 37.8 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   8 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A C K O N B G O1 M; CIRCLE O A C K; ON_CIRCLE N O A; LINE K A;
%            LINE A C; LINE C N; LINE N K; ON_LINE B A K; ON_LINE B C N; CIRCLE G A C B; CIRCLE O1 K N B;
%            ON_CIRCLE M G A; ON_CIRCLE M O1 K; LINE O M
%          : JGEX goal: SHOW: PERPENDICULAR B M M O
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 40.077 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 139 -> 44. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 182.293 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 44 -> 41.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 41 -> 40.
%          : Premises: 2026-12-04 (final round) premises not used by the portfolio proof of the cut version removed: 40 -> 39.
%          : Premises: 2026-12-04 (last round) premises not used by the portfolio proof of the final-round version removed: 39 -> 38.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 38 -> 16.
fof(c_6_gdd_full_01_20_18,conjecture,
    ! [O,A,C,K,N,B,G,O1,M] :
      ( ( circumcenter(O,A,C,K)
        & congruent(O,N,O,A)
        & collinear(K,B,A)
        & collinear(N,B,C)
        & circumcenter(G,A,C,B)
        & circumcenter(O1,K,N,B)
        & congruent(G,M,G,A)
        & congruent(O1,M,O1,K)
        & not_collinear(A,C,K)
        & not_collinear(A,C,B)
        & not_collinear(A,O,M)
        & not_collinear(K,N,B)
        & not_equal(A,N)
        & not_equal(C,N)
        & not_equal(N,M)
        & not_equal(B,M)
        & not_equal(M,O) )
     => ( perpendicular(B,M,M,O) ) ) ).
