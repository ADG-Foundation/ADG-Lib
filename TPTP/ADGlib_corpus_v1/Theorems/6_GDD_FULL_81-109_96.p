%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_81-109_96 (original name: 6_GDD_FULL/81-109/96.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/81-109/96
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AS,AB] = \angle[AC,AA1]$; $A1$, $N$, $A$ are collinear; $G$ is the foot of
%            the perpendicular from $N$ to $AB$; $H$ is the foot of the perpendicular from $N$ to $AC$.
%            Non-degeneracy: $N$, $G$, $H$ are not collinear, $G \neq A$, $H \neq A$, \ldots (8 in all). Then
%            $GH \perp AS$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/81-109/96.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 13.306 s, urr 9.566 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.099 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.273 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.301 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.005 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.156 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.054 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            153.6 s / 153.6 s; 24 / 48 cores: 6.2 s / 3.5 s; tuned 24-strategy portfolio, 24 cores: 2.6 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   12 (   4 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, foot, not_collinear, not_equal,
%                                      perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C A1 S N G H; TRIANGLE A B C; MIDPOINT A1 C B; LINE A A1;
%            ON_ALINE S A B C A A1; ON_LINE S B C; ON_LINE N A A1; FOOT G N A B; FOOT H N A C; LINE G H
%          : JGEX goal: SHOW: PERPENDICULAR G H A S
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 16 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 16 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 11.
fof(c_6_gdd_full_81_109_96,conjecture,
    ! [A,S,B,C,A1,N,G,H] :
      ( ( fullAngle(A,S,A,B) = fullAngle(A,C,A,A1)
        & collinear(A1,N,A)
        & foot(G,N,A,B)
        & foot(H,N,A,C)
        & not_collinear(N,G,H)
        & not_equal(G,A)
        & not_equal(H,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,A1)
        & not_equal(A,S)
        & not_equal(G,H) )
     => ( perpendicular(G,H,A,S) ) ) ).
