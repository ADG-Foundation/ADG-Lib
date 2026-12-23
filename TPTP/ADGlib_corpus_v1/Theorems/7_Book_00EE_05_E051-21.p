%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-21 (original name: 7_Book/00EE/05/E051-21.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-21
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $F$ is the circumcenter of $BCA$; $FG = FA$; $E$, $G$, $A$ are collinear; $E$, $H$,
%            $A$ are collinear; $D$, $H$, $B$ are collinear; $D$ is the foot of the perpendicular from $B$ to
%            $AC$; $E$ is the foot of the perpendicular from $A$ to $BC$. Non-degeneracy: $A$, $B$, $C$ are
%            not collinear, $E \neq B$, $G \neq A$, \ldots (9 in all). Then $HE = EG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-21.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 123.517 s, urr 135.219 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 38.505 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 82.704 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 57.653 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 30.601 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.629 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 17.569 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 62.3 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   16 (   7 main;    9 non-degeneracy;    0 order/orientation)
%            Predicates used         : circumcenter, congruent, collinear, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; TRIANGLE A B C; FOOT D B A C; FOOT E A B C;
%            CIRCLE F B C A; ON_CIRCLE G F A; ON_LINE G A E; ON_LINE H A E; ON_LINE H B D
%          : JGEX goal: SHOW: EQDISTANCE H E E G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 88 -> 27. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 27 premises used.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 27 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 16.
fof(c_7_book_00ee_05_e051_21_needed_axioms,conjecture,
    ! [F,B,C,A,G,E,H,D] :
      ( ( circumcenter(F,B,C,A)
        & congruent(F,G,F,A)
        & collinear(E,G,A)
        & collinear(E,H,A)
        & collinear(D,H,B)
        & foot(D,B,A,C)
        & foot(E,A,B,C)
        & not_collinear(A,B,C)
        & not_equal(E,B)
        & not_equal(G,A)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(E,G)
        & not_equal(E,H) )
     => ( congruent(H,E,E,G) ) ) ).
