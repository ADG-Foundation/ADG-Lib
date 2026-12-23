%------------------------------------------------------------------------------
% File     : Other_ndgTest_49 (original name: Other/ndgTest/49.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/ndgTest/49
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DB \perp CA$; $P$ is the midpoint of $BA$; $Q$ is the midpoint of $CB$; $R$ is the
%            midpoint of $DC$; $S$ is the midpoint of $AD$; $R$, $O$, $P$ are collinear; $S$, $O$, $Q$ are
%            collinear. Non-degeneracy: $Q$, $R$, $S$ are not collinear, $R$, $S$, $O$ are not collinear,
%            $A \neq C$, \ldots (10 in all). Then $OS = OR$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/ndgTest/49.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 6.315 s, urr 20.596 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.830 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.703 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.056 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.106 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.002 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.052 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 154.0 s / 109.0 s; tuned 24-strategy portfolio, 24 cores: 8.3 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, midpoint, collinear, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A C B D P Q R S O; ON_TLINE D B C A; MIDPOINT P B A; MIDPOINT Q C B;
%            MIDPOINT R D C; MIDPOINT S A D; INTERSECTION_LL O P R Q S
%          : JGEX goal: SHOW: EQDISTANCE O S O R
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 90
%            most used axioms: 126 -> 25; proved again with the full ADGlib (11.912 s). Cutting premises makes
%            the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 25 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 17.
fof(other_ndgtest_49,conjecture,
    ! [D,B,C,A,P,Q,R,S,O] :
      ( ( perpendicular(D,B,C,A)
        & midpoint(P,B,A)
        & midpoint(Q,C,B)
        & midpoint(R,D,C)
        & midpoint(S,A,D)
        & collinear(R,O,P)
        & collinear(S,O,Q)
        & not_collinear(Q,R,S)
        & not_collinear(R,S,O)
        & not_equal(A,C)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(C,B)
        & not_equal(C,D)
        & not_equal(B,D)
        & not_equal(P,Q)
        & not_equal(P,S) )
     => ( congruent(O,S,O,R) ) ) ).
