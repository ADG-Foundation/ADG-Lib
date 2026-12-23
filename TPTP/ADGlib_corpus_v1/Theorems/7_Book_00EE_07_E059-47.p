%------------------------------------------------------------------------------
% File     : 7_Book_00EE_07_E059-47 (original name: 7_Book/00EE/07/E059-47.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/07/E059-47
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AB \parallel CD$; $AB \perp BC$; $AC = BD$; $D$, $E$, $B$ are collinear; $C$, $E$,
%            $A$ are collinear; $F$ is the midpoint of $ED$; $G$ is the midpoint of $EA$. Non-degeneracy: $A$,
%            $B$, $E$ are not collinear, $A \neq B$, $B \neq C$, \ldots (6 in all). Order and orientation:
%            $ABG$ and $CDF$ have the same orientation. Then $FC = GB$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/07/E059-47.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 250.023 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 25.850 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 33.326 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 26.873 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 17.327 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 16.412 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 19.210 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.2 s / 1.6 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 123.9 s.
% Syntax   : Number of points        :    7
%            Number of premises      :   14 (   7 main;    6 non-degeneracy;    1 order/orientation)
%            Predicates used         : parallel, perpendicular, congruent, collinear, midpoint, sameOrientation,
%                                      not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G; RECTANGLE A B C D; LINE D B; LINE A C; ON_LINE E B D;
%            ON_LINE E A C; MIDPOINT F E D; MIDPOINT G E A; LINE F C; LINE G B; LINE F G
%          : JGEX goal: SHOW: EQDISTANCE F C G B
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: not_collinear(A,D,E)
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 569.531 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 26 -> 25. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 250.023 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Only the facts a Vampire proof of this problem used.

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 14.
fof(c_7_book_00ee_07_e059_47,conjecture,
    ! [A,B,C,D,E,F,G] :
      ( ( parallel(A,B,C,D)
        & perpendicular(A,B,B,C)
        & congruent(A,C,B,D)
        & collinear(D,E,B)
        & collinear(C,E,A)
        & midpoint(F,E,D)
        & midpoint(G,E,A)
        & sameOrientation(A,B,G,C,D,F)
        & not_collinear(A,B,E)
        & not_equal(A,B)
        & not_equal(B,C)
        & not_equal(C,D)
        & not_equal(C,E)
        & not_equal(D,E) )
     => ( congruent(F,C,G,B) ) ) ).
