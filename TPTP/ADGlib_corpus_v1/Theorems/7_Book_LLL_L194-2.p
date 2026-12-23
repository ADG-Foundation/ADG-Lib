%------------------------------------------------------------------------------
% File     : 7_Book_LLL_L194-2 (original name: 7_Book/LLL/L194-2.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/LLL/L194-2
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CA = CB$; $DA = DB$; $D$, $E$, $C$ are collinear; $B$, $E$, $A$ are collinear.
%            Non-degeneracy: $E \neq C$, $E \neq A$, $A \neq C$, \ldots (5 in all). Then $AE = EB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/LLL/L194-2.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 31.613 s, urr 79.004 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 9.698 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 8.432 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 8.25 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.301 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.453 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 3.238 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.5 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            44.2 s / 130.9 s; 24 / 48 cores: 1.7 s / 0.8 s; tuned 24-strategy portfolio, 24 cores: 1.1 s.
% Syntax   : Number of points        :    5
%            Number of premises      :    9 (   4 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, not_equal, not_collinear
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E; ON_BLINE C A B; ON_BLINE D A B; ON_LINE E C D; ON_LINE E A B
%          : JGEX goal: SHOW: EQDISTANCE A E E B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameOrientation(A,C,D,B,D,C),
%            not_collinear(A,B,D)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof with the full ADGlib: 17 -> 14. Cutting
%            premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 14 premises used.
%          : Premises: 2026-12-16 cut to those used by ADGlibProver's proof, the main premises and the presupposed
%            not_equal kept: 10 -> 9.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 14 -> 10.
fof(c_7_book_lll_l194_2_needed_axioms,conjecture,
    ! [C,A,B,D,E] :
      ( ( congruent(C,A,C,B)
        & congruent(D,A,D,B)
        & collinear(D,E,C)
        & collinear(B,E,A)
        & not_equal(E,C)
        & not_equal(E,A)
        & not_equal(A,C)
        & not_equal(C,D)
        & not_collinear(A,B,D) )
     => ( congruent(A,E,E,B) ) ) ).
