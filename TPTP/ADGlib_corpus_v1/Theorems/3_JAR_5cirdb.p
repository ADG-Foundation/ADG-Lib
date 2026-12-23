%------------------------------------------------------------------------------
% File     : 3_JAR_5cirdb (original name: 3_JAR/5cirdb.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 3_JAR/5cirdb
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $P3$, $Q1$, $P1$ are collinear; $P5$, $Q1$, $P2$ are collinear; $P3$, $Q2$, $P1$ are
%            collinear; $P4$, $Q2$, $P2$ are collinear; $P4$, $Q3$, $P2$ are collinear; $P4$, $Q4$, $P1$ are
%            collinear; $P5$, $Q4$, $P3$ are collinear; $P5$, $Q5$, $P2$ are collinear; $O1$ is the
%            circumcenter of $P1Q1Q5$; $O2$ is the circumcenter of $P2Q1Q2$; $O3$ is the circumcenter of
%            $P3Q2Q3$; $O4$ is the circumcenter of $P4Q3Q4$; $O5$ is the circumcenter of $P5Q4Q5$;
%            $O1M1 = O1Q1$; $O2M1 = O2Q1$; $O2M2 = O2Q2$; $O3M2 = O3Q2$; $O3M3 = O3Q3$; $O4M3 = O4Q3$;
%            $O5M5 = O5Q5$; $O1M5 = O1Q5$. Non-degeneracy: $P1$, $Q1$, $Q5$ are not collinear, $P1$, $Q1$,
%            $M1$ are not collinear, $P2$, $Q1$, $Q2$ are not collinear, \ldots (52 in all). Then $M5$, $M1$,
%            $M2$, $M3$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/3_JAR/5cirdb.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, 48-strategy portfolio (the 48 most frequent casc winners of 2026-12-03/04, in parallel, one core each), library c39e1b4, 600 s, 48-core server: 63.382 s (winner lrs+10_12_sil=128000:drc=off:sp=unary_frequency:kws=inv_precedence:bd=all:gtg=exists_all:rawr=on).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 66.552 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 83.542 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 66.820 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 82.9 s / 87.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: not proved.
% Syntax   : Number of points        :   19
%            Number of premises      :   73 (  21 main;   52 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, circumcenter, congruent, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT P1 P2 P3 P4 P5 Q1 Q2 Q3 Q4...; INTERSECTION_LL Q1 P1 P3 P2 P5;
%            INTERSECTION_LL Q2 P1 P3 P2 P4; INTERSECTION_LL Q3 P2 P4 P3 P5; INTERSECTION_LL Q4 P1 P4 P3 P5;
%            INTERSECTION_LL Q5 P1 P4 P2 P5; CIRCUMCENTER O1 P1 Q1 Q5; CIRCUMCENTER O2 P2 Q1 Q2;
%            CIRCUMCENTER O3 P3 Q2 Q3; CIRCUMCENTER O4 P4 Q3 Q4; CIRCUMCENTER O5 P5 Q4 Q5;
%            INTERSECTION_CC M1 O1 Q1 O2 Q1; INTERSECTION_CC M2 O2 Q2 O3 Q2; INTERSECTION_CC M3 O3 Q3 O4 Q3;
%            INTERSECTION_CC M4 O4 Q4 O5 Q4; INTERSECTION_CC M5 O5 Q5 O1 Q5
%          : JGEX goal: SHOW: CYCLIC M1 M2 M3 M5
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-25 proved in parts: all 151 steps of Newclid's proof proved by Vampire (2026-11-14 on a
%            laptop, the failed ones again on 2026-11-24 on a 48-core server, 300 s); as a whole not proved (casc,
%            48 cores, 1000 s, full library, on a 48-core server); moved from
%            Unknown/newclid_proved_vampire_failed.
%          : 2026-11-25 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 1368 -> 81; the cut _needed_axioms variant proved as a whole in 201.734 s (casc, 48-core
%            server); the cut main file not proved with the full library (casc, 1000 s).
%          : 2026-12-04 moved from Unknown/vampire_proved_in_parts to Theorems: proved as a whole by the 48-strategy portfolio (Theorems policy since 2026-12-04: all conjectures proved by one approach, currently the portfolio).
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 81 -> 79.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 76 -> 73.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed): 79 -> 76.
fof(c_3_jar_5cirdb,conjecture,
    ! [P3,Q1,P1,P5,P2,Q2,P4,Q3,Q4,Q5,O1,O2,O3,O4,O5,M1,M2,M3,M5] :
      ( ( collinear(P3,Q1,P1)
        & collinear(P5,Q1,P2)
        & collinear(P3,Q2,P1)
        & collinear(P4,Q2,P2)
        & collinear(P4,Q3,P2)
        & collinear(P4,Q4,P1)
        & collinear(P5,Q4,P3)
        & collinear(P5,Q5,P2)
        & circumcenter(O1,P1,Q1,Q5)
        & circumcenter(O2,P2,Q1,Q2)
        & circumcenter(O3,P3,Q2,Q3)
        & circumcenter(O4,P4,Q3,Q4)
        & circumcenter(O5,P5,Q4,Q5)
        & congruent(O1,M1,O1,Q1)
        & congruent(O2,M1,O2,Q1)
        & congruent(O2,M2,O2,Q2)
        & congruent(O3,M2,O3,Q2)
        & congruent(O3,M3,O3,Q3)
        & congruent(O4,M3,O4,Q3)
        & congruent(O5,M5,O5,Q5)
        & congruent(O1,M5,O1,Q5)
        & not_collinear(P1,Q1,Q5)
        & not_collinear(P1,Q1,M1)
        & not_collinear(P2,Q1,Q2)
        & not_collinear(P3,Q2,Q3)
        & not_collinear(P3,Q2,M2)
        & not_collinear(P3,Q4,M5)
        & not_collinear(P4,Q3,Q4)
        & not_collinear(P5,Q4,Q5)
        & not_collinear(Q1,Q2,M1)
        & not_collinear(M1,M2,M3)
        & not_collinear(M2,M3,M5)
        & not_equal(Q1,P1)
        & not_equal(Q1,P2)
        & not_equal(Q2,P2)
        & not_equal(Q4,P1)
        & not_equal(Q4,P3)
        & not_equal(P1,P3)
        & not_equal(P1,O1)
        & not_equal(P1,M5)
        & not_equal(P2,P4)
        & not_equal(P2,P5)
        & not_equal(P2,O2)
        & not_equal(P3,Q2)
        & not_equal(P3,O3)
        & not_equal(P3,M3)
        & not_equal(P4,Q3)
        & not_equal(P4,Q4)
        & not_equal(P4,M3)
        & not_equal(P5,Q4)
        & not_equal(P5,Q5)
        & not_equal(P5,O5)
        & not_equal(Q1,Q2)
        & not_equal(Q1,Q5)
        & not_equal(Q1,O1)
        & not_equal(Q1,O2)
        & not_equal(Q1,M5)
        & not_equal(Q2,Q3)
        & not_equal(Q2,O2)
        & not_equal(Q2,O3)
        & not_equal(Q2,M3)
        & not_equal(Q3,O3)
        & not_equal(Q3,M3)
        & not_equal(Q4,O5)
        & not_equal(Q4,M3)
        & not_equal(Q4,M5)
        & not_equal(Q5,O1)
        & not_equal(Q5,O5)
        & not_equal(Q5,M5)
        & not_equal(M1,M2)
        & not_equal(M1,M5)
        & not_equal(M2,M3)
        & not_equal(M3,M5) )
     => ( (concyclic(M5,M1,M2,M3)) ) ) ).
