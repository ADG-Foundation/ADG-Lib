%------------------------------------------------------------------------------
% File     : Other_other_E075-25-sss (original name: Other/other/E075-25-sss.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/other/E075-25-sss
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $CB$; $E$ is the midpoint of $AC$; $F$ is the midpoint of
%            $BA$; $G$ is the foot of the perpendicular from $A$ to $BC$. Non-degeneracy: $D$, $E$, $G$ are
%            not collinear, $G \neq B$, $A \neq G$, \ldots (9 in all). Then $\angle[DF,DE] = \angle[GF,GE]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/other/E075-25-sss.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 17.913 s, urr 7.906 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.498 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.879 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.929 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.668 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.504 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.563 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 3.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 99.1 s / not proved; tuned 24-strategy portfolio, 24 cores: 39.5 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   4 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, foot, not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; MIDPOINT D C B; MIDPOINT E A C;
%            MIDPOINT F B A; FOOT G A B C; LINE F D; LINE D E; LINE F G; LINE G E
%          : JGEX goal: SHOW: EQANGLE F D E F G E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 17 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 17 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 10.
fof(other_other_e075_25_sss,conjecture,
    ! [D,C,B,E,A,F,G] :
      ( ( midpoint(D,C,B)
        & midpoint(E,A,C)
        & midpoint(F,B,A)
        & foot(G,A,B,C)
        & not_collinear(D,E,G)
        & not_equal(G,B)
        & not_equal(A,G)
        & not_equal(B,C)
        & not_equal(C,G)
        & not_equal(F,G)
        & not_equal(D,F)
        & not_equal(D,E)
        & not_equal(G,E) )
     => ( fullAngle(D,F,D,E) = fullAngle(G,F,G,E) ) ) ).
