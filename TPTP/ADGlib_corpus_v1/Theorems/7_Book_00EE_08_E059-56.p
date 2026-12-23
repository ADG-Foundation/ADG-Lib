%------------------------------------------------------------------------------
% File     : 7_Book_00EE_08_E059-56 (original name: 7_Book/00EE/08/E059-56.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/08/E059-56
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $D$, $F$, $B$ are collinear; $E$, $F$, $A$ are collinear; $G$ is the circumcenter of
%            $BFA$; $C$, $I$, $A$ are collinear; $GI = GA$; $D$ is the foot of the perpendicular from $B$ to
%            $AC$; $E$ is the foot of the perpendicular from $A$ to $BC$. Non-degeneracy: $A$, $B$, $E$ are
%            not collinear, $A$, $B$, $F$ are not collinear, $C$, $F$, $I$ are not collinear, \ldots (7 in
%            all). Then $FC = FI$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/08/E059-56.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 24.542 s, urr 90.836 s (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 3.939 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 4.175 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 6.122 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 0.745 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.745 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 0.695 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.1 s / 1.2 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 22.8 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   14 (   7 main;    7 non-degeneracy;    0 order/orientation)
%            Predicates used         : collinear, circumcenter, congruent, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H I; TRIANGLE A B C; FOOT D B A C; FOOT E A B C;
%            ON_LINE F B D; ON_LINE F A E; CIRCLE G B F A; ON_LINE H B C; ON_CIRCLE H G A; ON_LINE I A C;
%            ON_CIRCLE I G A; LINE F H; LINE F C
%          : JGEX goal: SHOW: EQDISTANCE F C F I
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 118.258 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 123 -> 31. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 24.542 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 31 -> 20.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 20 -> 14.
fof(c_7_book_00ee_08_e059_56,conjecture,
    ! [D,F,B,E,A,G,C,I] :
      ( ( collinear(D,F,B)
        & collinear(E,F,A)
        & circumcenter(G,B,F,A)
        & collinear(C,I,A)
        & congruent(G,I,G,A)
        & foot(D,B,A,C)
        & foot(E,A,B,C)
        & not_collinear(A,B,E)
        & not_collinear(A,B,F)
        & not_collinear(C,F,I)
        & not_equal(I,A)
        & not_equal(A,C)
        & not_equal(B,C)
        & not_equal(B,D) )
     => ( congruent(F,C,F,I) ) ) ).
