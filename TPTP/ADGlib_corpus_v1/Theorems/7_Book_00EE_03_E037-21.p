%------------------------------------------------------------------------------
% File     : 7_Book_00EE_03_E037-21 (original name: 7_Book/00EE/03/E037-21.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/03/E037-21
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $DC \perp CA$; $B$, $E$, $A$ are collinear; $AE = AB$; $AF \parallel CE$;
%            $D$, $F$, $C$ are collinear. Non-degeneracy: $B$, $C$, $E$ are not collinear, $B$, $C$, $F$ are
%            not collinear, $A \neq C$, \ldots (8 in all). Then $FB \perp AB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/03/E037-21.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 19.708 s, urr 17.602 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.926 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 1.416 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 5.336 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.442 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.546 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.546 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.7 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 4.0 s / 6.9 s; tuned 24-strategy portfolio, 24 cores: 5.6 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   14 (   6 main;    8 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, perpendicular, collinear, parallel, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; CIRCLE A B; ON_CIRCLE C A B; LC_TANGENT D C A;
%            ON_LINE D A B; ON_LINE E A B; ON_CIRCLE E A B; ON_PLINE A F C E; ON_LINE F C D
%          : JGEX goal: SHOW: PERPENDICULAR F B A B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 premises cut 18 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 11.
fof(c_7_book_00ee_03_e037_21,conjecture,
    ! [A,C,B,D,E,F] :
      ( ( congruent(A,C,A,B)
        & perpendicular(D,C,C,A)
        & collinear(B,E,A)
        & congruent(A,E,A,B)
        & parallel(A,F,C,E)
        & collinear(D,F,C)
        & not_collinear(B,C,E)
        & not_collinear(B,C,F)
        & not_equal(A,C)
        & not_equal(A,F)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(F,B)
        & not_equal(A,B) )
     => ( perpendicular(F,B,A,B) ) ) ).
