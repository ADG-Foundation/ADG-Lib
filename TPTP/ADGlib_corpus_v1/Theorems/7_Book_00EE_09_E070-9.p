%------------------------------------------------------------------------------
% File     : 7_Book_00EE_09_E070-9 (original name: 7_Book/00EE/09/E070-9.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/09/E070-9
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $B$, $C$, $A$ are collinear; $BD = BC$; $ED \perp DB$; $AE = AC$; $E$, $F$, $D$ are
%            collinear; $AF = AC$; $E$, $G$, $C$ are collinear. Non-degeneracy: $C$, $E$, $F$ are not
%            collinear, $C \neq A$, $G \neq C$, \ldots (7 in all). Then $\angle[CF,CD] = \angle[CD,CG]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/09/E070-9.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 13.709 s, urr 25.717 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 17.592 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 17.26 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 16.202 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 2.530 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.309 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 1.510 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 0.9 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: 191.6 s / 175.4 s; tuned 24-strategy portfolio, 24 cores: 4.7 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   7 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, congruent, perpendicular, not_collinear, not_equal, fullAngle =
%                                      ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; LINE A B; ON_LINE C A B; CIRCLE A C; CIRCLE B C;
%            ON_CIRCLE D B C; LC_TANGENT E D B; ON_CIRCLE E A C; ON_LINE F D E; ON_CIRCLE F A C; LINE E C;
%            ON_CIRCLE G B C; ON_LINE G C E; LINE F C; LINE C D
%          : JGEX goal: SHOW: EQANGLE F C D D C G
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 21 premises used.
%          : Premises: 2026-12-04 non-degeneracy conditions (not_equal, not_collinear) not used by the 24-strategy portfolio proof removed: 21 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 13.
fof(c_7_book_00ee_09_e070_9,conjecture,
    ! [B,C,A,D,E,F,G] :
      ( ( collinear(B,C,A)
        & congruent(B,D,B,C)
        & perpendicular(E,D,D,B)
        & congruent(A,E,A,C)
        & collinear(E,F,D)
        & congruent(A,F,A,C)
        & collinear(E,G,C)
        & not_collinear(C,E,F)
        & not_equal(C,A)
        & not_equal(G,C)
        & not_equal(B,D)
        & not_equal(C,D)
        & not_equal(D,E)
        & not_equal(C,F) )
     => ( fullAngle(C,F,C,D) = fullAngle(C,D,C,G) ) ) ).
