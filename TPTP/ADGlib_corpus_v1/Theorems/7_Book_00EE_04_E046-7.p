%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E046-7 (original name: 7_Book/00EE/04/E046-7.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E046-7
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$ is the midpoint of $CA$; $\angle[AB,AE] = \angle[AE,AD]$; $D$, $E$, $B$ are
%            collinear; $BF \parallel CE$; $C$, $F$, $A$ are collinear. Non-degeneracy: $A$, $B$, $D$ are not
%            collinear, $B$, $D$, $F$ are not collinear, $E \neq B$, \ldots (11 in all). Then $BA = CF$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E046-7.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 53.148 s, urr 135.164 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 5.969 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 6.154 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 4.257 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.648 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.434 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.584 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            122.1 s / 176.1 s; 24 / 48 cores: 7.1 s / 3.5 s; tuned 24-strategy portfolio, 24 cores: 2.9 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   16 (   5 main;   11 non-degeneracy;    0 order/orientation)
%            Predicates used         : midpoint, fullAngle = ..., collinear, parallel, not_collinear,
%                                      not_equal, congruent
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; TRIANGLE A B C; MIDPOINT D C A; LINE B D;
%            ANGLE_BISECTOR E B A D; ON_LINE E B D; LINE E C; ON_PLINE B F C E; ON_LINE F A C
%          : JGEX goal: SHOW: EQDISTANCE B A C F
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-18: premises cut from 19 to 18, those a Vampire proof uses; the cut conjecture proved
%            again.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 18 -> 17.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 17 -> 13.
fof(c_7_book_00ee_04_e046_7,conjecture,
    ! [D,C,A,B,E,F] :
      ( ( midpoint(D,C,A)
        & fullAngle(A,B,A,E) = fullAngle(A,E,A,D)
        & collinear(D,E,B)
        & parallel(B,F,C,E)
        & collinear(C,F,A)
        & not_collinear(A,B,D)
        & not_collinear(B,D,F)
        & not_equal(E,B)
        & not_equal(A,C)
        & not_equal(A,E)
        & not_equal(C,E)
        & not_equal(C,F)
        & not_equal(D,E)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(B,F) )
     => ( congruent(B,A,C,F) ) ) ).
