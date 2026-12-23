%------------------------------------------------------------------------------
% File     : 6_GDD_FULL_21-40_31 (original name: 6_GDD_FULL/21-40/31.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 6_GDD_FULL/21-40/31
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $O$ is the circumcenter of $ABC$; $C1$ is the midpoint of $BA$; $B1$ is the midpoint
%            of $CA$; $C1$, $P$, $O$ are collinear; $C$, $P$, $A$ are collinear; $B1$, $Q$, $O$ are collinear;
%            $B$, $Q$, $A$ are collinear. Non-degeneracy: $A$, $B$, $C$ are not collinear, $B$, $C$, $Q$ are
%            not collinear, $B$, $P$, $Q$ are not collinear, \ldots (11 in all). Then $P$, $Q$, $B$, $C$ are
%            concyclic.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/6_GDD_FULL/21-40/31.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 31.029 s, urr 17.469 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 22.241 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 32.01 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 20.7 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.192 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.379 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.347 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 21.2 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   18 (   7 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, midpoint, collinear, not_collinear, not_equal, concyclic
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C O C1 B1 P Q; TRIANGLE A B C; CIRCLE O A B C; MIDPOINT C1 B A;
%            MIDPOINT B1 C A; LINE C1 O; LINE O B1; ON_LINE P O C1; ON_LINE P A C; ON_LINE Q O B1;
%            ON_LINE Q A B
%          : JGEX goal: SHOW: CYCLIC Q B C P
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 86 -> 37. Cutting premises makes the conjecture stronger.
%          : 2026-11-19: premises cut from 37 to 33, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 33 -> 32.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 32 -> 31.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 31 -> 18.
fof(c_6_gdd_full_21_40_31_needed_axioms,conjecture,
    ! [O,A,B,C,C1,B1,P,Q] :
      ( ( circumcenter(O,A,B,C)
        & midpoint(C1,B,A)
        & midpoint(B1,C,A)
        & collinear(C1,P,O)
        & collinear(C,P,A)
        & collinear(B1,Q,O)
        & collinear(B,Q,A)
        & not_collinear(A,B,C)
        & not_collinear(B,C,Q)
        & not_collinear(B,P,Q)
        & not_equal(P,O)
        & not_equal(P,A)
        & not_equal(Q,O)
        & not_equal(Q,A)
        & not_equal(A,C1)
        & not_equal(A,B1)
        & not_equal(O,C1)
        & not_equal(O,B1) )
     => ( concyclic(P,Q,B,C) ) ) ).
