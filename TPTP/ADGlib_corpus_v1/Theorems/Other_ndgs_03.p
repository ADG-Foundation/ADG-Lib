%------------------------------------------------------------------------------
% File     : Other_ndgs_03 (original name: Other/ndgs/03.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/ndgs/03
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$ is the midpoint of $CB$; $D$ is the foot of the perpendicular from $B$ to $AC$;
%            $E$ is the foot of the perpendicular from $C$ to $AB$; $G$ is the foot of the perpendicular from
%            $F$ to $DE$. Non-degeneracy: $E$, $F$, $G$ are not collinear, $G \neq D$, $A \neq B$, \ldots (9
%            in all). Then $GE = GD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/ndgs/03.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 15.893 s, urr 101.714 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 15.160 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 15.529 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 14.012 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.955 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.375 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 5.076 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            52.3 s / 54.9 s; 24 / 48 cores: 4.0 s / 2.7 s; tuned 24-strategy portfolio, 24 cores: 2.3 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   4 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, foot, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; FOOT D B A C; FOOT E C A B; MIDPOINT F C B; FOOT G F D E
%          : JGEX goal: SHOW: EQDISTANCE G E G D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 120
%            most used axioms: 57 -> 22; proved again with the full ADGlib (221.100 s). Cutting premises makes
%            the conjecture stronger.
%          : Rerun: 2026-11-17 2026-11-17 proved again on the current axioms with the 90 most used ADGlib
%            axioms (-s -11 -urr full) in 3.039 s; cut 22 -> 18 not proved again, premises kept; 28 axioms
%            used..
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 22 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 13.
fof(other_ndgs_03,conjecture,
    ! [F,C,B,D,G,E,A] :
      ( ( midpoint(F,C,B)
        & foot(D,B,A,C)
        & foot(E,C,A,B)
        & foot(G,F,D,E)
        & not_collinear(E,F,G)
        & not_equal(G,D)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( congruent(G,E,G,D) ) ) ).
