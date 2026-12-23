%------------------------------------------------------------------------------
% File     : 7_Book_00EE_05_E051-12 (original name: 7_Book/00EE/05/E051-12.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/05/E051-12
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $E$ is the midpoint of $CD$; $F$ is the midpoint of $BC$; $G$ is the midpoint of
%            $AB$; $H$ is the midpoint of $DA$; $H$, $I$, $F$ are collinear; $G$, $I$, $E$ are collinear.
%            Non-degeneracy: $A \neq C$, $B \neq D$, $A \neq B$, \ldots (6 in all). Order and orientation:
%            $EFG$ and $EGH$ have the same orientation; \ldots (2 in all). Then $HI = IF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/05/E051-12.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 27.52 s, urr 17.763 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 10.055 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.604 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 13.875 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.016 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.915 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.321 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.4 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / 118.3 s; tuned 24-strategy portfolio, 24 cores: 6.4 s.
% Syntax   : Number of points        :    9
%            Number of premises      :   14 (   6 main;    6 non-degeneracy;    2 order/orientation)
%            Predicates used         : midpoint, collinear, sameOrientation, not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; QUADRANGLE A B C D; MIDPOINT E C D; MIDPOINT F B C;
%            MIDPOINT G A B; MIDPOINT H D A; LINE H F; LINE E G; ON_LINE I F H; ON_LINE I E G
%          : JGEX goal: SHOW: EQDISTANCE H I I F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 24 premises used.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 24 -> 23.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 23 -> 14.
fof(c_7_book_00ee_05_e051_12,conjecture,
    ! [E,C,D,F,B,G,A,H,I] :
      ( ( midpoint(E,C,D)
        & midpoint(F,B,C)
        & midpoint(G,A,B)
        & midpoint(H,D,A)
        & collinear(H,I,F)
        & collinear(G,I,E)
        & sameOrientation(E,F,G,E,G,H)
        & sameOrientation(E,F,I,G,H,I)
        & not_equal(A,C)
        & not_equal(B,D)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(A,D)
        & not_equal(C,D) )
     => ( congruent(H,I,I,F) ) ) ).
