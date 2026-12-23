%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L057-3-1 (original name: 7_Book/LLL/L057-3-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L057-3-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $DA = CA$; $C$, $D$, $A$ are collinear; $E$ is the midpoint of $AC$; $E$
%            is the midpoint of $FB$. Non-degeneracy: $B \neq F$. Order and orientation: $BCD$ and $BCE$ have
%            the same orientation. Then $FB = BD$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L057-3-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 7.805 s, urr 9.136 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 7.478 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.976 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 9.622 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 1.914 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.575 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 2.687 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.9 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 18.7 s / 12.7 s; tuned 24-strategy portfolio, 24 cores: 45.7 s.
% Syntax   : Number of points        :    6
%            Number of premises      :    7 (   5 main;    1 non-degeneracy;    1 order/orientation)
%            Predicates used         : congruent, collinear, midpoint, sameOrientation, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; ON_BLINE C A B; EQDISTANCE D A C A; ON_LINE D A C;
%            MIDPOINT E A C; SYM F B E
%          : JGEX goal: SHOW: EQDISTANCE F B B D
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 16 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 16 -> 7.
fof(c_7_book_lll_l057_3_1,conjecture,
    ! [C,A,B,D,E,F] :
      ( ( congruent(C,A,C,B)
        & congruent(D,A,C,A)
        & collinear(C,D,A)
        & midpoint(E,A,C)
        & midpoint(E,F,B)
        & sameOrientation(B,C,D,B,C,E)
        & not_equal(B,F) )
     => ( congruent(F,B,B,D) ) ) ).
