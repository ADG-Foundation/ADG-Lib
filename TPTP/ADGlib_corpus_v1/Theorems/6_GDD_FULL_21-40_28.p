%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_28 (original name: 6_GDD_FULL/21-40/28.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/28
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AH \perp BC$; $F$ is the foot of the perpendicular from $C$ to $AB$; $P$ is the foot
%            of the perpendicular from $F$ to $AC$; $Q$ is the foot of the perpendicular from $F$ to $AH$; $T$
%            is the foot of the perpendicular from $F$ to $BC$. Non-degeneracy: $F$, $T$, $P$ are not
%            collinear, $Q \neq A$, $P \neq A$, \ldots (11 in all). Then $T$, $P$, $Q$ are collinear.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/28.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 31.19 s, urr 362.216 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.373 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.757 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 11.749 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 4.006 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.836 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.682 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.1 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 36.9 s / 24.7 s; tuned 24-strategy portfolio, 24 cores: 12.7 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   5 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, foot, not_collinear, not_equal, collinear
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C F H T Q P; TRIANGLE A B C; FOOT F C A B; ON_TLINE A H B C;
%            ON_TLINE B H A C; FOOT T F B C; FOOT Q F A H; FOOT P F A C
%          : JGEX goal: SHOW: COLLINEAR P Q T
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 25 -> 23.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 23 -> 22.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 16.
fof(c_6_gdd_full_21_40_28,conjecture,
    ! [A,H,B,C,F,P,Q,T] :
      ( ( perpendicular(A,H,B,C)
        & foot(F,C,A,B)
        & foot(P,F,A,C)
        & foot(Q,F,A,H)
        & foot(T,F,B,C)
        & not_collinear(F,T,P)
        & not_equal(Q,A)
        & not_equal(P,A)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(C,T)
        & not_equal(C,P)
        & not_equal(F,Q)
        & not_equal(Q,P) )
     => ( collinear(T,P,Q) ) ) ).
