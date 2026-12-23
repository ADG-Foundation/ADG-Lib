%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L022-1 (original name: 7_Book/LLL/L022-1.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L022-1
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $C$, $D$, $A$ are collinear; $EC = CD$; $C$, $E$, $B$ are collinear.
%            Non-degeneracy: $A \neq B$, $A \neq C$, $C \neq D$, \ldots (5 in all). Then $DE \parallel AB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L022-1.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 1.192 s, urr 7.719 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.949 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.01 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 1.769 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.692 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.741 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.750 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            31.1 s / 30.6 s; 24 / 48 cores: 1.7 s / 2.1 s; tuned 24-strategy portfolio, 24 cores: 0.6 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    9 (   4 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_equal, not_perpendicular, parallel
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; ON_BLINE C A B; ON_LINE D A C; EQDISTANCE E C C D;
%            ON_LINE E B C
%          : JGEX goal: SHOW: PARALLEL D E A B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-16 added as a premise: not_perpendicular(D,E,A,B). WITHOUT IT THE CONJECTURE IS
%            NOT VALID: the premises give two points E on line CB with CE = CD; for one of them DE is
%            perpendicular to AB (D and the two choices of E lie on a circle with centre C, and the two E's
%            are diametrically opposite). It holds in Newclid's diagram (its AR halving step concludes the
%            goal's perpendicular/parallel); not derived by Vampire from the premises (urr, casc, sine 30 s).
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 24 -> 13. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 13 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 13 -> 9.
fof(c_7_book_lll_l022_1_needed_axioms,conjecture,
    ! [C,A,B,D,E] :
      ( ( congruent(C,A,C,B)
        & collinear(C,D,A)
        & congruent(E,C,C,D)
        & collinear(C,E,B)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_perpendicular(D,E,A,B) )
     => ( parallel(D,E,A,B) ) ) ).
