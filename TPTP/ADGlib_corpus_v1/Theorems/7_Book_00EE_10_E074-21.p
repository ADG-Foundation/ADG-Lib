%------------------------------------------------------------------------------
% File     : 7_Book_00EE_10_E074-21 (original name: 7_Book/00EE/10/E074-21.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/10/E074-21
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $CD \perp AB$; $D$, $E$, $C$ are collinear; $AF = AB$; $C$, $F$, $B$ are collinear;
%            $AG = AB$; $E$, $G$, $B$ are collinear. Non-degeneracy: $B$, $F$, $G$ are not collinear,
%            $E \neq C$, $A \neq B$, \ldots (7 in all). Then $\angle[FG,FC] = \angle[EG,EC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/10/E074-21.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 0.772 s, urr 3.253 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 0.604 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 0.706 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 0.632 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.283 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.282 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.391 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.0 s / 0.8 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            112.0 s / 115.4 s; 24 / 48 cores: 6.9 s / 3.2 s; tuned 24-strategy portfolio, 24 cores: 2.0 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   13 (   6 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : perpendicular, collinear, congruent, not_collinear, not_equal, fullAngle =
%                                      ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; CIRCLE A B; LINE A B; ON_TLINE C D A B; ON_LINE D A B;
%            ON_LINE E C D; LINE C B; LINE E B; ON_CIRCLE F A B; ON_LINE F B C; ON_CIRCLE G A B;
%            ON_LINE G B E; LINE G F
%          : JGEX goal: SHOW: EQANGLE G F C G E C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Rerun: 2026-11-17 all 19 premises used.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 19 -> 12.
fof(c_7_book_00ee_10_e074_21,conjecture,
    ! [C,D,A,B,E,F,G] :
      ( ( perpendicular(C,D,A,B)
        & collinear(D,E,C)
        & congruent(A,F,A,B)
        & collinear(C,F,B)
        & congruent(A,G,A,B)
        & collinear(E,G,B)
        & not_collinear(B,F,G)
        & not_equal(E,C)
        & not_equal(A,B)
        & not_equal(C,D)
        & not_equal(C,F)
        & not_equal(E,G)
        & not_equal(F,G) )
     => ( fullAngle(F,G,F,C) = fullAngle(E,G,E,C) ) ) ).
