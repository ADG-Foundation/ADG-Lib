%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-14-2 (original name: 7_Book/00EE/05/E051-14-2.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-14-2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the midpoint of $BA$; $F$, $H$, $E$ are collinear; $G$, $H$, $B$ are
%            collinear; $F$ is the foot of the perpendicular from $A$ to $CD$; $G$ is the foot of the
%            perpendicular from $B$ to $CD$. Non-degeneracy: $B$, $E$, $H$ are not collinear, $A \neq B$,
%            $A \neq F$, \ldots (8 in all). Then $EF = EG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-14-2.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 22.682 s, urr 17.412 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 4.187 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.718 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.062 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.401 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.461 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.511 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 8.1 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   13 (   5 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, collinear, foot, not_collinear, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; LINE C D; MIDPOINT E B A;
%            FOOT F A C D; FOOT G B C D; LINE E F; LINE E G; ON_LINE H E F; ON_LINE H B G
%          : JGEX goal: SHOW: EQDISTANCE E F E G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 83 -> 20. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 20 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 20 -> 19.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 13.
fof(c_7_book_00ee_05_e051_14_2_needed_axioms,conjecture,
    ! [E,B,A,F,H,G,C,D] :
      ( ( midpoint(E,B,A)
        & collinear(F,H,E)
        & collinear(G,H,B)
        & foot(F,A,C,D)
        & foot(G,B,C,D)
        & not_collinear(B,E,H)
        & not_equal(A,B)
        & not_equal(A,F)
        & not_equal(B,G)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(F,G)
        & not_equal(G,H) )
     => ( congruent(E,F,E,G) ) ) ).
