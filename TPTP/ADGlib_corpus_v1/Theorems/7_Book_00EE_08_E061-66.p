%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E061-66 (original name: 7_Book/00EE/08/E061-66.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E061-66
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $\angle[AB,AC] = 120^\circ$; $D$, $F$, $A$ are collinear; $E$, $F$, $B$ are
%            collinear; $G$ is the circumcenter of $BCA$; $D$ is the foot of the perpendicular from $A$ to
%            $BC$; $E$ is the foot of the perpendicular from $B$ to $AC$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $A$, $F$, $G$ are not collinear, $B$, $D$, $E$ are not collinear, \ldots (9 in
%            all). Then $AF = AG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E061-66.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 98.735 s, urr 621.87 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 26.837 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 16.483 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 28.561 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 6.491 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 6.558 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 9.016 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.1 s / 1.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 47.3 s / 46.5 s; tuned 24-strategy portfolio, 24 cores: 14.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   6 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : fullAngle = ..., collinear, circumcenter, foot, not_collinear,
%                                      not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; S_ANGLE B A C 60; FOOT D A B C; FOOT E B A C;
%            ON_LINE F A D; ON_LINE F B E; CIRCUMCENTER G B C A
%          : JGEX goal: SHOW: EQDISTANCE A F A G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the ADGlib restricted to the 90
%            most used axioms: 61 -> 33; proved again with the full ADGlib (74.538 s). Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-18: premises cut from 33 to 32, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 32 -> 29.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 29 -> 28.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 28 -> 14.
fof(c_7_book_00ee_08_e061_66,conjecture,
    ! [A,B,C,D,F,E,G] :
      ( ( fullAngle(A,B,A,C) = deg_120
        & collinear(D,F,A)
        & collinear(E,F,B)
        & circumcenter(G,B,C,A)
        & foot(D,A,B,C)
        & foot(E,B,A,C)
        & not_collinear(A,B,C)
        & not_collinear(A,F,G)
        & not_collinear(B,D,E)
        & not_collinear(B,F,G)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(C,F)
        & not_equal(A,B) )
     => ( congruent(A,F,A,G) ) ) ).
