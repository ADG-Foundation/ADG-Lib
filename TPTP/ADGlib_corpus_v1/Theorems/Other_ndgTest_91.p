%------------------------------------------------------------------------------
% File     : Other_ndgTest_91 (original name: Other/ndgTest/91.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/ndgTest/91
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $KP \perp GF$; $KP1 \perp F1G1$; $F$ is the foot of the perpendicular from $P1$ to
%            $AC$; $F1$ is the foot of the perpendicular from $P$ to $AC$; $G$ is the foot of the
%            perpendicular from $P1$ to $AB$; $G1$ is the foot of the perpendicular from $P$ to $AB$.
%            Non-degeneracy: $A$, $P$, $K$ are not collinear, $P1$, $F$, $G$ are not collinear, $P1$, $P$, $K$
%            are not collinear, \ldots (14 in all). Then $K$, $A$, $P1$, $P$ are concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/ndgTest/91.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 209.878 s, urr 283.95 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 65.898 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 28.217 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 73.192 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.401 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.390 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.600 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.5 s / 2.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 164.7 s.
% Syntax   : Number of points        :   10
%            Number of premises      :   20 (   6 main;   14 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, foot, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O P1 F G P G1 F1 K; CIRCLE O A B C; ON_CIRCLE P1 O A;
%            FOOT F P1 A C; FOOT G P1 A B; ON_CIRCLE P O A; FOOT G1 P A B; FOOT F1 P A C;
%            INTERSECTION_TT K P G F P1 F1 G1
%          : JGEX goal: SHOW: CYCLIC A P1 P K
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 221 -> 24. Cutting premises makes the conjecture stronger.
%          : 2026-11-19: premises cut from 24 to 23, those a Vampire proof uses; the cut conjecture proved
%            again.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 16.
fof(other_ndgtest_91,conjecture,
    ! [A,B,C,P1,P,K,G,F,F1,G1] :
      ( ( perpendicular(K,P,G,F)
        & perpendicular(K,P1,F1,G1)
        & foot(F,P1,A,C)
        & foot(F1,P,A,C)
        & foot(G,P1,A,B)
        & foot(G1,P,A,B)
        & not_collinear(A,P,K)
        & not_collinear(P1,F,G)
        & not_collinear(P1,P,K)
        & not_collinear(P,G1,F1)
        & not_equal(F,A)
        & not_equal(G,A)
        & not_equal(G1,A)
        & not_equal(F1,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(K,P)
        & not_equal(G,F)
        & not_equal(K,P1)
        & not_equal(F1,G1) )
     => ( concyclic(K,A,P1,P) ) ) ).
