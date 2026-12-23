%------------------------------------------------------------------------------
% File     : Other_ndgTest_16 (original name: Other/ndgTest/16.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/ndgTest/16
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $T$, $S$, $Q$ are collinear; $K$, $S$, $P$ are collinear; $K$ is the foot of the
%            perpendicular from $P$ to $BO$; $P$ is the foot of the perpendicular from $M$ to $AO$; $Q$ is the
%            foot of the perpendicular from $M$ to $BO$; $T$ is the foot of the perpendicular from $Q$ to
%            $AO$. Non-degeneracy: $S \neq Q$, $S \neq P$, $A \neq O$, \ldots (12 in all). Then $OS \perp PQ$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/ndgTest/16.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.137 s, urr 5.026 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.455 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.601 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.415 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.544 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.335 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.291 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            54.9 s / 20.5 s; 24 / 48 cores: 1.8 s / 1.4 s; tuned 24-strategy portfolio, 24 cores: 0.5 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   18 (   6 main;   12 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, foot, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B O M P Q D C T K S; ON_LINE M A B; FOOT P M A O; FOOT Q M B O;
%            FOOT D B A O; FOOT C A B O; FOOT T Q A O; FOOT K P B O; INTERSECTION_LL S Q T P K
%          : JGEX goal: SHOW: PERPENDICULAR O S P Q
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 205 -> 20.
%            Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 20 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 18.
fof(other_ndgtest_16,conjecture,
    ! [B,M,A,T,S,Q,K,P,O] :
      ( ( collinear(T,S,Q)
        & collinear(K,S,P)
        & foot(K,P,B,O)
        & foot(P,M,A,O)
        & foot(Q,M,B,O)
        & foot(T,Q,A,O)
        & not_equal(S,Q)
        & not_equal(S,P)
        & not_equal(A,O)
        & not_equal(B,O)
        & not_equal(O,P)
        & not_equal(O,Q)
        & not_equal(O,S)
        & not_equal(M,P)
        & not_equal(M,Q)
        & not_equal(P,Q)
        & not_equal(P,K)
        & not_equal(Q,T) )
     => ( perpendicular(O,S,P,Q) ) ) ).
