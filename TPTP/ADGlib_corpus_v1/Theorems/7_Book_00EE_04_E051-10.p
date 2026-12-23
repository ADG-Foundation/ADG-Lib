%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E051-10 (original name: 7_Book/00EE/04/E051-10.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E051-10
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \perp BC$; $AB = BC$; $BA = AE$; $C$, $F$, $B$ are collinear; $E$ is the foot of
%            the perpendicular from $F$ to $AC$. Non-degeneracy: $B$, $E$, $F$ are not collinear, $C$, $E$,
%            $F$ are not collinear, $A \neq B$, \ldots (5 in all). Then $BF = EC$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E051-10.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 2.218 s, urr 2.755 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 1.024 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.957 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.958 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.748 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.851 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.792 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.6 s / 0.3 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            117.2 s / 117.2 s; 24 / 48 cores: 20.1 s / 10.9 s; tuned 24-strategy portfolio, 24 cores: 1.9 s.
% Syntax   : Number of points        :    5
%            Number of premises      :   10 (   5 main;    5 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, congruent, collinear, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; SQUARE A B C D; LINE A C; ON_LINE E A C;
%            EQDISTANCE B A A E; ON_TLINE E F A C; ON_LINE F B C
%          : JGEX goal: SHOW: EQDISTANCE B F E C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 18 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 10.
fof(c_7_book_00ee_04_e051_10,conjecture,
    ! [A,B,C,E,F] :
      ( ( perpendicular(A,B,B,C)
        & congruent(A,B,B,C)
        & congruent(B,A,A,E)
        & collinear(C,F,B)
        & foot(E,F,A,C)
        & not_collinear(B,E,F)
        & not_collinear(C,E,F)
        & not_equal(A,B)
        & not_equal(A,C)
        & not_equal(B,C) )
     => ( congruent(B,F,E,C) ) ) ).
