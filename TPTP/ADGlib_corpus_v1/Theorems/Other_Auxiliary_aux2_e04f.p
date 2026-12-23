%------------------------------------------------------------------------------
% File     : Other_Auxiliary_aux2_e04f (original name: Other/Auxiliary/aux2/e04f.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example Other/Auxiliary/aux2/e04f
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $E$ is the midpoint of $CA$; $F$ is the midpoint of $DB$; $F$,
%            $G$, $E$ are collinear; $D$, $G$, $A$ are collinear. Non-degeneracy: $A \neq B$, $C \neq D$,
%            $E \neq F$, \ldots (6 in all). Order and orientation: $ACD$ and $AEG$ have the same orientation;
%            \ldots (2 in all). Then $G$ is the midpoint of $AD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/Other/Auxiliary/aux2/e04f.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 43.51 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 8.793 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 7.137 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 2.33 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.067 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.613 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.662 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 14.2 s / 7.5 s; tuned 24-strategy portfolio, 24 cores: 1.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   5 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : parallel, midpoint, collinear, sameOrientation, sameBetweenness,
%                                      not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRAPEZOID A B C D; LINE D B; LINE A C; MIDPOINT E C A;
%            MIDPOINT F D B; LINE E F; ON_LINE G E F; ON_LINE G A D
%          : JGEX goal: SHOW: MIDPOINT G A D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameside(E,A,C,F,B,D),
%            sameOrientation(A,B,D,D,G,F)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 23 -> 22. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 2026-11-17 proved again on the current axioms with full ADGlib (-s -11 -urr
%            full) in 119.753 s; cut 22 -> 21 not proved again, premises kept; 19 axioms used..
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 22 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 13.
fof(other_auxiliary_aux2_e04f,conjecture,
    ! [A,B,C,D,E,F,G] :
      ( ( parallel(A,B,C,D)
        & midpoint(E,C,A)
        & midpoint(F,D,B)
        & collinear(F,G,E)
        & collinear(D,G,A)
        & sameOrientation(A,C,D,A,E,G)
        & sameBetweenness(A,E,C,B,F,D)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(D,G)
        & not_equal(B,D)
        & not_equal(B,F) )
     => ( midpoint(G,A,D) ) ) ).
