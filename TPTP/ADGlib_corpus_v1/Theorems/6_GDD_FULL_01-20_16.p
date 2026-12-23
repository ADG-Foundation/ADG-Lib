%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_01-20_16 (original name: 6_GDD_FULL/01-20/16.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/01-20/16
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$, $P$, $A$ are collinear; $O$, $Q$, $B$ are collinear; $TQ \perp AO$;
%            $KP \perp BO$; $T$, $S$, $Q$ are collinear; $K$, $S$, $P$ are collinear. Non-degeneracy:
%            $S \neq Q$, $S \neq P$, $O \neq S$, \ldots (10 in all). Then $OS \perp PQ$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/01-20/16.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.191 s, urr 1.135 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.346 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.231 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.268 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.495 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.394 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.441 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            20.0 s / 3.7 s; 24 / 48 cores: 2.3 s / 0.8 s; tuned 24-strategy portfolio, 24 cores: 0.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   6 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, perpendicular, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B O M P Q D C T K S; TRIANGLE A B O; ON_LINE M A B; FOOT P M A O;
%            FOOT Q M B O; FOOT D B A O; FOOT C A B O; FOOT T Q A O; FOOT K P B O; ON_LINE S Q T;
%            ON_LINE S P K
%          : JGEX goal: SHOW: PERPENDICULAR O S P Q
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 18 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 18 -> 16.
fof(c_6_gdd_full_01_20_16,conjecture,
    ! [O,P,A,Q,B,T,K,S] :
      ( ( collinear(O,P,A)
        & collinear(O,Q,B)
        & perpendicular(T,Q,A,O)
        & perpendicular(K,P,B,O)
        & collinear(T,S,Q)
        & collinear(K,S,P)
        & not_equal(S,Q)
        & not_equal(S,P)
        & not_equal(O,S)
        & not_equal(P,Q)
        & not_equal(P,K)
        & not_equal(A,O)
        & not_equal(O,P)
        & not_equal(B,O)
        & not_equal(O,Q)
        & not_equal(Q,T) )
     => ( perpendicular(O,S,P,Q) ) ) ).
