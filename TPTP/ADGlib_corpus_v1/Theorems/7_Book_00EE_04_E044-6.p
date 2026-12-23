%------------------------------------------------------------------------------
% File     : 7_Book_00EE_04_E044-6 (original name: 7_Book/00EE/04/E044-6.gex) : TPTP-ADGlib (2026-11-17).
% Domain   : Euclidean plane geometry
% Problem  : JGEX example 7_Book/00EE/04/E044-6
% Version  : ADGlib axioms (ADGlib.ax, ADGlib_definitions.ax, ADGlib_constants.ax).
% English  : Assume that $AC = AB$; $AD = AB$; $AF = AB$; $E$, $F$, $B$ are collinear; $H$ is the midpoint of
%            $DF$; $E$ is the foot of the perpendicular from $B$ to $CD$; $G$ is the foot of the perpendicular
%            from $A$ to $BC$. Non-degeneracy: $B$, $D$, $F$ are not collinear, $A \neq G$, $A \neq H$, \ldots
%            (10 in all). Then $AG = HE$.
%
% Refs     : [YCG08] Ye, Chou, Gao, An Introduction to Java Geometry Expert, ADG 2008, LNCS 6301, 2011.
%          : [JGEX] Java Geometry Expert 0.80, examples; https://github.com/kovzol/Java-Geometry-Expert
%            (commit 6ba164b).
% Source   : [JGEX] examples/7_Book/00EE/04/E044-6.gex
%
% Status   : Theorem
% Proved   : Vampire 5.0.0, old full library (with line, rot, fun_midpoint), 1000 s, 48-core server: casc --cores 0 437.672 s, urr timeout (2026-11-24/25).
%          : Vampire 5.0.0, point-only library (commit efdbac3, 2026-12-02), 1000 s, 48-core server: casc --cores 0 18.645 s.
%          : Vampire 5.0.0, point-only library (commit ae577e7 without the duplicates rules_constants_2, full_angle_lines_right_v0_p90; 2026-12-03), 1000 s, 48-core server: casc --cores 0 29.611 s.
%          : Vampire 5.0.0, point-only library (commit f639042: core, definitions and constants in every conjecture; 2026-12-03/04), 1000 s, 48-core server: casc --cores 0 65.966 s.
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library c39e1b4, 1000 s, 48-core server: 13.098 s (premise-cut version of 2026-12-04).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 13.364 s (2026-12-05).
%          : Vampire 5.0.0, portfolio of 24 strategies (in parallel, one core and -m 3800 each), library 82241be with sr_one_trans moved to unused, 400 s, 48-core server: 13.256 s (one run of all 548 Theorems, 2026-12-06).
% Times    : Table 3 of the paper (48-core server, 200 s per conjecture, wall clock): Larus/geo, 1 core,
%            24 / 48 at a time (3.8 / 1.8 GB): 1.6 s / 1.4 s; Vampire 5.1.2 CASC mode, 1 core, 24 / 48 at a time:
%            not proved / not proved; 24 / 48 cores: not proved / not proved; tuned 24-strategy portfolio, 24 cores: 118.4 s.
% Syntax   : Number of points        :    8
%            Number of premises      :   17 (   7 main;   10 non-degeneracy;    0 order/orientation)
%            Predicates used         : congruent, collinear, midpoint, foot, not_collinear, not_equal
%
% Comments : Source: JGEX.
%          : JGEX constructions: POINT A B C D E F G H; CIRCLE A B; ON_CIRCLE C A B; ON_CIRCLE D A B;
%            LINE C D; FOOT E B C D; ON_CIRCLE F A B; ON_LINE F B E; LINE F C; LINE C B; LINE D B; LINE F D;
%            FOOT G A B C; MIDPOINT H D F; LINE H E
%          : JGEX goal: SHOW: EQDISTANCE A G H E
%          : Translated automatically from the .gex file; not a Newclid problem file.
%          : Diagram: 2026-11-14 Newclid's numerical checks used by its proof, not derived by Vampire from the
%            premises (urr, casc, sine 30 s), added as premises: sameside(G,B,C,H,D,F)
%          : 2026-11-24 proved as a whole (Vampire casc, 48 cores, full library, 929.58 s on a 48-core server),
%            after the failed steps of Newclid's proof were proved there; premises: ground cut (points as
%            constants, each premise a hypothesis, only the axioms of the proof) 98 -> 27. Cutting premises makes
%            the conjecture stronger.
%          : 2026-11-24 the cut conjecture proved as a whole on the same server in 437.672 s; moved from
%            Unknown/newclid_proved_vampire_failed.
%          : Premises: 2026-12-04 cut to those used by Vampire's proof with the final library (f639042): 27 -> 26.
%          : Premises: 2026-12-04 premises not used by the 24-strategy portfolio proof removed: 26 -> 25.
%------------------------------------------------------------------------------
include('Axioms/ADGlib_neutral.ax').
include('Axioms/ADGlib_neutral_2D.ax').
include('Axioms/ADGlib_euclidean.ax').
include('Axioms/ADGlib_euclidean_2D.ax').

% Premises: 2026-12-08 cut with GeoClProver (premises unused by its proof removed, then each remaining one removed if GeoClProver still proves it): 25 -> 17.
fof(c_7_book_00ee_04_e044_6,conjecture,
    ! [A,C,B,D,F,E,H,G] :
      ( ( congruent(A,C,A,B)
        & congruent(A,D,A,B)
        & congruent(A,F,A,B)
        & collinear(E,F,B)
        & midpoint(H,D,F)
        & foot(E,B,C,D)
        & foot(G,A,B,C)
        & not_collinear(B,D,F)
        & not_equal(A,G)
        & not_equal(A,H)
        & not_equal(B,C)
        & not_equal(B,E)
        & not_equal(C,D)
        & not_equal(C,G)
        & not_equal(D,E)
        & not_equal(D,H)
        & not_equal(E,F) )
     => ( congruent(A,G,H,E) ) ) ).
