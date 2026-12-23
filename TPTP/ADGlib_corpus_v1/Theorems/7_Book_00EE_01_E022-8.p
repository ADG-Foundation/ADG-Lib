%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E022-8 (original name: 7_Book/00EE/01/E022-8.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E022-8
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AD = AB$; $CD = CB$; $CE = CB$; $E$, $F$, $D$ are collinear; $AF = AD$; $E$, $G$,
%            $B$ are collinear; $AG = AB$; $EH \perp CE$. Non-degeneracy: $B$, $D$, $E$ are not collinear,
%            $F \neq D$, $G \neq B$, \ldots (7 in all). Then $HE \parallel GF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E022-8.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 15.249 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.100 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.106 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 7.516 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.653 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.664 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.806 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 2.0 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 36.4 s / 14.4 s; tuned 24-strategy portfolio, 24 cores: 8.2 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   15 (   8 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, perpendicular, not_collinear, not_equal, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; CIRCLE C B; ON_CIRCLE D A B;
%            ON_CIRCLE D C B; ON_CIRCLE E C B; INTERSECTION_LC F D E A D; INTERSECTION_LC G B E A B;
%            ON_TLINE E H C E
%          : JGEX goal: SHOW: PARALLEL H E G F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 26 premises used.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 26 -> 25.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 25 -> 24.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 16 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 24 -> 16.
fof(c_7_book_00ee_01_e022_8,conjecture,
    ! [A,D,B,C,E,F,G,H] :
      ( ( congruent(A,D,A,B)
        & congruent(C,D,C,B)
        & congruent(C,E,C,B)
        & collinear(E,F,D)
        & congruent(A,F,A,D)
        & collinear(E,G,B)
        & congruent(A,G,A,B)
        & perpendicular(E,H,C,E)
        & not_collinear(B,D,E)
        & not_equal(F,D)
        & not_equal(G,B)
        & not_equal(A,B)
        & not_equal(C,E)
        & not_equal(F,G)
        & not_equal(E,H) )
     => ( parallel(H,E,G,F) ) ) ).
