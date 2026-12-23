%------------------------------------------------------------------------------
% File     : 7_Book_00EE_07_E059-52 (original name: 7_Book/00EE/07/E059-52.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/07/E059-52
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC \perp AB$; $AC = AB$; $AD = AB$; $CE \perp AC$; $BE \perp AB$; $FD \perp DA$;
%            $E$, $G$, $B$ are collinear; $F$, $G$, $D$ are collinear; $E$, $H$, $C$ are collinear; $D$, $H$,
%            $B$ are collinear. Non-degeneracy: $B$, $D$, $G$ are not collinear, $A \neq B$, $A \neq C$,
%            \ldots (8 in all). Then $HE = DG$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/07/E059-52.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 77.256 s, urr 29.508 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 104.203 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 30.181 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 24.344 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 23.943 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.289 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 8.257 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 6.6 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   18 (  10 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; LINE B A; ON_TLINE A C A B;
%            ON_CIRCLE C A B; ON_CIRCLE D A B; ON_TLINE C E A C; ON_TLINE B E A B; LC_TANGENT F D A;
%            ON_LINE F C E; ON_LINE G B E; ON_LINE G D F; LINE B D; ON_LINE H C E; ON_LINE H B D
%          : JGEX goal: SHOW: EQDISTANCE H E D G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 91 -> 30. Cutting
%            premises makes the conjecture stronger.
%          : Premises: 2026-11-21 cut to those a Vampire proof with only its own axioms uses: 30 -> 26.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 26 -> 25.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 17.
fof(c_7_book_00ee_07_e059_52_needed_axioms,conjecture,
    ! [A,C,B,D,E,F,G,H] :
      ( ( perpendicular(A,C,A,B)
        & congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & perpendicular(C,E,A,C)
        & perpendicular(B,E,A,B)
        & perpendicular(F,D,D,A)
        & collinear(E,G,B)
        & collinear(F,G,D)
        & collinear(E,H,C)
        & collinear(D,H,B)
        & not_collinear(B,D,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,E)
        & not_equal(C,E)
        & not_equal(D,F)
        & not_equal(E,H)
        & not_equal(D,A) )
     => ( congruent(H,E,D,G) ) ) ).
