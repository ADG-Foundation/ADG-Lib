%------------------------------------------------------------------------------
% File     : 7_Book_00EE_11_E081-2 (original name: 7_Book/00EE/11/E081-2.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/11/E081-2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $BC = BD$; $E$, $F$, $D$ are collinear; $AF = AD$; $E$, $G$,
%            $D$ are collinear; $FE = EG$; $E$ is the foot of the perpendicular from $D$ to $BC$.
%            Non-degeneracy: $B$, $C$, $D$ are not collinear, $F \neq D$, $A \neq B$, \ldots (5 in all). Order
%            and orientation: $BCF$ and $BDG$ have the same orientation; \ldots (2 in all). Then $FC = GD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/11/E081-2.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 19.818 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 21.364 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 11.253 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 25.448 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 10.931 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 15.081 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 10.772 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 2.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 36.8 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   15 (   8 main;    5 non-degeneracy;    2 order/orientation)
%            Predicates used         : congruent, collinear, sameOrientation, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; CIRCLE A B; ON_CIRCLE C A B; ON_CIRCLE D A B;
%            EQDISTANCE B C B D; FOOT E D B C; INTERSECTION_LC F D E A D; ON_LINE G D E; EQDISTANCE F E E G
%          : JGEX goal: SHOW: EQDISTANCE F C G D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-24 ground cut (Vampire with only the axioms of its proof): all 28 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 28 -> 15.
fof(c_7_book_00ee_11_e081_2,conjecture,
    ! [A,C,B,D,E,F,G] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & congruent(B,C,B,D)
        & collinear(E,F,D)
        & congruent(A,F,A,D)
        & collinear(E,G,D)
        & congruent(F,E,E,G)
        & sameOrientation(B,C,F,B,D,G)
        & sameOrientation(B,E,F,B,G,E)
        & foot(E,D,B,C)
        & not_collinear(B,C,D)
        & not_equal(F,D)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(D,E) )
     => ( congruent(F,C,G,D) ) ) ).
