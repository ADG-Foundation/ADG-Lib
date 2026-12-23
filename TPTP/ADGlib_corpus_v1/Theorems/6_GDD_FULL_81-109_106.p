%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_106 (original name: 6_GDD_FULL/81-109/106.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/106
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $Q1$, $P0$, $Q4$ are collinear; $Q2$, $P0$, $Q0$ are collinear; $Q3$, $P1$, $Q1$ are
%            collinear; $Q3$, $P2$, $Q1$ are collinear; $Q2$, $P2$, $Q4$ are collinear; $Q0$, $P3$, $Q3$ are
%            collinear; $Q2$, $P3$, $Q4$ are collinear; $Q1$, $P4$, $Q4$ are collinear; $Q0$, $P4$, $Q3$ are
%            collinear; $O0$ is the circumcenter of $Q0P0P4$; $O4$ is the circumcenter of $P4P3Q4$; $O3$ is
%            the circumcenter of $P3P2Q3$; $O2$ is the circumcenter of $P1P2Q2$; $O1$ is the circumcenter of
%            $P1Q1P0$; $O0M4 = O0Q0$; $O4M4 = O4Q4$; $O4M3 = O4Q4$; $O3M3 = O3Q3$; $O3M2 = O3Q3$;
%            $O2M2 = O2Q2$; $O2M1 = O2Q2$; $O1M1 = O1Q1$. Non-degeneracy: $Q4$, $Q2$, $P0$ are not collinear,
%            $Q4$, $P3$, $P4$ are not collinear, $Q1$, $P0$, $P1$ are not collinear, \ldots (45 in all). Then
%            $M1$, $M4$, $M3$, $M2$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/106.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, 48-strategy portfolio (the 48 most frequent casc winners of 2026-12-03/04, in parallel, one core each), library c39e1b4, 600 s, 48-core server: 20.096 s (winner lrs+10_64_sil=16000:plsq=on:sp=occurrence:sos=on:urr=full:st=3.6:sd=5:nm=4:ss=included).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 20.353 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.186 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.322 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 72.0 s / 94.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   19
%            Number of premises      :   67 (  22 main;   45 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, circumcenter, congruent, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT Q4 Q1 Q3 Q0 Q2 P0 P1 P2 P3...; PENTAGON Q4 Q1 Q3 Q0 Q2;
%            ON_LINE P0 Q4 Q1; ON_LINE P0 Q0 Q2; ON_LINE P1 Q1 Q3; ON_LINE P1 Q0 Q2; ON_LINE P2 Q1 Q3;
%            ON_LINE P2 Q4 Q2; ON_LINE P3 Q3 Q0; ON_LINE P3 Q4 Q2; ON_LINE P4 Q4 Q1; ON_LINE P4 Q3 Q0;
%            CIRCLE O0 Q0 P0 P4; CIRCLE O4 P4 P3 Q4; CIRCLE O3 P3 P2 Q3; CIRCLE O2 P1 P2 Q2;
%            CIRCLE O1 P1 Q1 P0; ON_CIRCLE M0 O0 Q0; ON_CIRCLE M0 O1 Q1; ON_CIRCLE M4 O0 Q0;
%            ON_CIRCLE M4 O4 Q4; ON_CIRCLE M3 O4 Q4; ON_CIRCLE M3 O3 Q3; ON_CIRCLE M2 O3 Q3;
%            ON_CIRCLE M2 O2 Q2; ON_CIRCLE M1 O2 Q2; ON_CIRCLE M1 O1 Q1
%          : JGEX goal: SHOW: CYCLIC M4 M3 M2 M1
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-25 proved in parts: all 155 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop, the failed ones again on 2026-11-24 on a 48-core server, 300 s); as a whole not proved (casc,
%            48 cores, 1000 s, full library, on a 48-core server); moved from
%            Unknown/newclid_proved_vampire_failed.
%          : 2026-11-25 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 1370 -> 87; the cut _needed_axioms variant proved as a whole in 9.195 s (casc, 48-core
%            server); the cut main file not proved with the full library (casc, 1000 s).
%          : 2026-12-04 moved from Unknown/vampire_proved_in_parts to Theorems: proved as a whole by the 48-strategy portfolio (Theorems policy since 2026-12-04: all conjectures proved by one approach, currently the portfolio).
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 87 -> 74.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 70 -> 67.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed): 74 -> 70.
fof(c_6_gdd_full_81_109_106,conjecture,
    ! [Q1,P0,Q4,Q2,Q0,Q3,P1,P2,P3,P4,O0,O4,O3,O2,O1,M4,M3,M2,M1] :
      ( ( collinear(Q1,P0,Q4)
        & collinear(Q2,P0,Q0)
        & collinear(Q3,P1,Q1)
        & collinear(Q3,P2,Q1)
        & collinear(Q2,P2,Q4)
        & collinear(Q0,P3,Q3)
        & collinear(Q2,P3,Q4)
        & collinear(Q1,P4,Q4)
        & collinear(Q0,P4,Q3)
        & circumcenter(O0,Q0,P0,P4)
        & circumcenter(O4,P4,P3,Q4)
        & circumcenter(O3,P3,P2,Q3)
        & circumcenter(O2,P1,P2,Q2)
        & circumcenter(O1,P1,Q1,P0)
        & congruent(O0,M4,O0,Q0)
        & congruent(O4,M4,O4,Q4)
        & congruent(O4,M3,O4,Q4)
        & congruent(O3,M3,O3,Q3)
        & congruent(O3,M2,O3,Q3)
        & congruent(O2,M2,O2,Q2)
        & congruent(O2,M1,O2,Q2)
        & congruent(O1,M1,O1,Q1)
        & not_collinear(Q4,Q2,P0)
        & not_collinear(Q4,P3,P4)
        & not_collinear(Q1,P0,P1)
        & not_collinear(Q3,P2,P3)
        & not_collinear(Q0,P0,P4)
        & not_collinear(Q2,P1,P2)
        & not_collinear(P2,P3,M3)
        & not_collinear(M4,M3,M2)
        & not_collinear(M4,M3,M1)
        & not_equal(P0,Q4)
        & not_equal(P0,Q0)
        & not_equal(P1,Q1)
        & not_equal(P2,Q4)
        & not_equal(P3,Q3)
        & not_equal(P3,Q4)
        & not_equal(P4,Q4)
        & not_equal(Q4,Q1)
        & not_equal(Q4,Q2)
        & not_equal(Q4,M4)
        & not_equal(Q4,M3)
        & not_equal(Q1,Q3)
        & not_equal(Q1,P0)
        & not_equal(Q1,M1)
        & not_equal(Q3,Q0)
        & not_equal(Q0,P4)
        & not_equal(Q0,M4)
        & not_equal(Q2,P0)
        & not_equal(Q2,P2)
        & not_equal(Q2,P3)
        & not_equal(Q2,M1)
        & not_equal(P0,M4)
        & not_equal(P0,M1)
        & not_equal(P1,P2)
        & not_equal(P1,M1)
        & not_equal(P2,P3)
        & not_equal(P2,M2)
        & not_equal(P2,M1)
        & not_equal(P3,P4)
        & not_equal(P3,M4)
        & not_equal(P3,M2)
        & not_equal(P4,M4)
        & not_equal(M4,M3)
        & not_equal(M4,M1)
        & not_equal(M3,M2)
        & not_equal(M2,M1) )
     => ( (concyclic(M1,M4,M3,M2)) ) ) ).
