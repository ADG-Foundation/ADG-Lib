%------------------------------------------------------------------------------
% File     : 7_Book_00EE_09_E066-03 (original name: 7_Book/00EE/09/E066-03.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/09/E066-03
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AB \perp AD$; $D$, $E$, $B$ are collinear; $C$, $E$, $A$ are
%            collinear; $F$ is the foot of the perpendicular from $E$ to $AD$. Non-degeneracy: $A$, $E$, $F$
%            are not collinear, $C$, $D$, $E$ are not collinear, $E \neq B$, \ldots (9 in all). Order and
%            orientation: $ABF$ and $CDF$ have the same orientation. Then $\angle[FB,FE] = \angle[FE,FC]$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/09/E066-03.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 317.207 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 90.515 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 88.899 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 313.518 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 214.167 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 128.060 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 130.442 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 0.7 s / 0.5 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 33.5 s.
% Syntax   : Number of points        :    6
%            Number of premises      :   15 (   5 main;    9 non-degeneracy;    1 order/orientation)
%            Predicates used         : parallel, perpendicular, collinear, sameOrientation, foot,
%                                      not_collinear, not_equal, fullAngle = ...
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F; R_TRAPEZOID A B C D; LINE B D; LINE C A; ON_LINE E B D;
%            ON_LINE E A C; FOOT F E A D; LINE B F; LINE F C
%          : JGEX goal: SHOW: EQANGLE B F E E F C
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 572.335 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 40 -> 22. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 317.207 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 22 -> 12.
fof(c_7_book_00ee_09_e066_03,conjecture,
    ! [A,B,C,D,E,F] :
      ( ( parallel(A,B,C,D)
        & perpendicular(A,B,A,D)
        & collinear(D,E,B)
        & collinear(C,E,A)
        & sameOrientation(A,B,F,C,D,F)
        & foot(F,E,A,D)
        & not_collinear(A,E,F)
        & not_collinear(C,D,E)
        & not_equal(E,B)
        & not_equal(A,B)
        & not_equal(A,D)
        & not_equal(C,D)
        & not_equal(F,B)
        & not_equal(F,E)
        & not_equal(F,C) )
     => ( fullAngle(F,B,F,E) = fullAngle(F,E,F,C) ) ) ).
