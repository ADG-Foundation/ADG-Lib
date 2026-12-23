%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E059-57 (original name: 7_Book/00EE/08/E059-57.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E059-57
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $DB \perp BA$; $AC = AB$; $DC \perp CA$; $AE = AB$; $E$, $F$, $D$ are collinear;
%            $AF = AB$; $CG \parallel DE$; $AG = AB$; $E$, $H$, $D$ are collinear; $G$, $H$, $B$ are
%            collinear. Non-degeneracy: $B$, $C$, $D$ are not collinear, $B$, $C$, $G$ are not collinear, $B$,
%            $D$, $H$ are not collinear, \ldots (13 in all). Then $FH = HE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E059-57.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc timeout, urr 542.199 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 100 s, 48-core server: casc --cores 0 93.182 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 107.847 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 228.846 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 8.850 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 20.302 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.837 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 3.1 s / 2.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 13.9 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   23 (  10 main;   13 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, parallel, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; LC_TANGENT D B A; ON_CIRCLE C A B;
%            LC_TANGENT D C A; ON_CIRCLE E A B; LINE D E; ON_LINE F D E; ON_CIRCLE F A B; ON_PLINE C G D E;
%            ON_CIRCLE G A B; LINE B G; ON_LINE H D E; ON_LINE H B G
%          : JGEX goal: SHOW: EQDISTANCE F H H E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 95 -> 34. Cutting
%            premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 34 -> 31.
%          : 2026-11-25 moved from Theorems to Unknown/vampire_proved_in_parts: Theorems holds only what casc
%            proves with the full library on the 48-core server; this one is proved there only by urr (542.2 s);
%            see _needed_axioms (the axioms of the urr proof).
%          : 2026-11-25 premises: ground cut with the needed axioms (points as constants, each premise a
%            hypothesis) 31 -> 30; the cut _needed_axioms variant proved as a whole in 21.0 s (casc, 48-core
%            server); the cut main file not proved with the full library (casc, 1000 s).
%          : Moved: 2026-12-02 from Unknown/vampire_proved_in_parts to Theorems (proved as a whole by casc with the full point-only library).
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 30 -> 20.
fof(c_7_book_00ee_08_e059_57_needed_axioms,conjecture,
    ! [D,B,A,C,E,F,G,H] :
      ( ( perpendicular(D,B,B,A)
        & congruent(A,C,A,B)
        & perpendicular(D,C,C,A)
        & congruent(A,E,A,B)
        & collinear(E,F,D)
        & congruent(A,F,A,B)
        & parallel(C,G,D,E)
        & congruent(A,G,A,B)
        & collinear(E,H,D)
        & collinear(G,H,B)
        & not_collinear(B,C,D)
        & not_collinear(B,C,G)
        & not_collinear(B,D,H)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(A,H)
        & not_equal(D,E)
        & not_equal(E,F)
        & not_equal(E,H)
        & not_equal(F,H)
        & not_equal(D,B)
        & not_equal(D,C)
        & not_equal(C,G) )
     => ( congruent(F,H,H,E) ) ) ).
