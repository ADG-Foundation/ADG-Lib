%------------------------------------------------------------------------------
% File     : 7_Book_00EE_06_E051-24 (original name: 7_Book/00EE/06/E051-24.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/06/E051-24
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $C$ is the midpoint of $BA$; $CD = AC$; $D$, $E$, $B$ are collinear; $F$ is the
%            circumcenter of $DCE$; $EG \parallel AB$; $FG = FC$. Non-degeneracy: $C$, $D$, $E$ are not
%            collinear, $E \neq G$, $A \neq B$, \ldots (4 in all). Order and orientation: $CDF$ and $EGF$ have
%            the same orientation. Then $GE = CB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/06/E051-24.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 37.844 s, urr 990.218 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.733 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 5.439 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.376 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 3.238 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.418 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 4.364 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.8 s / 0.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 23.6 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   11 (   6 main;    4 non-degeneracy;    1 order/orientation)
%            Predicates used         : midpoint, congruent, collinear, circumcenter, parallel, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE A B; MIDPOINT C B A; ON_RCIRCLE D C A C; LINE A D;
%            LINE D B; ON_LINE E B D; CIRCLE F D C E; ON_PLINE E G A B; ON_CIRCLE G F C
%          : JGEX goal: SHOW: EQDISTANCE G E C B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: not_equal(A,C)
%          : Premises: 2026-11-14 cut to those used by Vampire's proof of the problem with only the needed
%            axioms: 21 -> 21. Cutting premises makes the conjecture stronger.
%          : Rerun: 2026-11-17 all 21 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% --- The conjecture (cut premises)
% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 21 -> 11.
fof(c_7_book_00ee_06_e051_24_needed_axioms,conjecture,
    ! [C,B,A,D,E,F,G] :
      ( ( midpoint(C,B,A)
        & congruent(C,D,A,C)
        & collinear(D,E,B)
        & circumcenter(F,D,C,E)
        & parallel(E,G,A,B)
        & congruent(F,G,F,C)
        & sameOrientation(C,D,F,E,G,F)
        & not_collinear(C,D,E)
        & not_equal(E,G)
        & not_equal(A,B)
        & not_equal(B,D) )
     => ( congruent(G,E,C,B) ) ) ).
