%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_04 (original name: 6_GDD_FULL/01-20/04.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/04
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $Q$ is the midpoint of $CB$; $J$ is the midpoint of
%            $SQ$; $J$ is the midpoint of $MO$. Non-degeneracy: $A$, $B$, $C$ are not collinear, $B \neq Q$,
%            $O \neq Q$, \ldots (5 in all). Then $SM \perp BC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/04.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.124 s, urr 85.506 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.392 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 2.117 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.593 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.341 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.341 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.241 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 9.1 s / 3.9 s; tuned 24-strategy portfolio, 24 cores: 1.4 s.
% Syntax   : Number of points        :    8
%            Number of premises      :    9 (   4 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, midpoint, not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O D Q S J M I; CIRCLE O A B C; ON_CIRCLE D O A;
%            QUADRANGLE B C D A; MIDPOINT Q C B; MIDPOINT S A D; LINE S Q; MIDPOINT J S Q; LINE O J;
%            REFLECTION M O J; LINE Q M; ON_LINE I A D; ON_LINE I B C; LINE M I; LINE S M
%          : JGEX goal: SHOW: PERPENDICULAR S M B C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 67.879 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 165 -> 16. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 3.124 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 16 -> 13.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 8.
fof(c_6_gdd_full_01_20_04,conjecture,
    ! [O,A,B,C,Q,S,J,M] :
      ( ( circumcenter(O,A,B,C)
        & midpoint(Q,C,B)
        & midpoint(J,S,Q)
        & midpoint(J,M,O)
        & not_collinear(A,B,C)
        & not_equal(B,Q)
        & not_equal(O,Q)
        & not_equal(S,M)
        & not_equal(B,C) )
     => ( perpendicular(S,M,B,C) ) ) ).
