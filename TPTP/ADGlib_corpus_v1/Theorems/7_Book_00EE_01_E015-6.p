%------------------------------------------------------------------------------
% File     : 7_Book_00EE_01_E015-6 (original name: 7_Book/00EE/01/E015-6.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/01/E015-6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $AC$; $E$ is the midpoint of $BA$; $F$ is the midpoint of
%            $CB$; $DG \parallel AF$; $FG \parallel AC$. Non-degeneracy: $A$, $D$, $E$ are not collinear,
%            $A \neq F$, $D \neq G$, \ldots (9 in all). Order and orientation: $BFG$ and $CED$ have the same
%            orientation; \ldots (2 in all). Then $CE \parallel GB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/01/E015-6.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 152.524 s, urr 3.974 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 34.759 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 33.576 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 36.036 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 15.533 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 14.676 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 23.267 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.9 s / 1.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 149.8 s / 47.7 s; tuned 24-strategy portfolio, 24 cores: 3.2 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   16 (   5 main;    9 non-degeneracy;    2 order/orientation)
%            Predicates used         : midpoint, parallel, sameOrientation, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; TRIANGLE A B C; MIDPOINT D A C; MIDPOINT E B A;
%            MIDPOINT F C B; ON_PLINE D G A F; ON_PLINE F G A C
%          : JGEX goal: SHOW: PARALLEL C E G B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 23 -> 22.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 22 -> 21.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 14.
fof(c_7_book_00ee_01_e015_6,conjecture,
    ! [D,A,C,E,B,F,G] :
      ( ( midpoint(D,A,C)
        & midpoint(E,B,A)
        & midpoint(F,C,B)
        & parallel(D,G,A,F)
        & parallel(F,G,A,C)
        & sameOrientation(B,F,G,C,E,D)
        & sameOrientation(A,D,G,A,G,F)
        & not_collinear(A,D,E)
        & not_equal(A,F)
        & not_equal(D,G)
        & not_equal(F,G)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(C,E)
        & not_equal(G,B) )
     => ( parallel(C,E,G,B) ) ) ).
