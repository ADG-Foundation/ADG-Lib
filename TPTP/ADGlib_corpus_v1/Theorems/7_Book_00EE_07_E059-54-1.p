%------------------------------------------------------------------------------
% File     : 7_Book_00EE_07_E059-54-1 (original name: 7_Book/00EE/07/E059-54-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/07/E059-54-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $CE = AC$; $EC \perp ED$; $BF \perp AB$; $E$, $F$, $A$
%            are collinear; $F$, $G$, $B$ are collinear; $E$, $G$, $D$ are collinear. Non-degeneracy: $E$,
%            $F$, $G$ are not collinear, $A \neq B$, $A \neq E$, \ldots (6 in all). Then $EG = GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/07/E059-54-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 3.494 s, urr 10.898 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.507 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 3.429 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.461 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.444 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.483 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.443 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 125.8 s / 115.2 s; tuned 24-strategy portfolio, 24 cores: 7.1 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   7 main;    6 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, congruent, perpendicular, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE A B; MIDPOINT C B A; REFLECTION D C B; LINE B D;
%            ON_RCIRCLE E C A C; R_TRIANGLE E C D; ON_TLINE B F A B; ON_TLINE B F A B; LINE A E;
%            ON_LINE F A E; ON_LINE G B F; ON_LINE G D E
%          : JGEX goal: SHOW: EQDISTANCE E G G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Reduced: 2026-11-14 premises not used in Vampire's proof (urr, 13.084 s) dropped: 57 -> 21
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 21 -> 20; proved
%            again with the full ADGlib (5.152 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 20 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 13.
fof(c_7_book_00ee_07_e059_54_1,conjecture,
    ! [C,B,A,D,E,F,G] :
      ( ( midpoint(C,B,A)
        & congruent(C,E,A,C)
        & perpendicular(E,C,E,D)
        & perpendicular(B,F,A,B)
        & collinear(E,F,A)
        & collinear(F,G,B)
        & collinear(E,G,D)
        & not_collinear(E,F,G)
        & not_equal(A,B)
        & not_equal(A,E)
        & not_equal(B,F)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( congruent(E,G,G,F) ) ) ).
