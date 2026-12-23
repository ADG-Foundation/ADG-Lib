%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L189-2 (original name: 7_Book/LLL/L189-2.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L189-2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $DB \parallel AC$; $DA \parallel BC$; $E$ is the midpoint of $CA$; $F$ is
%            the midpoint of $BC$; $H$ is the midpoint of $AD$. Non-degeneracy: $A$, $B$, $D$ are not
%            collinear, $A \neq C$, $A \neq D$, \ldots (8 in all). Then $HE \perp EF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L189-2.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.354 s, urr 68.306 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.966 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.913 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.325 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.853 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.954 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.850 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.0 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 4.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, parallel, midpoint, not_collinear, not_equal, perpendicular
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; ON_BLINE C A B; ON_PLINE D B A C; ON_PLINE D A B C;
%            MIDPOINT E C A; MIDPOINT F B C; MIDPOINT G D B; MIDPOINT H A D
%          : JGEX goal: SHOW: PERPENDICULAR H E E F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Premises: 2026-11-16 cut to those used by Vampire's proof with the full ADGlib: 88 -> 16; proved
%            again with the full ADGlib (0.569 s). Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 premises cut 16 -> 15.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 15 -> 14.
fof(c_7_book_lll_l189_2,conjecture,
    ! [C,A,B,D,E,F,H] :
      ( ( congruent(C,A,C,B)
        & parallel(D,B,A,C)
        & parallel(D,A,B,C)
        & midpoint(E,C,A)
        & midpoint(F,B,C)
        & midpoint(H,A,D)
        & not_collinear(A,B,D)
        & not_equal(A,C)
        & not_equal(A,D)
        & not_equal(B,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(E,F)
        & not_equal(E,H) )
     => ( perpendicular(H,E,E,F) ) ) ).
