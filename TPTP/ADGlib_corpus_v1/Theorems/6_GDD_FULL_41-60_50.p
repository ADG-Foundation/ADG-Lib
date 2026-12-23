%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_41-60_50 (original name: 6_GDD_FULL/41-60/50.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/41-60/50
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ACB$; $OD = OB$; $M$, $D$, $B$ are collinear; $P$ is the
%            midpoint of $BA$; $R$ is the midpoint of $DC$; $M$ is the foot of the perpendicular from $B$ to
%            $AC$. Non-degeneracy: $A$, $C$, $B$ are not collinear, $D \neq B$, $A \neq C$, \ldots (10 in
%            all). Then $PO \parallel MR$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/41-60/50.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 9.92 s, urr 96.566 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.776 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.078 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 17.142 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 5.381 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.330 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.379 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 13.0 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   6 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, midpoint, foot, not_collinear,
%                                      not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A C M B O D P R J; LINE A C; ON_LINE M A C; ON_TLINE M B A C;
%            CIRCLE O A C B; ON_CIRCLE D O B; ON_LINE D B M; MIDPOINT P B A; MIDPOINT R D C; LINE B A;
%            LINE C D; LINE M O; LINE P R; ON_LINE J M O; ON_LINE J P R
%          : JGEX goal: SHOW: PARALLEL P O M R
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 96.399 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 125 -> 27. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 9.92 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 27 -> 25.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 15.
fof(c_6_gdd_full_41_60_50,conjecture,
    ! [O,A,C,B,D,M,P,R] :
      ( ( circumcenter(O,A,C,B)
        & congruent(O,D,O,B)
        & collinear(M,D,B)
        & midpoint(P,B,A)
        & midpoint(R,D,C)
        & foot(M,B,A,C)
        & not_collinear(A,C,B)
        & not_equal(D,B)
        & not_equal(A,C)
        & not_equal(A,P)
        & not_equal(C,M)
        & not_equal(C,R)
        & not_equal(M,B)
        & not_equal(M,D)
        & not_equal(O,P)
        & not_equal(M,R) )
     => ( parallel(P,O,M,R) ) ) ).
